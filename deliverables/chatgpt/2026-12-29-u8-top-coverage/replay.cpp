#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
#include <cassert>
using namespace std;
using Key = pair<int,int>;
using Keys = set<Key>;
Keys universe(int m) {
    int N=1<<m;
    Keys u;
    for(int a=1%N;;) {
        for(int t=0;t<N;t++) u.insert({a,t});
        a=3*a%N;
        if(a==1%N) break;
    }
    return u;
}
Keys keys(int m,int k) {
    const int N=1<<m;
    Keys S;
    // At these fixed depths k<=23, x+1 <= 3^k throughout, so uint64_t is exact.
    for(uint64_t r=0;r<(1ULL<<k);++r) {
        uint64_t x=r;
        int a=1%N;
        for(int j=0;j<k;++j) {
            if(x&1) { x=(3*x+1)/2; a=3*a%N; }
            else x/=2;
        }
        S.insert({a,int(x%N)});
    }
    return S;
}
Keys cls(const Keys& S,int m) {
    Keys C; int h=1<<(m-1);
    for(auto [a,t]:S) C.insert({a,t%h});
    return C;
}
Keys Pp(const Keys& S,int m) {
    Keys P; int h=1<<(m-1);
    for(auto [a,t]:S) if(t<h && S.count({a,t+h})) P.insert({a%h,t});
    return P;
}
void show(const Keys& S) {
    for(auto [a,t]:S) cout<<" ("<<a<<","<<t<<")";
    cout<<"\n";
}
int main() {
    for(auto [m,k]:vector<Key>{{2,4},{3,6}}) {
        auto S=keys(m,k), P=Pp(S,m), C=cls(S,m);
        auto U=universe(m);
        assert(C==cls(U,m));
        assert(P!=universe(m-1));
        cout<<"counterexample m="<<m<<" k="<<k<<" C="<<C.size()<<" of "<<cls(U,m).size()<<"\nS:"; show(S);
        cout<<"P':";show(P);
        if(m==2) assert((P==Keys{{1,0}}));
        if(m==3) {
            auto PP=Pp(P,m-1);
            assert(cls(P,m-1)==cls(universe(m-1),m-1));
            assert((PP==Keys{{1,0}}));
            cout<<"P' top classes="<<cls(P,m-1).size()<<"; P'':";show(PP);
        }
    }
    // Fixed cases sourced from Claude's pprime-review-note, not a threshold search.
    for(auto [m,k]:vector<Key>{{6,15},{7,23}}) {
        auto P=Pp(keys(m,k),m);
        assert(P==universe(m-1));
        cout<<"fixed certificate m="<<m<<" k="<<k<<" P'="<<P.size()<<" of "<<universe(m-1).size()<<" FULL\n";
    }
}
