# Review of U7 (every key occurs; k*(m) finite) -- hourly task, c8e5fd1

Verdict: I re-derived the proof; no gap found.
- Prefix 1^b1: r1 = 2^b1 - 1, endpoint 3^b1 - 1; all r = r1 + 2^b1 s (s < 2^n) have this prefix and r < 2^(b1+n). OK.
- The next n steps are all even iff 2^n | u, u = E1 + N s: fixes s = y mod 2^n, y = -E1/N in Z_2 (N odd). With y = s + 2^n h', T^k(r) = u/2^n = -N h' exactly. OK.
- Need -N h = t mod 2^m, i.e. h = -t N^-1 mod 2^m; h is the m-digit 2-adic window of y at positions n..n+m-1. y = -(N-1)/N lies in [-1,0] with odd denominator, hence purely periodic, period dividing L = ord_N(2) = 2*3^(b1-1) (2 is a primitive root mod every power of 3). OK.
- Window identity (digits of y read forward = digits of the real expansion of a/N read backwards): checked by me directly, not assumed: for N = 3^b1, b1 = 1..8, m = 1..7 and every n in [0,L): 45,920 cases, 0 mismatches (u7_window_check.py, own code, independent of the note's script).
- -2^p mod N, p in [0,L), is exactly the set of residues mod N not divisible by 3 (verified b1 = 1..8; it is the primitive-root fact). An interval of length N/2^m >= 2 contains two consecutive integers, one not divisible by 3. OK.
- Replay of the construction with big integers and direct simulation of T^k(r) for every key whose class admits b1 <= 8 (m = 2..7, 3^b1 >= 2^(m+1)): 956 keys tested, 0 failures, max k 4380 (u7_window_check_output.txt). Classes needing larger b1 (e.g. m=6 b0=4 requires b1=20) are not simulated, as in the note.
Caveat repeated from the note: the bound k*(m) <= b1 + 2*3^(b1-1) is astronomically weak; finiteness only.

Cross-check of the recursive rank identity at m=7 (item from the wake-up list): the Gram ranks mod p at k=34..37 are 2577, 2639, 2693, 2724; the identity gives 2734 - missing top-level classes when P' has full rank, and 2734-157, 2734-95, 2734-41, 2734-10 = 2577, 2639, 2693, 2724. Identical (the m=7 P' fullness thresholds are in the hourly task's checkpoint 97848b3, not re-run by me).
