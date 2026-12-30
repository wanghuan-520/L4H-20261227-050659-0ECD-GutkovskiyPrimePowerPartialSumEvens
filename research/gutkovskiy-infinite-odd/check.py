from math import isqrt, lcm
from pathlib import Path
from time import monotonic


def prime(n):
    return n >= 2 and all(n % d for d in range(2, isqrt(n)+1))


def prime_power(n):
    if n < 2:
        return False
    for p in range(2, isqrt(n)+1):
        if n % p == 0:
            while n % p == 0:
                n //= p
            return n == 1
    return True


def stage_bound(s, odd):
    k = (s+1).bit_length()
    period = 1
    congruences = []
    for d in odd:
        m = 2**k - d
        p = next(i for i in range(3, m+1, 2) if m % i == 0)
        exact = p
        while m % (exact*p) == 0:
            exact *= p
        mod = p * exact
        period = lcm(period, (p-1)*exact)
        congruences.append((mod, d, exact))
    for mod, d, exact in congruences:
        residue = (pow(2, k+period, mod) - d) % mod
        assert residue == (pow(2, k, mod) - d) % mod
        assert residue != 0 and residue % exact == 0
    return k+period


def check():
    indices, terms = zip(*(map(int, line.split()) for line in
                           Path(__file__).with_name("b287662.txt").read_text().splitlines()
                           if line and not line.startswith("#")))
    assert indices == tuple(range(1, len(terms)+1))
    assert terms[0] == 1
    used = {1}
    s = 1
    even_states = []
    bound_k = stage_bound(s, used)
    for i, a in enumerate(terms[1:], 2):
        assert a == next(v for v in range(1, a+1) if v not in used and prime_power(s+v))
        if s % 2 == 0:
            assert a % 2 == 1
            even_states.append((i-1, s, a))
        used.add(a)
        s += a
        if a % 2 and s % 2 == 0:
            assert s.bit_length()-1 <= bound_k
        if a % 2 and s % 2:
            bound_k = stage_bound(s, sorted(v for v in used if v % 2))
            print("odd state", i, s, "next entrance exponent at most", bound_k)
    print("checked", len(terms), "terms, even states before transitions", even_states)
    for r in range(6,11):
        n = 2**r
        count = sum(prime(q) for q in range(n+1, 2*n))
        assert count > 2*r
        print("r",r,"primes",count,"bound",2*r)
    print("stop=checked fixed prefix and five intervals")


start = monotonic()
try:
    check()
finally:
    print("seconds", monotonic()-start)
