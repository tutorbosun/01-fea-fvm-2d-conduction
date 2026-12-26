# 01 — 2D Steady-State Heat Conduction (FVM vs. FEA Verification)

Steady-state 2D Laplace heat conduction on a unit square plate ($L = H = 1.0\text{ m}$, $t = 0.01\text{ m}$) with zero-reference isothermal left, right, and bottom walls ($273.15\text{ K}$) and a smooth sinusoidal top wall ($273.15 + 100\sin(\pi x)\text{ K}$) to avoid corner flux singularities.

## Analytical Benchmark

$$T_{\text{exact}}(x, y) = 273.15 + 100 \sin\!\left(\frac{\pi x}{L}\right) \frac{\sinh(\pi y / L)}{\sinh(\pi)}$$

At the plate center $(0.5, 0.5)\text{ m}$, $T_{\text{exact}} = 293.076841\text{ K}$.

## OpenFOAM 12 Grid Convergence (`laplacianFoam`)

| Mesh ($N_x \times N_y$) | Spacing $h$ [m] | $T(0.5, 0.5)$ [K] | $\|T_h - T_{\text{exact}}\|$ [K] |
| :---: | :---: | :---: | :---: |
| $20 \times 20$ | 0.0500 | 293.074148 | $2.692 \times 10^{-3}$ |
| $40 \times 40$ | 0.0250 | 293.076216 | $6.244 \times 10^{-4}$ |
| $80 \times 80$ | 0.0125 | 293.076687 | $1.534 \times 10^{-4}$ |

Observed order of accuracy across the three grids: **$p = 2.1344$** (second-order spatial discretization confirmed after eliminating initial pseudo-time transient residual by advancing to $\text{Fo} = 2.0$).

![Grid convergence plot](verification/grid_convergence.png)

## Cross-Solver Verification: OpenFOAM (FVM) vs. SimScale (FEA)

| Solver | Method | $T_{\text{center}}$ [K] | $\|T - T_{\text{exact}}\|$ [K] |
| :--- | :--- | :---: | :---: |
| Analytical Fourier series | Exact | 293.076841 | 0 |
| OpenFOAM 12 (`laplacianFoam`, $80 \times 80$) | FVM | 293.076687 | $1.534 \times 10^{-4}$ |
| SimScale Heat Transfer (Code_Aster) | FEA | 293.075 | $1.841 \times 10^{-3}$ |

![SimScale FEA temperature contour](simscale/contour_T.png)
