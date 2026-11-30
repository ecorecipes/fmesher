# ecorecipes/fmesher

This is a fork of [inlabru-org/fmesher](https://github.com/inlabru-org/fmesher)
that carries fixes for bugs found while writing an independent implementation
of R-INLA and inlabru (IntegratedNestedLaplaceApproximation.jl). The fixes are
meant for upstream. This fork is not a separate line of development.

## Branches

* `devel` mirrors upstream `devel`. Nothing is committed to it here.
* `fixes` is upstream `devel` at e943e57a with one commit per bug, plus this
  file. To install it, use `remotes::install_github("ecorecipes/fmesher@fixes")`.
  The package needs a C++17 compiler.
* `fix/NNN-slug` branches each hold one commit on top of upstream `devel`: the
  fix for one bug, with its tests. Each corresponds to one upstream report, and
  can become a pull request on its own.

| Topic branch | Bug |
|---|---|
| `fix/001-degree2-free-clamped-second-derivative` | `fm_basis()`: degree-2 free clamped `d2A` uses first derivatives |
| `fix/002-degree2-cyclic-first-derivative` | `fm_basis()`: degree-2 cyclic `dA` uses `d2` of the wrong knot |
| `fix/003-cyclic-basis-rows-with-na` | `fm_basis()`: cyclic degree-2 rows shifted with `NA` points |
| `fix/004-cyclic-fem-quadrature-range` | `fm_fem()`: cyclic degree-2 FEM misses the wrap interval |
| `fix/005-cyclic-direct-integration-wrap` | `fm_int()`: cyclic direct integration misses the wrap interval |
| `fix/006-predicates-exactinit-never-called` | `exactinit()` never called (most vexing parse), so the predicates are not robust |
| `fix/007-locator-misses-points-on-edges` | points on edges get zero projector rows |
| `fix/008-sphere-line-integration-half-arc` | `fm_int()`: line integration weights on the sphere halved |

Each commit message explains the bug, the fix and the tests. The commits on
`fixes` are the topic commits applied in order. On `fixes`, the tests of
001–003 share the new `tests/testthat/test-basis.R`.
