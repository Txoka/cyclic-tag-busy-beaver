// Replay one description per input line: initial_bits:rule_0_rule_1_...
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

struct Bits {
    uint64_t value = 0;
    unsigned length = 0;
};

// A little-endian bit FIFO. Only live words occupy ring storage.
class Queue {
    std::vector<uint64_t> data = std::vector<uint64_t>(8);
    uint64_t head = 0, tail = 0;
    size_t index(uint64_t word) const { return word & (data.size() - 1); }

public:
    uint64_t size() const { return tail - head; }
    unsigned take(unsigned n) {
        const unsigned shift = head % 64;
        uint64_t bits = data[index(head / 64)] >> shift;
        if (shift + n > 64) bits |= data[index(head / 64 + 1)] << (64 - shift);
        head += n;
        return bits & ((1U << n) - 1);
    }
    void append(Bits bits) {
        if (bits.length == 0) return;
        const uint64_t word = tail / 64;
        const unsigned shift = tail % 64;
        if (word + 2 - head / 64 > data.size()) {
            std::vector<uint64_t> larger(2 * data.size());
            for (uint64_t j = head / 64; j <= word; ++j)
                larger[j & (larger.size() - 1)] = data[index(j)];
            data.swap(larger);
        }
        uint64_t& last = data[index(word)];
        last = (last & ((uint64_t(1) << shift) - 1)) | (bits.value << shift);
        if (shift + bits.length > 64) data[index(word + 1)] = bits.value >> (64 - shift);
        tail += bits.length;
    }
};

void replay(const std::string& key, uint64_t budget) {
    const auto split = key.find(':');
    if (split == std::string::npos) throw std::invalid_argument("missing input separator");
    Queue queue;
    for (char c : key.substr(0, split)) {
        if (c != '0' && c != '1') throw std::invalid_argument("invalid input bit");
        queue.append({uint64_t(c == '1'), 1});
    }
    std::vector<std::string> rules(1);
    for (char c : key.substr(split + 1)) {
        if (c == '_') rules.emplace_back();
        else if (c == '0' || c == '1') rules.back().push_back(c);
        else throw std::invalid_argument("invalid rule bit");
    }
    size_t longest = 1;
    for (const auto& r : rules) longest = std::max(longest, r.size());
    if (longest > 64) throw std::invalid_argument("appendant longer than 64 bits");
    const unsigned width = std::min<size_t>(14, 64 / longest);
    const unsigned k = rules.size();
    auto image = [&](unsigned phase, unsigned bits, unsigned n) {
        Bits out;
        for (unsigned j = 0; j < n; ++j) {
            if ((bits >> j) & 1) {
                for (char c : rules[phase]) {
                    out.value |= uint64_t(c == '1') << out.length;
                    ++out.length;
                }
            }
            if (++phase == k) phase = 0;
        }
        return out;
    };
    std::vector<std::vector<Bits>> lookup(k, std::vector<Bits>(1U << width));
    for (unsigned p = 0; p < k; ++p)
        for (unsigned x = 0; x < (1U << width); ++x) lookup[p][x] = image(p, x, width);
    uint64_t time = 0;
    unsigned phase = 0;
    while (time < budget && queue.size()) {
        const unsigned n = std::min<uint64_t>({width, budget - time, queue.size()});
        const unsigned x = queue.take(n);
        queue.append(n == width ? lookup[phase][x] : image(phase, x, n));
        time += n;
        phase = (phase + n) % k;
    }
    std::cout << key << ' ' << (queue.size() ? "cutoff" : "halt") << ' ' << time
              << ' ' << queue.size() << std::endl;
}

int main(int argc, char** argv) {
    if (argc != 2) return 2;
    try {
        const uint64_t budget = std::stoull(argv[1]);
        std::string key;
        while (std::cin >> key) replay(key, budget);
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
        return 2;
    }
}
