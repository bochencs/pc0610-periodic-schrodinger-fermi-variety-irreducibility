# PC-610: Irreducibility of Continuum Periodic Schrödinger Fermi Varieties

Complete affirmative resolution of **PC-610** ([OpenRSI Physics Commons](https://openrsi.foundation/openrsi-physics/#commons/p/PC-000610), Kuchment Conjecture 5.35 / AIM Problem 095): for every smooth real $\mathbb{Z}^d$-periodic potential $V$ on $\mathbb{R}^d$ ($d \ge 2$), the complex fixed-energy Fermi variety $F_E / 2\pi\mathbb{Z}^d$ of $H(k) = (-i\nabla + k)^2 + V$ is irreducible as a complex analytic set:

- **In dimensions $d \ge 3$:** for **every** real energy $E \in \mathbb{R}$ (empty exceptional set);
- **In dimension $d = 2$:** for every real energy $E \notin \bar V + 4\pi\mathbb{Z}$, where $\bar V = \int_{[0,1]^2} V$ is the cell average (a discrete exceptional set; reducibility at each listed point is not asserted).

No genericity, separability, positivity, or real-analyticity hypothesis is imposed on $V$, and additional lattice periods are permitted.

## Proof Architecture (`PROOF.md`)

1. **Hypersurface and missed tori (§1, Lemmas 1.1–1.2).** For a fixed irreducible component, each connected component of the set of missed imaginary parts is convex. A contractible loop with a prescribed mean correction, simultaneous Fejér approximation and polynomial disks reduce this to persistence of intersection.
2. **The plane (§2).** Every component meets one of two asymptotic graphs. Stokes' theorem on the unit torus in the normalization $z=k/(2\pi)$ and the area calculation (`FermiVariety.area_difference`) give $(E-\bar V)/(4\pi)\in\mathbb Z$ if the graphs lie on distinct components.
3. **Local continuation in dimensions $d\ge3$ (§3).** Lemmas 3.1–3.3 give the packet approximation, compact resolvent of the limiting operators and uniform root counts. Lemmas 3.4–3.6 prove a Taylor coefficient bound for cross-resultants and construct separated base paths (`FermiVariety.cross_top` and `FermiVariety.separate` treat the affine limit). Lemmas 3.7–3.11 continue root groups through internal collisions and compare singleton labels at the same exact point in overlapping charts.
4. **Global irreducibility (§4).** Lemmas 4.1–4.4 transport a single label around a connected family of circles. Lemmas 4.5–4.6 exclude any second component on the crossings using good end regions and a penalized height (`FermiVariety.penalty_step` and `FermiVariety.exclude_wall`). Lemma 1.2 then extends the exclusion to arbitrarily large balls.

## Verification Artifacts

| File | Role |
|---|---|
| `PROOF.md` | Complete self-contained mathematical proof (§1–§4) |
| `PC0610.lean` | Lean 4.35.0 / Mathlib formalization of 4 main axiom-checked lemmas in `FermiVariety` (`cross_top`, `separate`, `exclude_wall`, `area_difference`, plus `cross_degree` and `penalty_step`); compiles with `-DwarningAsError=true` and only standard axioms (`propext`, `Classical.choice`, `Quot.sound`) |
| `verify_pc0610.py` | Self-contained offline Python script (standard library only) checking the planar area identity, affine cross-resultants with repeated roots via Sylvester determinants, Schur elimination, and rational scale comparisons |
| `check_lean.sh` | Reproducible Lean 4.35.0 verification entrypoint |
| `outputs/verification_output.txt` | Captured verification outputs from Lean 4.35.0 and `verify_pc0610.py` |
| `trace/session_trace.jsonl` | Redacted 391-event sanitized chronological UTC session trajectory |
| `AI_TRAJECTORY.md` | Overview of the AI-assisted derivation and independent verification workflow |
| `SHA256SUMS.txt` | Cryptographic checksums of all package files |

> **Formalization scope note:** Although `PC-610` carries `has_checker: true` in the index, `PC0610.lean` formalizes four core algebraic/geometric/cylinder-exclusion lemmas rather than a `Challenge.lean`/`Solution.lean` comparator against the full continuum Bloch–Floquet analytic-variety theorem. The complete spectral and several-complex-variables proof resides in `PROOF.md`.

## Offline Reproduction

```sh
sh check_lean.sh
python3 -I -B verify_pc0610.py
shasum -a 256 -c SHA256SUMS.txt
```

## License

Code is released under Apache-2.0 (`LICENSE`); mathematical text and data are made available under CC BY 4.0.
