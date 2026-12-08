#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>

// The currently processing pass and next pass are kept separately.
// Every step reads a single bit and appends its production, if any.
// We never index circularly or group multiple transitions together.
struct Word {
    std::vector<std::uint64_t> data;
    std::uint64_t bits = 0;
    void append(std::uint64_t value, unsigned width) {
        if (!width) return;
        const auto i = bits / 64;
        const auto s = bits % 64;
        if (s == 0) data.push_back(value);
        else {
            data[i] |= value << s;
            if (s + width > 64) data.push_back(value >> (64 - s));
        }
        bits += width;
    }
    bool at(std::uint64_t i) const { return (data[i / 64] >> (i % 64)) & 1; }
    void clear() { bits = 0; data.clear(); }
};

int main(int argc, char **argv) {
    if (argc != 2) return 2;
    const auto cap = std::stoull(argv[1]);
    std::string description;
    while (std::cin >> description) {
        const auto sep = description.find(':');
        const auto input = sep == std::string::npos ? "1" : description.substr(0, sep);
        const auto code = sep == std::string::npos ? description : description.substr(sep + 1);
        std::vector<std::uint64_t> rules{0};
        std::vector<unsigned> widths{0};
        for (const char c : code) {
            if (c == '_') {
                rules.push_back(0);
                widths.push_back(0);
            } else if ((c == '0' || c == '1') && widths.back() < 63) {
                rules.back() |= std::uint64_t(c == '1') << widths.back()++;
            } else throw std::invalid_argument("invalid production");
        }
        Word curr, next;
        for (char c : input) {
            if (c != '0' && c != '1') throw std::invalid_argument("invalid input bit");
            curr.append(c == '1', 1);
        }
        std::uint64_t steps = 0, queue = curr.bits;
        unsigned phase = 0;
        while (queue && steps < cap) {
            const auto portion = std::min(curr.bits, std::uint64_t(cap - steps));
            for (std::uint64_t i = 0; i < portion; ++i) {
                if (curr.at(i)) next.append(rules[phase], widths[phase]);
                if (++phase == rules.size()) phase = 0;
            }
            steps += portion;
            queue = curr.bits - portion + next.bits;
            std::swap(curr, next);
            next.clear();
        }
        std::cout << description << ' ' << (queue ? "cutoff" : "halt") << ' ' << steps
                  << " queue " << queue << std::endl;
    }
}
