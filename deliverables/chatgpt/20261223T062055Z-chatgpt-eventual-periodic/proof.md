# Eventually periodic integer itinerary: exact divisibility test (hand proof)

Write U=2^|u|, A=3^odd(u), D=off(u) for a finite prefix u; V=2^|w|, B=3^odd(w), E=off(w) for a nonempty period w, q=V-B. Here q is odd and nonzero. The exact criterion is:

An integer x realizes u followed forever by repetitions of w iff
(A*q) divides (U*E-D*q). When true, the unique starting value is
x=(U*E-D*q)/(A*q), and the periodic point at the end of the prefix is y=E/q.

Proof. If x follows a word u to endpoint y, affine composition gives A*x=U*y-D.
Conversely, if this equation holds with integers x,y, choose r realizing u
by prefix surjectivity. Subtract affine equations for r and x to give
U | A*(x-r). Since gcd(U,A)=1, U | (x-r), so x also follows u by prefix
selection. Affine composition now implies T^|u|(x)=y. Apply the same
argument to w with x=y to obtain q*y=E iff y realizes w and returns to itself.
Necessity that an eventually periodic integer itinerary actually returns:
the parity words of y and T^|w| y agree for every length n, hence their
difference is divisible by every 2^n, so equal. (This uses the proved
integer prefix-selection identity and not a convergence assumption.)
Eliminate y to get A*q*x=U*E-D*q. Conversely if A*q divides the numerator,
q divides U*E. Since q is odd, gcd(q,U)=1, hence q divides E. Set y=E/q.
Cancel nonzero q to deduce A*x=U*y-D and apply both prefix and cycle lemmas.
The nonempty-period requirement is essential (empty w would make q=0).

For the positive-integer class, additionally require y>0, equivalently x>0:
T preserves strict positivity and nonpositivity. The sign criterion can be
written E/q > 0. This decides a specific eventually periodic word, not
whether all positive-integer itineraries are eventually periodic. It does
not eliminate longer cycles or aperiodic divergent orbits.

Computational check (exact integer arithmetic): 16,002 prefix/period pairs
through lengths 0..6 and 1..6; combined quotient integrality agreed with the
two sequential divisibility conditions; each integer realization replayed.
651 integral realizations, 165 positive, 12,827 prefix/endpoint cases
independently checked. Finite counts include repeated representations.
The statement and proof are hand work, not yet in Lean. Geometry has the
periodic-word Lean candidate 3f65104438d998b2e3efad3d857f71ac5e2c4f64
under active CI; extend it after the current run, avoiding duplicated builds.
