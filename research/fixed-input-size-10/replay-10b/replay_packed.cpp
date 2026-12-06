#include <bits/stdc++.h>
using namespace std;
struct Production {uint64_t word;unsigned length;};
int main(int argc,char**argv){
 constexpr unsigned B=15;
 if(argc!=2)return 2;
 const uint64_t cap=stoull(argv[1]);
 string code;
 while(cin>>code){
  if(code.size()>9)return 4;
  vector<string> p(1);
  for(char c:code)if(c=='_')p.emplace_back();else if(c=='0'||c=='1')p.back()+=c;else return 3;
  const unsigned k=p.size();
  vector<vector<Production>> lut(k,vector<Production>(1u<<B));
  auto pack=[&](unsigned phase, uint64_t word, unsigned length){
    Production z{};
    for(unsigned j=0;j<length;j++)if(word>>j&1)for(char c:p[(phase+j)%k]){
      assert(z.length<64);z.word|=uint64_t(c=='1')<<z.length++;
    }
    return z;
  };
  for(unsigned phase=0;phase<k;phase++)for(unsigned w=0;w<(1u<<B);w++)lut[phase][w]=pack(phase,w,B);
  // Positions h and t are global bit indices. Little-endian packed queue.
  vector<uint64_t> v(2);v[0]=1;
  uint64_t h=0,t=1,maxq=1;
  unsigned phase=0;
  auto read=[&](uint64_t i){
    const unsigned j=i%64;
    const uint64_t w=v[i/64]>>j;
    return unsigned((j==0?w:w|(v[i/64+1]<<(64-j)))&((1u<<B)-1));
  };
  auto append=[&](Production a){
    const unsigned j=t%64;
    const uint64_t i=t/64;
    if(v.size()<=i+1)v.resize(i+2);
    v[i]|=a.word<<j;
    if(j&&a.length+j>64)v[i+1]|=a.word>>(64-j);
    t+=a.length;
    if(v.size()<=t/64+1)v.resize(t/64+2);
  };
  while(h<cap && h<t){
    unsigned len=(t-h>=B && cap-h>=B) ? B:1;
    const unsigned w=read(h);
    append(len==B?lut[phase][w]:pack(phase,w&1,1));
    h+=len;
    if(len==1){if(++phase==k)phase=0;}
    else if(B%k)phase=(phase+B)%k;
    maxq=max(maxq,t-h);
  }
  cout<<code<<" "<<(h==t?"halt":"cutoff")<<" "<<h<<" queue "<<t-h<<" max_boundary_queue "<<maxq<<endl;
 }
}
