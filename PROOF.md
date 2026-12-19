# Irreducibility of the fixed-energy variety of a periodic scalar Schrödinger operator

## 1. Statement and conventions

Let $V$ be real, smooth and invariant under translations by $\mathbb Z^d$, which need not be its full group of periods. Write $\bar V$ for its cell average. Consider the set of $k$ modulo $2\pi\mathbb Z^d$ for which $(-i\nabla+k)^2+V$ on the torus, with domain $H^2$, has eigenvalue $E$.

**Theorem.** For $d\ge3$ this analytic set is irreducible at every real $E$. For $d=2$ it is irreducible if $E\notin\bar V+4\pi\mathbb Z$. The latter exclusion is only a sufficient condition.

This is the fixed-energy question in Kuchment's 2016 survey, Conjecture 5.35. A related theorem of Liu (2026, arXiv 2609.16763) establishes irreducibility with the energy allowed to vary. We keep the energy fixed throughout. In the plane, the oriented area of one end gives an integrality obstruction to separating the two ends. In higher dimensions we work on large circles of imaginary momenta. For each sufficiently large imaginary momentum the free directions form a connected sphere. We first show how to follow an isolated Fourier mode, then how to exclude another component confined to the regions of resonance. The latter step needs control of clusters, even when there is no way to select a single simple root continuously through a collision.

Put $z=k/(2\pi)=x+iy$, $\lambda=(E-\bar V)/(4\pi^2)$, and let $U$ be convolution by the Fourier coefficients of $(V-\bar V)/(4\pi^2)$. The matrix to test on square summable Fourier sequences is
$$
 D+U,\qquad D_n=(z+n)^2-\lambda,\qquad n\in\mathbb Z^d.
$$
Squares and dot products in holomorphic formulas are bilinear. The diagonal of $U$ vanishes. Write $B=\sum_h|U_h|$. Every polynomial moment of this sum is finite. A zero requires some $|D_n|\le B$, by the Neumann series (including the case $B=0$). In bounded charts one can eliminate all but a finite number of indices by the same series. The inverse on the eliminated space maps into the operator domain by the equation. The determinant of the resulting Schur complement defines the set locally. Two such determinants differ by a nonvanishing factor, as is seen by keeping the union of the two finite sets first and using the finite block determinant formula. Here one may always take finite sets containing all small diagonal entries on the chart, so every intermediate eliminated block is invertible. There are invertible points, for instance $x_1=1/2,\ y=T e_1$ with $T>B$. As the quotient is connected, the local determinants cannot vanish identically on any open set, by the identity theorem and agreement up to units on overlaps. Thus the set $F$ is a hypersurface in $\mathcal X=\mathbb C^d/\mathbb Z^d$.

We use the standard local theory of analytic sets (Weierstrass preparation, local factorization and analytic continuation of irreducible germs). In particular the global irreducible components are locally finite, pure of codimension one and closed. Each is locally given by a reduced product of irreducible factors. A simple determinant zero belongs to just one component.

### Lemma 1.1. Persistence of intersection

Let $C$ be a closed analytic hypersurface in $\mathcal X$ and let $\Omega\subset\mathbb C$ be bounded and open. Suppose $g_\tau$ is a continuous family of maps into $\mathcal X$, holomorphic on a neighborhood of $\overline\Omega$, with $g_\tau(\partial\Omega)$ disjoint from $C$. Continuity here includes joint continuity up to the boundary. On a connected parameter space, either every $g_\tau(\Omega)$ meets $C$ or none does.

**Proof.** If $g_\tau(\overline\Omega)$ at one parameter misses $C$, it continues to miss $C$ nearby by compactness of $\overline\Omega$ and closedness of $C$. If $g_\tau(\zeta_0)\in C$ for $\zeta_0\in\Omega$, the preimage of $C$ is analytic in the variable $\zeta$. It cannot contain the whole connected component of $\Omega$ containing $\zeta_0$, since that component has a boundary point on $\partial\Omega$ and $C$ is closed. By the one-variable identity theorem applied to successive local defining functions, $\zeta_0$ is thus isolated. Take a small closed round disk about it inside $\Omega$, mapped into a chart where $C$ is defined by one holomorphic equation, with no intersection on the small circle. For nearby parameters the image stays in that chart and joint continuity on the compact circle makes the change in the pulled-back equation smaller than its original minimum modulus. Let $f$ and $\widetilde f$ denote the old and new pulled-back equations. For $0\le u\le1$, $f_u=f+u(\widetilde f-f)$ has no boundary zero, so on the positively oriented small circle
$$
 \frac1{2\pi i}\oint \frac{f_u'(\zeta)}{f_u(\zeta)}\,d\zeta
$$
is continuous in $u$. It is the integer zero count inside. To see this, factor out the finitely many zeros with multiplicities, leaving a holomorphic nonvanishing factor whose logarithmic derivative integrates to zero by Cauchy's theorem. Each linear factor contributes one to the normalized integral. Thus the count remains positive at $u=1$. Both alternatives are open, proving the assertion. This proof also works for a union of overlapping open disks, with no regularity requirement on its boundary. $\square$

### Lemma 1.2. Convexity for missed tori

Let $C$ be a closed analytic hypersurface in $\mathcal X$, in particular any one component of $F$. Write $T_y=\{[x+iy]:x\in\mathbb R^d\}$ and
$$
 \mathcal M_C=\{y\in\mathbb R^d:T_y\cap C=\varnothing\}.
$$
For any path connected $Y\subset\mathcal M_C$ we have
$\operatorname{conv}Y\subset\mathcal M_C$. Equivalently, **each connected component** of $\mathcal M_C$ is convex.

**Proof.** Identify $\mathcal X$ topologically with $(\mathbb R^d/\mathbb Z^d)\times\mathbb R^d$. If $y_j\to y$ and $[x_j+iy_j]\in C$, compactness of the first factor gives a subsequence converging to a point of $C$ over $y$. Hence $\mathcal M_C$ is open. In an open subset of Euclidean space the points reachable from a given point by polygonal paths form a relatively open and relatively closed set in its connected component, by joining nearby points within small balls. Thus its components are path connected. Applying the claimed inclusion to such a component shows its convex hull stays in the component, since the hull is connected. Conversely, if each component is convex, the inclusion holds for every path connected $Y$ because it lies in one component. We prove the inclusion directly.

**A contractible loop with controlled mean.** Fix
$$
 y^\circ=\sum_{j=1}^m\theta_j y_j,\qquad
 y_j\in Y,\quad \theta_j\ge0,\quad \sum_j\theta_j=1.
$$
Take continuous paths $\gamma_j:[0,1]\to Y$ from $y_1$ to $y_j$, using a constant path for $j=1$. Their union of images $K$ is compact. Choose $\delta>0$ so that the closed $3\delta$-neighborhood of $K$ is in $\mathcal M_C$, possible by openness and compactness. Regard the circle as $[0,1]$ with endpoints identified and use measure $dt$. For $0<\eta<1$ concatenate, in order of $j$, the following three pieces of a loop $h_\tau$, $0\le\tau\le1$.

1. Traverse $\gamma_j(\tau u)$ for $0\le u\le1$ in time $\eta/(2m)$, with $u$ linear in time.
2. Stay at $\gamma_j(\tau)$ for time $(1-\eta)\theta_j$.
3. Retrace the first piece in time $\eta/(2m)$.

The times sum to one and the pieces agree at the joins, including when a waiting time vanishes. The common time partition and continuity of the paths give a jointly continuous homotopy in $K$ from $h_0\equiv y_1$ to $h_1$. Its final mean is
$$
 \mu=\int_0^1 h_1(t)\,dt
 =(1-\eta)y^\circ+\frac{\eta}{m}\sum_j\int_0^1\gamma_j(u)\,du .
$$
The paths and $\delta$ were fixed before $\eta$. Choose $\eta$ small enough that $|\Delta|<\delta$ for $\Delta=y^\circ-\mu$. We will use this same correction for the whole homotopy.

**Simultaneous polynomial approximation.** For integers $N\ge1$ set
$$
 \begin{aligned}
 K_N(u)&=\frac1N\left|\sum_{k=0}^{N-1}e^{2\pi iku}\right|^2
 =\sum_{|k|<N}(1-|k|/N)e^{2\pi iku},\\
 H_\tau(t)&=\int_0^1 K_N(u)h_\tau(t-u)\,du .
 \end{aligned}
$$
The expansion follows by counting pairs of frequencies. The kernel is nonnegative with integral one, so convolution preserves constant loops. Integrating first in $t$ and using periodicity gives $\int_0^1 H_\tau(t)\,dt=\int_0^1h_\tau(t)\,dt$. Joint uniform continuity gives $0<\alpha<1/2$ such that $|h_\tau(t-u)-h_\tau(t)|<\delta/2$ whenever $\operatorname{dist}(u,\mathbb Z)<\alpha$, uniformly in $\tau,t$. Elsewhere the geometric sum gives $K_N(u)\le 1/(N\sin^2(\pi\alpha))$. The remaining contribution to the approximation error is at most $2\max_{y\in K}|y|/(N\sin^2(\pi\alpha))$. Choose a single $N$ making this less than $\delta/2$. Thus $H_\tau+\Delta$ stays within $2\delta$ of $K$, and its final mean is exactly $y^\circ$.

**Harmonic extension and conjugate.** Write the real vector-valued trigonometric polynomial $H_\tau(t)+\Delta$ as
$$
 c_\tau+\sum_{k=1}^{N-1}
 (a_{k,\tau}\cos(2\pi kt)+b_{k,\tau}\sin(2\pi kt)).
$$
All coefficients depend continuously on $\tau$ by the integral formula, and $c_1=y^\circ$. For an arbitrary $x^\circ\in\mathbb R^d$ form the holomorphic polynomial
$$
 G_\tau(\zeta)=x^\circ+i c_\tau+
 \sum_{k=1}^{N-1}(b_{k,\tau}+i a_{k,\tau})\zeta^k .
$$
At $\zeta=q e^{2\pi it}$ its imaginary part is the displayed Fourier sum with the $k$-th oscillation multiplied by $q^k$. The corresponding real oscillation is $q^k(b_{k,\tau}\cos(2\pi kt)-a_{k,\tau}\sin(2\pi kt))$. This constructs the harmonic extension and its conjugate with prescribed real center, coordinate by coordinate.

**Persistence and the exact center.** Project $G_\tau$ to $\mathcal X$. On the unit circle every imaginary part is in $\mathcal M_C$, independently of the real part. At $\tau=0$ all oscillations vanish and the constant disk is disjoint from $C$. Lemma 1.1 on the unit disk and $[0,1]$ now gives disjointness throughout. In particular $[G_1(0)]=[x^\circ+i y^\circ]\notin C$. Varying $x^\circ$ proves the claim for the whole torus, and finite convex combinations exhaust the convex hull. $\square$

The connectedness qualification matters for general hypersurfaces. For example $[z_1]=0$ in the first quotient coordinate defines a connected smooth hypersurface, hence an irreducible one. Its missed set is $\{y:y_1\ne0\}$, two open half-spaces. We will use Lemma 1.2 on a loop in §2 and on a connected union of circles in §4.

## 2. The plane

Let $J$ be rotation by a right angle and $r=|y|$. For large $r$, $|D_n|\le B$ implies
$$
 x+n=\sigma Jy\sqrt{1+\lambda/r^2}+O(1/r),\qquad \sigma=\pm1 .
$$
This follows by resolving along $y,Jy$. Delete the disks of radius $|a|^{-1/2}$ about $a\in\tfrac12\mathbb Z^2$ at large radius. In the exterior of these disks the two displayed centers modulo the lattice are separated by at least $c r^{-1/2}$. The same estimates below hold up to the disk boundaries.

Over this region there are precisely two smooth graphs, one at each sign. Here are details of the estimates. In a fixed $C/r$ ball about one lifted center (choose $n=0$), every other diagonal has modulus at least $c\sqrt r$. Indeed the map $u\mapsto ((u+iy)^2-\lambda)/r^2$ in $u/r$ has two uniformly simple real zeros and is bounded away from zero off their neighborhoods, with quadratic growth at infinity. Thus the eliminated inverse has norm $O(r^{-1/2})$. Its first derivatives in $x,y$ are $O(1)$, by differentiating the inverse diagonal and the Neumann series, using quadratic growth for $|h|>5r$. The scalar equation is $D_0+O(r^{-1/2})=0$ with error derivatives $O(1)$. The real differential of $D_0$ in $x$ has inverse of norm $O(1/r)$ at the center. Inverting that linear part gives a contraction on the closed $C/r$ ball for large $r$, since the quadratic remainder has derivative $O(C/r)$. This proves existence, uniqueness, simplicity and
$$
 x_\sigma(y)=\sigma Jy\sqrt{1+\lambda/r^2}+O(r^{-3/2}),\qquad
 |d x_\sigma/dy|=O(1).
$$
These are single-valued real lifts, selected near the indicated centers. All statements over the exterior extend locally past its boundary by the same estimates with slightly smaller separation constants.

At large distances the deleted disks are disjoint. All sufficiently distant points of their exterior are connected through that exterior in the range of the estimates, by detouring around disks. Thus each graph there lies on one component. Every component must occur in this way by Lemma 1.2. Indeed, a component missing both graphs would miss all tori over each sufficiently distant exterior loop, hence also over its convex hull. The loops constructed below have convex hulls containing arbitrarily large balls about zero. If there are two components, fix one. Take a smooth positively oriented simple loop $\Gamma_R$ in the exterior around the origin, with $r=R+O(1)$ and length $O(R)$. Such loops follow the radius $R$ circle, detouring around slightly enlarged disks and smoothing the joins. Only $O(R)$ centers occur in the width-two annulus by packing.

The part of the chosen component over the bounded interior has just the one lifted graph modulo the lattice on its boundary. Use the normalization of the analytic curve, so this part becomes a compact oriented surface with smooth boundary (normalization is proper and is an isomorphism at smooth points). The boundary orientation may reverse the loop, which changes both integrals below by the same sign. On the surface
$dx_1\wedge dx_2=dy_1\wedge dy_2$ by taking real parts of $dz_1\wedge dz_2=0$. Stokes' theorem and the integral periods of the unit torus area form give
$$
 \oint_{\Gamma_R} x_1\,dx_2-\oint_{\Gamma_R} y_1\,dy_2\in\mathbb Z.
$$
Indeed the real boundary map lifts to a closed loop in the plane. Cap it there and project the cap to the torus. The integral over the closed surface is the integer degree, while the cap integral is the signed boundary area.

Replacing $x$ by its displayed leading term costs $O(R^{-1/2})$ by integration by parts and the length and derivative bounds. In the symmetric area primitive $(x_1dx_2-x_2dx_1)/2$ the change from $y$ to this leading term is exactly $(\lambda/2)d\arg y$. Hence $\pi\lambda\in\mathbb Z$, as asserted.

## 3. Local groups of modes in higher dimension

Assume $d\ge3$. Fix $d,U,\lambda$ throughout. Unless further parameters are specified, all constants and thresholds for sufficiently large $R$ depend only on these data. They are uniform in the lift $x$, the chart and the packet. Norms on complex vectors are Euclidean and matrix norms are operator norms on the corresponding Hilbert spaces. Put
$$
 \epsilon=\frac1{1000d},\quad H=R^\epsilon,\quad
 A=10^5(1+B+|\lambda|),\qquad R/2<|y|<2R .
$$
Call $y$ **admissible** if the vectors
$$
 h\in\mathbb Z^d,\qquad 0<|h|\le10H,\qquad |y\cdot h|\le R^{1/10}
$$
span at most a real line, and **good** if there are none. A chart inherits the designation of its center $z=x+iy$. Use
$$
 b=y/|y|,\qquad z'=z+(v+s b)/R,\qquad
 v\in b^\perp_{\mathbb C},\quad s\in\mathbb C,\quad |v|\le1,\quad |s|\le10 .
$$
Choose any real orthonormal frame for $b^\perp$ to take complex coordinates on the base. All decompositions into indices below are fixed at the center, including when evaluating at $z'$. We work in admissible charts until stated otherwise.

### Lemma 3.1. Packets and the Schur estimate

Let $\mathcal C=\{n:|D_n(z)|\le A\}$ be the core. Join its indices at distance at most $H$ and call the connected groups packets. There are $O(R^d)$ core indices. Each packet has at most
$K=4+\lceil 2\sqrt{2A}\rceil$ indices and diameter at most $KH$. In good charts each is a singleton.

Let $M$ be the exact Schur matrix on $\mathcal C$ at $z'$. For each packet $P$ restrict the original operator to
$I_P=\{l\in\mathbb Z^d:\operatorname{dist}(l,P)\le H/4\}$
and eliminate $I_P\setminus P$ to form $M_P$. These matrices are holomorphic and uniformly bounded on the chart, with
$$
 \left\|M-\bigoplus_P M_P\right\|\le C_N R^{-N}
 \qquad\text{for every fixed }N>0 .                         \tag{1}
$$
On smaller fixed closed charts their derivatives of each fixed order are uniformly bounded.

**Proof.** Put $p_n=x+n$. In the core,
$$
 \big||p_n|^2-|y|^2-\lambda\big|\le A,\qquad
 |p_n\cdot b|\le A/(2|y|).
$$
Thus $|p_n|\le3R$ for large $R$, giving the count by lattice packing. Each edge difference $h$ has $|y\cdot h|\le A\le R^{1/10}$, so all edges are parallel, or absent in a good chart. Along any line through a nonsingleton packet the real diagonal is $t^2+c$ in arclength from its minimum. The condition $|t^2+c|\le A$ gives at most two intervals of total length at most $2\sqrt{2A}$, by subtracting the square roots of the nonnegative endpoints for $t^2$. Distinct lattice sites have spacing at least one. This gives the stated size and then the diameter by a simple edge path. Different packets have mutual distance greater than $H$, so $I_P$ contains no other core indices.

For $|p_n|\le5R$ the change of diagonal is bounded by $2(5R+2R)11/R+121/R^2<200$ for large $R$. For $|p_n|>5R$ the real part at $z'$ is bounded below by a positive constant times $|p_n|^2$, using $|z'-z|\le11/R$. Every eliminated diagonal has modulus at least $A/2$, and the retained ones are bounded by $A+200$. Writing $D_e$ for an eliminated diagonal matrix and $U_e$ for the compression of $U$, the eliminated inverse
$$
 D_e^{-1}\sum_{j\ge0}(-U_e D_e^{-1})^j
$$
has norm at most $(2/A)/(1-2B/A)$. It maps into the operator domain by the equation. The estimates have slack on a neighborhood of the closed chart. The reciprocal diagonals are holomorphic there in operator norm by uniform truncation of their quadratically decaying tails. The Schur formula and $\|U\|\le B$ give holomorphy and the uniform matrix bounds. Cauchy's inequalities give the derivative assertions.

In the expansion of $M$ a path with $l\ge1$ convolution steps has $l-1$ intermediate noncore sites, each contributing a reciprocal diagonal. This includes the direct $l=1$ term. The sum of absolute weights with either endpoint fixed is at most $B^l(2/A)^{l-1}$ by summing over unrestricted increments. For a path omitted from the direct sum, either the endpoints lie in different packets or the path leaves the neighborhood of their common packet. In both cases the sum $S$ of the lengths of its steps is at least $H/4$. For an integer $q\ge1$,
$S^q\le l^{q-1}\sum_{j=1}^l |h_j|^q$ for increments $h_j$. With $B_q=\sum_h |h|^q|U_h|$, the row and column sums of omitted terms are therefore bounded by
$$
 (4/H)^q B_q\sum_{l\ge1}l^q(2B/A)^{l-1}.
$$
For $B=0$ the difference vanishes. Otherwise the sum is finite and $q$ can be chosen with $\epsilon q\ge N$. The row and column norm bound proves (1). The same argument with any cutoff $S_0$ bounds the contribution of paths of length $S>S_0$ by $O_q(S_0^{-q})$. $\square$

### Lemma 3.2. Limits on lattice lines and compact resolvent

From any sequence of packets with $R$ tending to infinity one can extract a subsequence of fixed size, with indices ordered so that $M_P(s,0)$ converges locally uniformly on $|s|<9$ to a direct sum of finite Schur matrices. Each summand comes from an operator $T+2i\rho s I$ on a subgroup $\Lambda\subset\mathbb Z^d$ of rank at most one, with $1/2\le\rho\le2$. The operator $T$ has compact resolvent. The limiting determinant is not identically zero.

**Proof.** Take a subsequence of fixed size with $|y|/R\to\rho$ and with each pairwise difference of ordered indices either fixed or tending to infinity in norm. This is possible by discreteness and the finite size bound. Partition the packet into classes of bounded differences. For each class with representative $n$ (depending on the chart), use a diagonal subsequence over $h\in\mathbb Z^d$ so that core membership of $n+h$ stabilizes and $D_{n+h}(z)$ either converges in $\mathbb C$ or diverges in modulus. In particular $D_n(z)\to d_0$ is finite. Since
$$
 D_{n+h}(z)-D_n(z)-|h|^2=2(p_n+iy)\cdot h ,
$$
the offsets with finite limit form an additive subgroup $\Lambda$. The limits of the right side define an additive function $\ell$ on it. For every fixed $h\in\Lambda$, $|y\cdot h|$ stays bounded. Two independent such offsets would violate admissibility for large $R$. Thus $\Lambda$ is trivial or generated by a single nonzero integer vector, and $\ell$ is linear along it. The stabilized core offsets are exactly the finite list $S$ from this class, because any fixed core offset is eventually joined to $n$. We retain this list even if a limiting modulus equals $A$.

For fixed $h$ the additional diagonal term in the normal direction is
$$
 2s(p_n\cdot b+h\cdot b+i|y|)/R+s^2/R^2\ \longrightarrow\ 2i\rho s .
$$
On $\ell^2(\Lambda)$ define
$$
 d_h=d_0+\ell(h)+|h|^2,\qquad
 T=\operatorname{diag}(d_h)+U_\Lambda,\qquad
 (U_\Lambda)_{hk}=U_{h-k}.
$$
Use the maximal diagonal domain $\{f:(d_h f_h)_h\in\ell^2\}$. For $h\in\Lambda\setminus S$, $|d_h|\ge A$. Hence these sites can be eliminated by the same series for $|s|\le9$, since $|2i\rho s|\le36$. Denote the resulting matrix on $S$ by $G(s)$.

To verify convergence, truncate the path expansions at total length $S_0$. Every nonzero step has length at least one, and zero steps give zero weight because $U_0=0$. Only finitely many paths from a given site remain, involving fixed offsets, all eventually in $I_P$. No such path joins different classes for large $R$. An intermediate divergent diagonal gives a factor tending uniformly to zero on compact $s$-disks. All other surviving terms converge to precisely the corresponding terms in $G(s)$, including the direct terms. The tail estimate of Lemma 3.1 applies both before and after passage to the limit. Letting $S_0$ grow gives the claimed convergence in bounded dimension.

For the resolvent, the diagonal is closed and densely defined (it contains finitely supported vectors in its domain), and $U_\Lambda$ is bounded by $B$. On a line $\operatorname{Re}d_h\ge |h|^2-C(1+|h|)$ for a constant of this limit. Choose a real $L>0$ with $\inf_h\operatorname{Re}(d_h+L)>2B+1$. The diagonal inverse $Q=\operatorname{diag}((d_h+L)^{-1})$ is compact, since the operator norm of the discarded tail beyond $|h|=m$ is $\sup_{|h|>m}|d_h+L|^{-1}$, tending to zero on a line. In rank zero this is automatic. Then
$$
 (T+LI)^{-1}=Q(I+U_\Lambda Q)^{-1}
$$
exists by a norm-convergent series and is compact. The resolvent identity gives compactness at every resolvent point.

For clarity, discreteness here also follows directly by finite elimination. On any disk $|s|<M_0$ containing both $|s|\le9$ and $s=L/(2i\rho)$, retain a large enough finite set that outside it $|d_h|>2B+2\rho M_0+1$. Eliminate the rest on that disk. The finite determinant is holomorphic and nonzero at $L/(2i\rho)$, so its zeros are isolated. They are precisely the noninvertible points of $T+2i\rho s I$ there. On $|s|<9$ these points are also exactly the zeros of $\det G(s)$ by invertibility of the eliminated block on $\Lambda\setminus S$. Thus no summand determinant vanishes identically, and neither does their finite product. $\square$

### Lemma 3.3. Uniform circles, counts and inverse bounds

There exist $a\in(0,1/2)$, $\kappa,g>0$ and an integer $J_0\ge1$ with the following properties. For each packet one can fix radii
$$
 1<r_P^-<2,\qquad 4<r_P^+<5
$$
so that for all $|v|\le a$ both circles have $|F_P(s,v)|\ge\kappa$, where $F_P=\det M_P$. The number of zeros inside each circle, counted with multiplicity, is constant in $v$ and at most $J_0$. All zeros in $|s|\le6$ are at distance at least $g$ from each circle. Write $p_P,q_P$ for the monic polynomials of the inner and outer zeros, respectively, allowing the constant $1$. Their coefficients are holomorphic in $v$ and uniformly bounded. If $|s|\le4$ and the distance to every root of $q_P$ is at least $\eta$, $0<\eta\le1$, then
$$
 \|M_P(s,v)^{-1}\|\le C\eta^{-J_0}.                          \tag{2}
$$

**Proof.** First take $v=0$. If simultaneous uniform bounds were impossible, for each integer $j$ arbitrarily large we could take $R\ge j$ and a packet with no pair of circles satisfying lower bound $1/j$ and count bound $j$. Extract the subsequence of Lemma 3.2. The limit determinant has finitely many zeros on $|s|\le6$. Choose a circle in each indicated interval avoiding them. The minimum modulus on the two circles is positive, and uniform convergence and Rouché's theorem give at least half this minimum and the fixed limiting counts for all sufficiently late members. This contradicts the choice. Fix circles with the resulting common lower bound $2\kappa$ and count bound $J_0$.

By Lemma 3.1 and the size bound, $F_P$ and its first derivatives are uniformly bounded on $|s|\le7,\ |v|\le1/2$. Choose $a$ small enough that variation from $v=0$ on the circles is less than $\kappa$. Rouché gives the counts, and the derivative bound in $s$ gives the gap $g$ by comparison with a nearest point of each circle. For either circle $\Gamma$, the sums of the $k$-th powers of the roots inside are
$$
 \frac{1}{2\pi i}\int_\Gamma s^k\,\frac{\partial_s F_P(s,v)}{F_P(s,v)}\,ds .
$$
These are holomorphic in $v$ and bounded for $1\le k\le J_0$. Newton's identities give the assertions for the coefficients, with no choice of individual root functions. For fixed $v$ the quotient by the corresponding monic polynomial extends holomorphically and without zeros over the closed disk. On the boundary its modulus is at least $\kappa/10^{J_0}$ because every root difference from a boundary point has modulus at most $10$. Apply the maximum principle to its reciprocal. In the outer disk this gives $|F_P|\ge(\kappa/10^{J_0})\eta^{J_0}$ under the hypotheses of (2). The adjugate is uniformly bounded by the entry and size bounds, giving (2). $\square$

### Lemma 3.4. A uniform Taylor coefficient for each cross-resultant

For distinct packets $P,Q$ take $p=p_P$ or $q_P$ and $q=q_Q$. Set
$$
 f(v)=\operatorname{Res}_s(p,q)
     =\prod_{\alpha:p(\alpha,v)=0}\ \prod_{\beta:q(\beta,v)=0}(\alpha-\beta)
$$
with multiplicities. Empty products are $1$. The functions are holomorphic and bounded by a common $M_f\ge2$ for $|v|\le a$. There are a fixed integer $J\ge1$ and $c>0$ such that in any of the base frames
$$
 \max_{|\nu|\le J}|[v^\nu] f|\ \ge\ cR^{-J}.
$$
Here $[v^\nu]$ denotes a Taylor coefficient at zero.

**Proof.** The resultant is polynomial in the coefficients and the product is bounded by $10^{J_0^2}$. If either degree is zero the assertion follows from $f=1$. We prove the lower bound by a subsequence argument that keeps track of the change of scale.

**Choice of direction.** Given any sequence of nonconstant pairs (both degrees positive) with $R$ tending to infinity, pass to subsequences as in Lemma 3.2 simultaneously for both packets. Fix the choice of inner or outer polynomial, the degrees and the packet sizes along the subsequence. We can also suppose the chosen radii and $b$ converge. The limiting circles remain free of zeros by the uniform lower bound and convergence. Choose fixed positions in the ordered packets, giving representatives $n\in P,m\in Q$ and write $D=|m-n|>H$. Every cross distance is between $D/(1+2K)$ and $(1+2K)D$, since any two differ by at most $2KH$ and the minimum exceeds $H$. Pass to a further subsequence so all differences of core indices in $P\cup Q$ divided by $D$ converge. The limits are perpendicular to the limit of $b$ by Lemma 3.1, and none of the cross limits is zero. In that perpendicular space choose a real unit vector with nonzero dot product with every cross limit, possible because finitely many proper hyperplanes cannot cover it. Project it onto the successive $b^\perp$ and normalize to obtain $w$ converging to that vector.

**A shift on a fixed parameter disk.** For complex $t$ put
$$
 \delta=t w/D+\beta(t)b,\qquad
 D_n(z+\delta)=D_n(z),\quad \beta(0)=0.
$$
Writing $a_n=p_n\cdot b+i|y|$ and $c_n(t)=2t\,p_n\cdot w/D+t^2/D^2$, the equation is $\beta^2+2a_n\beta+c_n(t)=0$. Since $|a_n|\ge R/2$ and $|p_n|\le3R$, on $|t|\le1$ the ratio $|c_n(t)/a_n^2|$ is $O(|t|/(RD))$. The square root near one gives
$\beta=a_n(\sqrt{1-c_n(t)/a_n^2}-1)$, holomorphic with $|\beta|\le C|t|/D$.

Evaluate the two **localized** restrictions at $z+\delta+s b/R$, keeping their original index sets. Compared to $z+s b/R$ the diagonal change at $l$ is exactly
$$
 2(l-n)\cdot\delta+2s\beta/R .
$$
For $l\in I_P\cup I_Q$ we have $|l-n|\le D+(K+1)H$, so the change is bounded by $C_K|t|$ on $|s|\le8$. This estimate needs no bound on the shift at distant Fourier sites. By reducing the fixed $t$-radius we retain the eliminated diagonal bound $A/2$ (use the slack in Lemma 3.1). The resolvent identity on the eliminated block then bounds the change of each Schur matrix by $C|t|$ and that of its determinant by $C'|t|$ in bounded dimension. Reduce the radius once more so that both chosen contours still have modulus at least $\kappa/2$. All these radii are independent of the sequence member.

**Limit of the moving roots.** In a bounded-distance class with representative $l$, set
$u_l=\lim (l-n)\cdot w/D$. At every fixed offset $l+h$ the displayed diagonal change tends to $2tu_l$ locally uniformly. Indeed $(l-n)\cdot b=O(1/R)$, $D>H$ tends to infinity, and $h$ is fixed. The truncated paths and the uniform tail bound of Lemmas 3.1–3.2 therefore give convergence in $(s,t)$ to the same class Schur matrix with scalar $2tu_l$ added to the operator **before** elimination. For this class the limit is
$$
 G_l\big(s+t u_l/(i\rho)\big),
$$
where $G_l$ is its unshifted matrix. We work on $|s|\le6$ and shrink the $t$-disk as needed to stay within $|s+t u_l/(i\rho)|<8$. Each limiting class determinant is nonzero on its packet's contour at $t=0$, since their product is. Its enclosed roots therefore translate by $-t u_l/(i\rho)$ with unchanged multiplicities for small $|t|$. Indeed there is a zero-free annulus about that contour for each of the finitely many classes, and the translations can be taken smaller than its half-width.

The coefficients of the shifted root polynomials converge locally uniformly to those for the limiting contours. This follows from the integrals of Lemma 3.3 by parametrizing the converging circles, using convergence of the $s$-derivatives by Cauchy's formula and the boundary lower bound. Hence their resultant $\widetilde f(t)$ converges locally uniformly to a polynomial in $t$. Each limiting cross difference has nonzero slope since $u_l-u_{l'}\ne0$ for representatives of different packets by the choice of $w$. If the degrees are $m_1,m_2$, the coefficient of order $j=m_1m_2$ is the product of all these slopes, nonzero even with repeated roots. By Cauchy's formula $|[t^j]\widetilde f|$ is bounded below by a positive subsequence-dependent constant for all late members.

**Return to the original coordinates.** For each finite member, as germs at zero,
$$
 \widetilde f(t)=f(Rt w/D).
$$
In fact the shifted normal coordinate $s$ corresponds to the old coordinate $s+R\beta(t)$ and the old base $Rt w/D$. For that member only, take $t$ so small that the old base lies in $|v|<a$ and the common translation is smaller than the circle gap. Then exactly the same root multisets are selected up to this translation, which cancels from every difference. No uniform radius for this identity is required. Consequently
$$
 \left|\sum_{|\nu|=j} [v^\nu]f\, w^\nu\right|
   =(D/R)^j |[t^j]\widetilde f|\ \ge\ c'R^{-j}
$$
on the subsequence, using $D>H\ge1$. Since $|w^\nu|\le1$ and the number of terms is bounded in terms of $d,j$, the same power bound holds for some coefficient with a smaller $c'$. If the lemma failed we could choose the $k$-th pair with $R\ge k$ and every coefficient through order $k$ smaller than $R^{-k}/k$. The extracted fixed order $j$ and positive constant contradict this for large $k$. $\square$

### Lemma 3.5. A one-variable estimate off small disks

Fix $\sigma>0$, $A_0\ge0$ and the bound $M_f$ of Lemma 3.4. Suppose $g$ is holomorphic and bounded by $M_f$ on $|t|<R^\sigma$ and $|g(0)|\ge R^{-A_0}$. There are at most $m_0$ zeros in $|t|\le8$, counting multiplicities, where $m_0$ depends only on these fixed data. For any fixed $p>0$,
$$
 |g(t)|\ge R^{-B_0}\qquad
 (|t|\le3,\quad |t-\alpha|\ge R^{-p}\text{ for all zeros }|\alpha|\le8)
$$
for a fixed $B_0$ depending additionally on $p$.

**Proof.** Choose a zero-free circumference of radius between $R^\sigma/2$ and $3R^\sigma/4$. In Jensen's formula each zero in $|t|\le8$ contributes at least $\log(R^\sigma/16)$, and the total is at most $\log M_f+A_0\log R$. Thus the number of zeros there is at most $(\log M_f+A_0\log R)/\log(R^\sigma/16)$, bounded for large $R$. Fix an integer upper bound $m_0$. Choose $6<\rho_0<8$ avoiding zero moduli and divide $g$ by the factors
$$
 B_\alpha(t)=\frac{\rho_0(t-\alpha)}{\rho_0^2-\overline\alpha\,t},
 \qquad |\alpha|<\rho_0 ,
$$
repeated according to multiplicity. They have modulus one on the circle and at most one at zero. The quotient $G$ extends without zeros on the closed disk, with $|G|\le M_f$ by the maximum principle and $|G(0)|\ge R^{-A_0}$. Harnack's inequality for $\log(2M_f/|G|)$ gives, on $|t|\le3$,
$$
 \log(2M_f/|G(t)|)\le
 \frac{\rho_0+3}{\rho_0-3}\log(2M_f/|G(0)|)
 \le3\log(2M_f R^{A_0}).
$$
There $|B_\alpha(t)|\ge |t-\alpha|/11$. Thus the lower bound holds with, for example, $B_0=3A_0+p m_0+1$ for sufficiently large $R$. $\square$

### Lemma 3.6. Separated base points and paths

Set $r=R^{-1/40}$. Use any family of at most $C_f R^{2d}$ resultants of Lemma 3.4 in a chart, with $C_f$ fixed. Call $v$ separated at exponent $A_1$ for that family if every modulus there is at least $R^{-A_1}$. An empty family imposes no conditions.

1. For each fixed $b_0>1$ there exists $C_0>0$ such that every open ball of radius $R^{-b_0}$ contained in $|v|<r$ contains a point separated at exponent $C_0$.
2. For each fixed $A_1>0$ there exists $C_1\ge A_1$ such that **any** two points in $|v|<r$ separated at exponent $A_1$ can be joined in $|v|\le6r$ by a path separated at exponent $C_1$.

The thresholds and exponents may depend on the indicated fixed parameters, never on the selected points or the family.

**Proof of 1.** Let $v_*$ be the center, $h_0=R^{-b_0}$ the radius and $k=d-1$ the complex base dimension. First fix just one $f$. On a polydisk of fixed polyradius $a/(4\sqrt{k})$ about $v_*$ its Taylor coefficients $c_\mu$ satisfy $|c_\mu|\le M_f(4\sqrt{k}/a)^{|\mu|}$ by Cauchy's inequalities for large $R$. For $|\nu|\le J$ the coefficient at zero is
$$
 [v^\nu]f=\sum_{\mu\ge\nu,\ |\mu|\le J'}
 \binom{\mu}{\nu}c_\mu(-v_*)^{\mu-\nu}
 +O_{J'}(r^{J'+1-J}) .
$$
Here the multi-index comparison is coordinatewise. Indeed at degree $l$ the number of terms and the binomial multiplier are bounded by a polynomial in $l$ for fixed $k,J$, while $|v_*|\le r$. Summing the geometric tail with this polynomial weight gives the error uniformly for fixed $J'\ge J$. Choose a fixed integer $J'$ with $(J'+1-J)/40>J$. Lemma 3.4 and the bounded multipliers in the finite sum give $|c_\mu|\ge c'R^{-J}$ for some $|\mu|\le J'$. On the closed polydisk of polyradius $h_0/(2\sqrt{k})$ Cauchy's estimate now gives a point $v_f$ with
$$
 |v_f-v_*|\le h_0/2,\qquad |f(v_f)|\ge R^{-C_*},
 \qquad C_*=J+b_0J'+1
$$
for large $R$. This point may depend on $f$.

For each real unit direction $\xi$ in the underlying $\mathbb R^{2k}$, viewed as a complex vector, apply Lemma 3.5 to $g(t)=f(v_f+h_0t\xi)$ with $\sigma=1/2$ and $A_0=C_*$. The domain is available since $r+h_0R^{1/2}<a$. Take $p=3d+2$ and $C_0=B_0$ from that lemma. The part of the ray inside the ball has scaled parameter $0\le t\le2$. Where $|f|<R^{-C_0}$ it lies in at most $m_0$ disks of radius $R^{-p}$, hence has scaled length at most $2m_0R^{-p}$. Integrating in polar coordinates centered at $v_f$ with density $h_0^{2k}t^{2k-1}$ bounds the bad volume by $C h_0^{2k}R^{-p}$. This is a uniform fraction $O(R^{-p})$ of the ball even though the polar center varies with $f$. The sum of these fractions is $O(R^{2d-p})<1$. The complement gives the simultaneous point.

**Proof of 2.** For equal endpoints use a constant path. Otherwise set $v(t)=v_0+t(v_1-v_0)$, $t\in\mathbb C$. For each $f$ the function $g(t)=f(v(t))$ satisfies Lemma 3.5 with $\sigma=1/80$, $A_0=A_1$, since $r+2rR^{1/80}<a$ for large $R$. Also $|g'|\le C$ on $|t|\le9$ by Cauchy's estimate, with $C\ge1$ uniform. Each zero $\alpha$ in $|t|\le8$ therefore has distance at least $C^{-1}R^{-A_1}$ from **both** $0$ and $1$, by integration along the segment to that endpoint.

Around all such zeros of all functions put closed disks of radius $R^{-p}$ with $p>A_1+2d+2$. The sum $S$ of their radii is $O(R^{2d-p})$, so $2S<C^{-1}R^{-A_1}$ and $2S<1$ for large $R$. Whenever two closed disks of centers $a',b'$ and radii $u,v'$ intersect, replace them by the disk of radius $u+v'$ centered at $(ua'+v'b')/(u+v')$. The new center is within $v'$ of $a'$ and $u$ of $b'$ by $|a'-b'|\le u+v'$, so the new disk contains both old disks. The procedure terminates with disjoint closed disks, preserving the sum of radii. Each contains an original zero and has diameter at most $2S$, so neither endpoint is covered.

Follow $[0,1]$ in order, replacing each portion inside a final disk by an arc of its circumference between entry and exit, ignoring tangencies. Each arc stays within $2S$ of the segment and meets no other final disk. This path avoids the interiors of all original disks and lies in $|t|\le2$. Lemma 3.5 applies along it with the chosen $p$ and gives $C_1=\max(A_1,B_0)$. Its image has $|v(t)|\le5r$, as required. $\square$

### Lemma 3.7. Continuation of an entire group of roots

Write $\mathcal F_P$ for the family $\operatorname{Res}_s(p_P,q_Q)$ over $Q\ne P$, and $\mathcal F$ for the union over $P$. These satisfy the size hypothesis of Lemma 3.6 by Lemma 3.1. We call the zeros of $\det M$ exact roots. For each $|v|\le6r$ there are at most $O(R^d)$ exact roots in $|s|\le3$, counted with multiplicity. For any fixed $T>0$, each lies within $R^{-T}$ of some outer packet root for sufficiently large $R$.

Suppose the base moves continuously along a path in $|v|\le6r$ separated at a fixed exponent $A_2>0$ for $\mathcal F_P$, with $p_P$ nonconstant. Fix $T>A_2+2$ and put $\tau=R^{-T}$. For any component $C$ of $F$, the presence of a point of $C$ in
$$
 \left\{\left[z+(v+s b)/R\right]:
       \operatorname{dist}(s,Z_P(v))<\tau\right\},
 \qquad Z_P(v)=\{\text{roots of }p_P(\cdot,v)\},
$$
is constant along the path. If $\deg p_P=1$, the enclosure contains exactly one exact root, simple, and its component is constant along the path.

**Proof.** For $|v|\le6r<a$ and $|s|\le4$, whenever every packet's outer roots have distance at least $\eta$ from $s$, (2) bounds the direct sum inverse by $C\eta^{-J_0}$, independent of the number of packets. With $\eta$ any fixed constant times $R^{-T}$, (1) with $N>TJ_0+1$ gives invertibility by a Neumann series, also along the straight matrix homotopy from the direct sum to $M$. This proves the distance assertion. If the core is empty there are no exact roots in the chart.

For the count, fix such a $v$. At most $J_0|\mathcal C|$ outer roots occur by Lemma 3.3. Intervals of radius $R^{-d-2}$ about their moduli have total length $O(R^{-2})$. Choose a radius in $(3,4)$ outside those intervals. On that circle the homotopy just described is invertible with $T=d+2$. By the argument principle the exact count inside is the count for the direct sum, at most $J_0|\mathcal C|$, since the circle is inside every outer circle.

At each path point every difference of a root of $p_P$ and a root of $q_Q$, $Q\ne P$, has modulus at least $10^{-J_0^2}R^{-A_2}$ by the product bound on the other factors. The remaining roots of $q_P$ are separated from $Z_P(v)$ by the inner circle gap of Lemma 3.3. Thus throughout
$$
 \tau/2\le\operatorname{dist}(s,Z_P(v))\le2\tau
$$
we have $|s|<3$ and every outer root is at distance at least $\tau/2$ for large $R$. The homotopy is invertible in this entire region.

Fix a path parameter and freeze the union of open disks of radius $\tau$ about its inner roots. The root sets vary continuously in Hausdorff distance, by Rouché on small disjoint circles around the distinct roots and constancy of degree. For nearby parameters the change is less than $\tau/4$. On the frozen boundary the new distance is between $3\tau/4$ and $5\tau/4$, and every point of the symmetric difference between frozen and moving unions has distance in this same range from the new set. Consequently there are no exact roots there. Lemma 1.1 applied locally to the frozen domain, with disk variable $s$ and the given component, proves local constancy and hence constancy on the path. This argument allows collisions inside the union. For degree one the direct sum determinant has exactly one zero counted with multiplicity in the disk. The boundary homotopy preserves its winding number, giving exactly one simple exact zero. Its nonzero normal derivative makes it a simple hypersurface point, so it belongs to a unique component. $\square$

### Lemma 3.8. Starting at an arbitrary component and moving transversely

Suppose $[z]\in C$ for a component $C$ of $F$. For every real unit $w\perp b$, $C$ contains a point
$$
 [z+(v+s b)/R],\qquad |v-i r w/2|<r/20,\qquad |s|<3.          \tag{3}
$$
In addition, there is a point of $C$ with $|v|<R^{-b_0}$, separated for $\mathcal F$ at exponent $C_0$, and $|s|<2R^{-1}$, for fixed $b_0,C_0$ as chosen below.

**Proof.** Use one small initial circle for both conclusions. At $v=0$ there are $O(R^d)$ outer roots over all packets, counting multiplicities. Remove from $[R^{-1},2R^{-1}]$ the intervals of radius $\eta=R^{-d-3}$ about their moduli. Total deleted length is $O(R^{-3})$, so choose a remaining radius $\rho_1$ at distance at least $\eta$ from all moduli. On $|s|=\rho_1$ the direct sum inverse at zero has norm at most $C R^{(d+3)J_0}$. Fix
$$
 b_0>(d+3)J_0+2 .
$$
For $|v|\le2R^{-b_0}$ the change of the direct sum is $O(R^{-b_0})$ in operator norm by the uniform derivative bound. Adding the error in (1) with $N>b_0$ preserves invertibility on this circle. Since $C$ meets its interior at $v=0$, Lemma 1.1 applied along radial base segments gives an intersection inside for every such $v$.

Apply Lemma 3.6 with this $b_0$ and $\mathcal F$ to the balls of radius $R^{-b_0}$ centered at $0$ and $irw/2$, both contained in $|v|<r$. Take the two separated points $v_0,v_1$ at exponent $C_0$, and join them by its path at exponent $C_1$ for $A_1=C_0$. At $v_0$ choose the intersection just obtained, with normal coordinate $s_0$. This proves the additional assertion. Fix $T>C_1+3$. By Lemma 3.7 some outer root is within $R^{-T}$ of $s_0$, hence has modulus less than one and is an inner root of its packet $P$. The same lemma transports the presence of $C$ in the enclosure of $Z_P$ all the way to $v_1$, since the path is separated for $\mathcal F_P$. There $|s|<2+R^{-T}<3$ and $R^{-b_0}<r/20$. This proves (3) with thresholds independent of $w$. $\square$

### Lemma 3.9. The label of an isolated singleton

Fix $C_s,c_s>0$. Suppose $P=\{n\}$ is a singleton packet with
$$
 |D_n(z)|\le C_s R^{-1/10},\qquad
 |D_{n+h}(z)|\ge c_s R^{1/10}\quad (0<|h|\le H/4).             \tag{4}
$$
Then $p_P=q_P$ has degree one for $|v|\le6r$, with root $\alpha(v)=O(r)$ there. At a base $|v|<r$ separated for $\mathcal F_P$ at any fixed positive exponent, the exact root selected by Lemma 3.7 near $\alpha(v)$ belongs to a component independent of the base. We call this component the label of $(z,n)$ at scale $R$.

Here and in the overlap assertion the threshold for $R$ may depend on $C_s,c_s$. The label is defined using the fixed exponent $C_0$ of Lemma 3.8. Comparisons at any further fixed exponent are valid for all sufficiently large $R$ depending also on that exponent.

**Proof.** For any core singleton satisfying just the neighbor inequality of (4), the eliminated diagonals in $I_P$ change by at most $200$ on the chart, as in Lemma 3.1. Their inverse norm after adding the compressed convolution is $O_{c_s}(R^{-1/10})$ by the Neumann series. Since $U_0=0$,
$$
 M_P(s,v)=D_n(z)+2 p_n\cdot v/R+
        2(p_n\cdot b+i|y|)s/R+(v^2+s^2)/R^2+O_{c_s}(R^{-1/10}).
$$
The error has the same derivative bound in $s$ on $|s|\le6,\ |v|\le1/2$ by Cauchy's estimate. With both inequalities of (4) and $|v|\le6r$, the difference from $2i|y|s/R$ is $O(r)$ on $|s|\le5$. The comparison function has slope of modulus $2|y|/R\ge1$, and $\partial_s M_P=2i|y|/R+O(R^{-1/10})$ there. Rouché on both chosen circles gives one simple root, the same for both, and substitution gives $|\alpha(v)|=O(r)$.

Choose a reference base in $|v|<R^{-b_0}<r/4$ separated for $\mathcal F$ at exponent $C_0$ by Lemma 3.6. Lemma 3.7 on a constant path gives the unique simple exact root within $R^{-T}$ for any fixed $T>C_0+2$. For two such fixed choices the smaller disk lies in the larger and both counts are one, so the selected root agrees for sufficiently large $R$. Fix one choice to define the label. For a second base separated for $\mathcal F_P$ at exponent $A_1>0$, use Lemma 3.6 with that family and endpoint exponent $\max(C_0,A_1)$. Increase $T$ to exceed the resulting path exponent by more than two. The same nesting argument at the endpoints and Lemma 3.7 along the path give identical components. In particular the selected exact root differs from $\alpha(v)$ by less than $R^{-T}$ for any prescribed fixed large $T$, with the threshold allowed to depend on $T$. $\square$

### Lemma 3.10. Compatibility of labels on overlaps

Let two admissible centers $z_1,z_2$ at the same $R$ satisfy
$|z_1-z_2|\le R^{-1-1/16}$. Suppose $n$ is a singleton satisfying (4) in both, with the same fixed bounds. Their labels agree. Translating a center by $h\in\mathbb Z^d$ and replacing $n$ by $n-h$ also preserves the label.

**Proof.** We compare at one **exact** simple point. In chart one take the reference base $v_1$ of Lemma 3.9 and its selected exact root $s_1$. Write the physical lift of this point as
$$
 z^\#=z_1+(v_1+s_1b_1)/R=z_2+(v_2+s_2b_2)/R .
$$
We have $|v_1|<r/4$, $|s_1|=O(r)$ and
$|b_1-b_2|\le 4|z_1-z_2|/R$ by normalization. Project
$R(z^\#-z_2)=v_1+s_1 b_1+R(z_1-z_2)$ onto $b_2^\perp$ and $b_2$. This gives
$$
 |v_2|\le |v_1|+|s_1|\,|b_1-b_2|+R^{-1/16}<r,
 \qquad |s_2|=O(r),
$$
since $R^{-1/16}=o(r)$. Thus both descriptions are well inside the charts.

**Invertibility after deletion.** In chart one every other packet's outer roots are at least $10^{-J_0^2}R^{-C_0}$ from the singleton root $\alpha_1(v_1)$ by separation. Their distance from $s_1$ is at least half as much for large $R$ by Lemma 3.9. By (2) the direct sum over the other packets has inverse bounded by $C R^{C_0J_0}$. Let $\mathcal A$ be the original operator at $z^\#$ compressed to all indices except $n$, with the corresponding diagonal domain. Eliminate the first chart's noncore in $\mathcal A$. Its Schur matrix $S_1$ is the principal submatrix of $M$ with row and column $n$ deleted, because eliminating the noncore uses no retained index as an intermediate site. By (1) and a Neumann series, $\|S_1^{-1}\|\le C R^{C_0J_0}$. For an eliminated block $E_1$ and off-diagonal blocks $U_{12},U_{21}$ the full inverse on the deleted space is
$$
 \mathcal A^{-1}=
 \begin{pmatrix} I&0\\-E_1^{-1}U_{21}&I\end{pmatrix}
 \begin{pmatrix} S_1^{-1}&0\\0&E_1^{-1}\end{pmatrix}
 \begin{pmatrix} I&-U_{12}E_1^{-1}\\0&I\end{pmatrix}.
$$
The couplings have norm at most $B$ and the eliminated inverse is bounded by Lemma 3.1. Thus $\|\mathcal A^{-1}\|\le R^L$ for fixed $L=C_0J_0+1$ and large $R$. With no remaining core one just uses the eliminated inverse.

**Transfer to chart two.** The deleted operator is the same physical operator regardless of the two core choices. Eliminating the second noncore gives an invertible Schur matrix $S_2$ with inverse the compression of $\mathcal A^{-1}$, by the same factorization. In particular $\|S_2^{-1}\|\le R^L$. By (1) with $N>L+1$, the second direct sum over packets other than $\{n\}$ is invertible with inverse norm at most $2R^L$. In particular, for each such $Q$ and each outer root $\beta$ at $v_2$, take a unit null vector of $M_Q(\beta,v_2)$. Applying $M_Q(s_2,v_2)$ to it and using the derivative bound along the segment in $|s|\le5$ gives
$$
 (2R^L)^{-1}\le\|M_Q(s_2,v_2)-M_Q(\beta,v_2)\|
             \le C|s_2-\beta| .
$$
All assertions about other packets are vacuous if there are none.

Since $s_2$ is an exact root, Lemma 3.7 with any fixed $T>L+2$ locates an outer root within $R^{-T}$ of it. The only possibility is $\alpha_2(v_2)$. Thus every other outer root is at distance at least $cR^{-L}$ from $\alpha_2(v_2)$ for a uniform $c>0$. Multiplication of at most $J_0$ differences per packet gives separation for $\mathcal F_{\{n\}}$ in chart two at exponent $C_2=LJ_0+1$. Now also take $T>C_2+2$. The unique simple exact root in the second enclosure is $s_2$ itself, so Lemma 3.9 gives the second label at the very point defining the first. A simple point has only one component. Finally a lattice translation with the stated index change permutes the Fourier sites, preserves all differences and projects to the same point of $\mathcal X$. The freedom in the choices of circles causes no ambiguity, since the comparison just proved also applies at identical centers. $\square$

**More general isolation rates.** The label and overlap conclusions of Lemmas 3.9–3.10 also hold for singleton families with $|D_n(z)|\le\delta_R$ and neighboring moduli in (4) at least $m_R$, where $\delta_R\to0$ and $m_R$ tends to infinity. Indeed the eliminated inverse then has norm at most $(m_R-200-B)^{-1}$ once the denominator is positive. In the scalar expansion the error is $O(1/m_R)$, so Rouché gives the same single root with $|\alpha(v)|=O(r+\delta_R+1/m_R)=o(1)$. The separation arguments of Lemma 3.9 are unchanged. In Lemma 3.10 one now has $|s_1|=o(1)$, still giving $|s_1|\,|b_1-b_2|=o(r)$, $|v_2|<r$ and $|s_2|=o(1)$. The rest of the proof only needs $|s_1|,|s_2|\le3$. Thresholds in this version depend on the two rates. We use the explicit bounds (4) below.

### Lemma 3.11. Identification at a good torus

If $y$ is good, every component through $[z]$ is the label of a free center $X+iy$ with index zero, where
$$
 X\in\mathbb R^d,\qquad X\perp y,\qquad |X|^2=|y|^2+\lambda .
$$

**Proof.** Every packet is a singleton. For each core $n$ and $0<|h|\le10H$,
$$
 |D_{n+h}(z)|\ge |2y\cdot h|-|\operatorname{Im}D_n(z)|
                >2R^{1/10}-A\ge R^{1/10}
$$
for large $R$. For the given component use the additional conclusion of Lemma 3.8. At its separated point $v_0,s_0$, some singleton has a localized root within $R^{-T}$ of $s_0$ by Lemma 3.7, with $T>C_0+3$ fixed. This root has modulus at most $3/R$. The expansion in Lemma 3.9 using only the neighbor bound gives
$$
 |D_n(z)|\le C(R^{-b_0}+R^{-1}+R^{-1/10})\le C_sR^{-1/10}
$$
with a fixed $C_s$ independent of the component. Fix this $C_s$ or any larger value and $c_s=1$ in (4). Lemma 3.9 identifies the localized root as the unique inner root, and $s_0$ as the selected simple exact root. Thus the component has the label of $(z,n)$.

Translate by $n$. Set $p=x+n$, $p^\perp=p-(p\cdot b)b$ and $q=(|y|^2+\lambda)^{1/2}$. Here $q$ is positive and comparable to $R$. By (4),
$$
 |p\cdot b|\le C R^{-1-1/10},\qquad
 \big||p^\perp|^2-q^2\big|\le C R^{-1/10}.
$$
In particular $p^\perp\ne0$ and $X=q p^\perp/|p^\perp|$ satisfies
$|X-p|\le C R^{-1-1/10}$, by dividing the difference of squares by $|p^\perp|+q$. At $X+iy$ the zero mode has diagonal zero and the same neighbor bound by goodness. The distance is at most $R^{-1-1/16}$ for sufficiently large $R$. Lemma 3.10 proves the claimed identification. $\square$

## 4. From local continuation to global irreducibility

Keep $R$ fixed and sufficiently large. We use the uniform constants from §3. In particular the same threshold must work along whole circles, even if their number of crossings grows with $R$.

### Lemma 4.1. One label along a good path

At any good $y$ in the annulus, all free centers $X+iy$ of Lemma 3.11 have the same label for index zero. Denote it by $\mathcal L(y)$. Every component meeting $T_y$ equals $\mathcal L(y)$, and $\mathcal L$ is constant along every good path in the annulus.

**Proof.** At each such center $D_0=0$. Goodness bounds every other diagonal with $0<|h|\le10H$ below in modulus by $2R^{1/10}$, by imaginary parts. Thus zero is a singleton with (4). In the real space $y^\perp$ of dimension $d-1\ge2$, the free vectors form a connected sphere of positive radius. Lemma 3.10 gives local constancy on that sphere, proving equality of labels. The assertion about components follows from Lemma 3.11. Locally along a path one can project a free vector at one point onto the moving perpendicular space and rescale it to the free length. The projection remains nonzero by continuity. Lemma 3.10 gives local constancy along the path, hence constancy. The label is defined by a nearby simple point even if the torus itself has no intersection. $\square$

### Lemma 4.2. Choice of a connected family of circles

There are real vectors $a_1,\ldots,a_d$ in fixed small balls about the coordinate vectors such that, for all tested vectors $h,l\in\mathbb Z^d$ of length in $(0,10H]$,
$$
 \begin{aligned}
 |a_1\cdot h|&>R^{-1/10},\\
 |(a_1\cdot h)(a_i\cdot l)-(a_1\cdot l)(a_i\cdot h)|&>R^{-1/4}
 \end{aligned}
$$
where the second inequality is required for $2\le i\le d$ and independent $h,l$.
Let $\mathcal N_R$ be the union of the circles $|y|=R$ in the planes spanned by $a_1,a_i$, $2\le i\le d$. It is path connected, its common axis points $\pm R a_1/|a_1|$ are good, and its convex hull contains the ball $|y|\le c_d R$ for a fixed $c_d>0$.

**Proof.** Choose the ball radii small enough depending only on $d$ that the lengths are between $1/2$ and $2$, and the matrix $A_*$ of the normalized columns has $\|A_*^{-1}\|\le2$ for every choice, by continuity at the identity. Choose independently with normalized volume in each ball. For a fixed nonzero vector $u$, the probability of $|a_i\cdot u|\le q$ is at most $C_d q/|u|$ by slicing perpendicular to $u$. This gives $O_d(R^{-1/10})$ for failure of the first inequality per $h$.

For independent $h,l$ let $\Pi$ be projection onto their plane. By two-dimensional slicing the probability that $|\Pi a_1|<R^{-1/10}$ is $O_d(R^{-1/5})$. On the complement,
$$
 |(a_1\cdot h)l-(a_1\cdot l)h|
 =|\Pi a_1|\sqrt{|h|^2|l|^2-(h\cdot l)^2}\ge R^{-1/10}.
$$
The identity follows in an orthonormal basis of the plane, and the squared area is a positive integer. Conditional on such an $a_1$, slicing in $a_i$ bounds the second failure probability by $O_d(R^{-1/4+1/10})=O_d(R^{-3/20})$. There are $O_d(H^{2d})=O_d(R^{2/1000})$ tests in all, so the total failure probability tends to zero.

All circles share the two stated points, where $|y\cdot h|>R^{9/10}/2$ for every tested $h$. The union contains both signs of each normalized column times $R$. For $|y|\le R/(2\sqrt d)$, the coefficients $A_*^{-1}y/R$ have sum of absolute values at most $\sqrt d\,\|A_*^{-1}\||y|/R\le1$. Thus $y$ belongs to the convex hull of these signed points, since zero also does. $\square$

### Lemma 4.3. Geometry of a crossing

At any point of $\mathcal N_R$ there cannot be two independent tested vectors $h,l$ with $|y\cdot h|,|y\cdot l|\le R^{1/2}$. For each primitive integer $j$ of length at most $10H$, taking one sign per direction, put $e=j/|j|$. On each circle the condition
$$
 |y\cdot e|\le2R^{1/10}
$$
defines two closed arcs, called crossings. They have length $O_d(HR^{1/5})$, each with endpoints at opposite signs of $2R^{1/10}$. Crossings for distinct directions are disjoint. On a crossing all nonparallel tested vectors satisfy $|y\cdot h|>R^{1/2}$. All points on the network are admissible. Points outside the crossings and the endpoints of each crossing are good.

**Proof.** In a circle plane take the orthonormal basis $y/R,\xi$. The determinant in Lemma 4.2 is the determinant of the coordinates of $a_1,a_i$ in this basis times
$$
 (y\cdot h/R)(\xi\cdot l)-(y\cdot l/R)(\xi\cdot h).
$$
The first factor is bounded by $4$. Under the two smallness conditions the full modulus is at most $80H R^{-1/2}<R^{-1/4}$ for large $R$, a contradiction.

The projection of $e$ onto the circle plane has length $\gamma\ge |a_1\cdot j|/(|a_1||j|)>R^{-1/10}/(20H)$. In a suitable angular coordinate $y\cdot e=R\gamma\sin\theta$. Since $2R^{1/10}/(R\gamma)\le40H R^{-4/5}=o(1)$, there are exactly two arcs. Each has length $2R\arcsin(2R^{1/10}/(R\gamma))=O_d(H R^{1/5})$. At a crossing
$|y\cdot j|\le20H R^{1/10}<R^{1/2}$, which excludes every other small independent vector and proves disjointness. The axis points are outside all crossings by the stronger bound in Lemma 4.2. A tested vector parallel to $e$ has length at least one, so at an endpoint its dot product has modulus at least $2R^{1/10}$. Off all crossings apply the same reasoning to the primitive direction of every tested vector. This proves the remaining claims. $\square$

### Lemma 4.4. Passage of the label across a crossing

The endpoints of each crossing have the same label. Consequently there is a single component $C_R$ equal to $\mathcal L(y)$ at every good $y$ on $\mathcal N_R$.

**Proof.** Along a crossing put $b=y/R$ and use
$$
 X(y)=\sqrt{R^2+\lambda}\,
       \frac{e-(e\cdot b)b}{|e-(e\cdot b)b|}.
$$
This is continuous and $X\cdot e=\sqrt{R^2+\lambda}\sqrt{1-(e\cdot b)^2}\ge R/3$ for large $R$, since $|e\cdot b|\le2R^{-9/10}$. At $X+iy$ the free diagonal is zero. For parallel tested $h$,
$$
 \big|2X\cdot h+|h|^2\big|\ge |h|(2R/3-|h|)\ge R/2
$$
for large $R$. For nonparallel tested $h$ the imaginary part of $D_h$ has modulus $>2R^{1/2}$ by Lemma 4.3. Thus index zero is a singleton satisfying (4) throughout. By admissibility and Lemma 3.10 its label is locally constant along the entire closed arc, and agrees with $\mathcal L$ wherever the arc is good. On each complementary arc use Lemma 4.1 including its good endpoints. There are finitely many arcs at each $R$, and all the circles share good axis points, giving the common component. $\square$

### Lemma 4.5. Empty end regions for a second component

Fix a crossing with direction $e$ and a point $y_*$ of it. Write $u_*=y_*-(y_*\cdot e)e$. In the closed cylinder
$$
 \mathcal B=\{y=u+t e:\ u\perp e,\ |u-u_*|\le R^{3/10},\quad
                         |t|\le3R^{1/10}\}
$$
all points are admissible and lie in the annulus. Every component $C'\ne C_R$ misses the tori over the two closed regions in $\mathcal B$ where $|t|\ge 2R^{1/10}$.

**Proof.** Throughout the cylinder $|y-y_*|\le R^{3/10}+5R^{1/10}=o(R)$, which gives the annulus condition. For any nonparallel tested $h$,
$$
 |y\cdot h|\ge |y_*\cdot h|-10H(R^{3/10}+5R^{1/10})
             >R^{1/2}/2
$$
for large $R$, since $\epsilon+3/10<1/2$. This proves admissibility. In either end region parallel tested vectors have dot product of modulus $|t||h|\ge2R^{1/10}$, so the region is good. By Lemma 4.3 both arc endpoints lie in the cylinder, since their perpendicular displacement from $u_*$ is at most the arc length $O_d(H R^{1/5})=o(R^{3/10})$. One endpoint lies in each region. Each region is convex, so every point of it is joined by a good straight segment to its endpoint. Lemmas 4.1 and 4.4 identify its label with $C_R$ and exclude $C'$. $\square$

### Lemma 4.6. Exclusion by penalized height

No component other than $C_R$ meets a torus over a crossing.

**Proof.** Suppose $C'\ne C_R$ meets $T_{y_*}$ and form $\mathcal B$ as in Lemma 4.5. The portion of $C'$ with imaginary part in $\mathcal B$ is nonempty and compact because $C'$ is closed and the real factor is a torus. Maximize on it
$$
 \Phi(u,t)=t-R^{-2/5}|u-u_*|^2 .
$$
At the initial point $\Phi\ge-2R^{1/10}$. At a maximizer, represented by $z=x+iy$ with $y=u+t e$, the bound $t\le3R^{1/10}$ therefore gives
$$
 |u-u_*|\le\sqrt5\,R^{1/4}<3R^{1/4}.
$$
Also $|t|<2R^{1/10}$ by Lemma 4.5. In particular a displacement of norm at most $4/R$ stays in the cylinder, since
$3R^{1/4}+4/R<R^{3/10}$ and $2R^{1/10}+4/R<3R^{1/10}$ for large $R$. This leaves room at the ends even though the displacement need not follow a real path on $C'$.

Set $b=y/|y|$, so $|e\cdot b|\le6R^{-9/10}$. Let
$w=(e-(e\cdot b)b)/\sqrt{1-(e\cdot b)^2}$. Apply Lemma 3.8 at this admissible center to the component $C'$ itself. The imaginary displacement to its new point is
$$
 \Delta y=(\operatorname{Im}v+(\operatorname{Im}s)b)/R,\qquad
 |\operatorname{Im}v-rw/2|<r/20,\quad |s|<3 .
$$
In particular $|\Delta y|\le(11r/20+3)/R<4/R$. With $\Delta t=e\cdot\Delta y$ and $\Delta u=\Delta y-\Delta t\, e$ we have $|\Delta u|\le4/R$ and
$$
 R\Delta t\ge (r/2)\sqrt{1-(e\cdot b)^2}-r/20-3|e\cdot b|
             \ge r/3
$$
for all sufficiently large $R$, since $R^{-9/10}=o(r)$. The increase of the quadratic penalty is at most
$$
 \begin{aligned}
 R^{-2/5}(2|u-u_*|\,|\Delta u|+|\Delta u|^2)
 &\le R^{-2/5}\left(6R^{1/4}\frac4R+\frac{16}{R^2}\right)\\
 &=O(R^{-1-3/20})=o(r/R).
 \end{aligned}
$$
Thus the new point of $C'$ still lies over $\mathcal B$ and has strictly greater $\Phi$, a contradiction. $\square$

### Conclusion of the theorem

The component $C_R$ exists by the simple exact roots of Lemma 3.9 at good free centers. By Lemmas 4.1, 4.4 and 4.6, every other component misses all tori over $\mathcal N_R$. This network is path connected. Lemmas 1.2 and 4.2 imply that each such component misses every torus with $|y|\le c_d R$. Given any two components, take one point on each and then choose one sufficiently large $R$ so that the imaginary parts of both points belong to that ball. Both components must equal $C_R$. This proves nonemptiness and irreducibility for every real energy in dimensions $d\ge3$, completing the proof. $\square$
