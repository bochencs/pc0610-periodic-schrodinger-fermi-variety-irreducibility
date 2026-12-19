"""Offline checks of finite identities and scale inequalities in the proof.

These checks do not decide irreducibility by sampling a potential.
"""
from fractions import Fraction as Q
from itertools import product
from math import prod


def require(ok, label):
    if not ok:
        raise ArithmeticError(label)


def planar():
    # Verify the exact signed area differential using rational data.
    for x, y, dx, dy, s, ds in product(range(-2, 3), repeat=6):
        if x == y == 0:
            continue
        s = Q(s, 3)
        ds = Q(ds, 5)
        radius = x*x + y*y
        energy = (s*s - 1) * radius
        a, b = -s*y, s*x
        da, db = -ds*y - s*dy, ds*x + s*dx
        change = a*db - b*da - (x*dy - y*dx)
        require(change * radius == energy * (x*dy-y*dx), "area differential")


def determinant(matrix):
    rows = [[Q(x) for x in row] for row in matrix]
    n = len(rows)
    value = Q(1)
    for i in range(n):
        j = next((j for j in range(i, n) if rows[j][i]), None)
        if j is None:
            return Q(0)
        if j != i:
            value = -value
            rows[i], rows[j] = rows[j], rows[i]
        value *= rows[i][i]
        for j in range(i+1, n):
            factor = rows[j][i] / rows[i][i]
            for k in range(i, n):
                rows[j][k] -= factor * rows[i][k]
    return value


def polynomial(roots):
    coeff = [Q(1)]
    for root in roots:
        new = [Q(0)] * (len(coeff)+1)
        for i, val in enumerate(coeff):
            new[i] -= val * root
            new[i+1] += val
        coeff = new
    return coeff[::-1]


def resultant(left, right):
    m, n = len(left), len(right)
    rows = []
    for poly, count in [(polynomial(left), n), (polynomial(right), m)]:
        for i in range(count):
            rows.append([0]*i + poly + [0]*(count-1-i))
    return determinant(rows)


def packets():
    # Repeated roots within one family and collisions at t = 0.
    left = [(0, 2), (0, 2), (5, -3)]
    right = [(0, -4), (1, 3), (1, 3), (-2, 1)]
    degree = len(left)*len(right)
    values = []
    for t in range(degree+1):
        p = [x+t*u for x, u in left]
        q = [x+t*u for x, u in right]
        r = resultant(p, q)
        require(r == prod(a-b for a in p for b in q), "root product")
        shift = Q(t*t+1, 7)
        require(resultant([x+shift for x in p], [x+shift for x in q]) == r,
                "common normal translation")
        values.append(r)
    require(any(values), "polynomial avoidance")
    for i in range(1, degree+1):
        values = [(y-x)/i for x, y in zip(values, values[1:])]
    expected = prod(u-v for _, u in left for _, v in right)
    require(values == [expected] and expected != 0, "resultant leading term")


def schur():
    # A finite tridiagonal Fourier matrix, separated retained modes.
    for n in range(4, 15):
        a = [[Q(2+i*i) if i == j else Q(1, 3) if abs(i-j) == 1 else Q(0)
              for j in range(n)] for i in range(n)]
        removed = [row[1:-1] for row in a[1:-1]]
        work = [row[:] for row in a]
        for i in range(1, n-1):
            for j in [0, *range(i+1, n)]:
                for k in [0, *range(i+1, n)]:
                    work[j][k] -= work[j][i]*work[i][k]/work[i][i]
        small = [[work[i][j] for j in (0, n-1)] for i in (0, n-1)]
        require(determinant(a) == determinant(removed)*determinant(small),
                "two-stage elimination")
        require(abs(small[0][1])*determinant(removed) == Q(1, 3)**(n-1),
                "minimum connecting path")


def scales():
    # Exponents for the geometric covering, growth of the penalty and
    # the shrinking base disk. The worst lattice exponent occurs at d=3.
    h = Q(1, 3000)
    require(2*Q(1, 1000) < min(Q(1, 10), Q(1, 5), Q(3, 20)), "union bound")
    require(h-Q(1, 2) < -Q(1, 4) and h+Q(3, 10) < Q(1, 2), "wall width")
    require(2*Q(3, 10)-Q(2, 5) > Q(1, 10), "side loss")
    require(Q(1, 40) < Q(1, 16) < Q(1, 10), "overlap exponents")
    require(-Q(2, 5)+Q(1, 4) < -Q(1, 40), "penalty derivative")
    # With R=t^40 the comparison below consists only of integer powers.
    for t in (4, 5, 8, 10, 20, 100):
        R = t**40
        gain = Q(1, 3*t*R)
        cost = Q(1, t**16)*(6*t**10*Q(4, R)+Q(16, R**2))
        require(gain > cost and 3*t**10 + Q(4, R) < t**12, "strict displacement")


if __name__ == "__main__":
    planar()
    packets()
    schur()
    scales()
    print("PASS  planar area, affine separation, Schur elimination, scale comparisons")
