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
* `reference` is `fixes` without the fixes for 006 and 016, which make the
  geometric predicates robust and scale-free and so change meshes. It is the
  build that IntegratedNestedLaplaceApproximation.jl's reference outputs come
  from (its `INLACompat` numerics follow it): that package keeps fmesher's
  in-circle tolerance for its default meshes, with exact predicates as an
  option. It is rebuilt from `fixes` whenever `fixes` changes.

  016 also holds a fix that does not touch the predicates: a big triangle
  whose refinement point cannot be inserted is erased from the queue of
  skinny triangles (empty at that point) instead of the queue of big ones,
  so it is retried for ever. `reference` leaves that out too. On its own
  (tested on `reference`, not pushed) it changes none of those 53 meshes,
  but it does not make small coordinates work: with fmesher's in-circle
  tolerance the triangulation is never made Delaunay, so on the points of
  report 016 on a 1e-4 scale the refinement, instead of repeating one
  triangle, adds vertices without end (stopping only at `max.n`, with edges
  still 7 times `max.edge`; 107 vertices with all of 016). A hang that holds
  its memory becomes one that grows it, so `reference` keeps the hang, which
  IntegratedNestedLaplaceApproximation.jl reports as an error suggesting
  exact predicates.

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
| `fix/009-lattice-duplicated-axis-values` | `fm_lattice_2d()`, `fm_lattice_Nd()`: duplicated axis values give an inconsistent lattice |
| `fix/010-lattice-nd-array-input-transposed` | `fm_lattice_Nd()`: grid-matrix (array) input gives a transposed lattice |
| `fix/011-lattice-bary-outside-and-na-points` | `fm_bary()`/`fm_basis()` on lattices: wrong rows for outside points, `NA` points dropped |
| `fix/012-sphere-barycentric-not-continuous` | sphere meshes: barycentric coordinates discontinuous across edges, not inverted by `fm_bary_loc()` |
| `fix/013-insertnode-checks-first-coordinate-thrice` | `MeshC::insertNode()` checks the first barycentric coordinate three times |
| `fix/014-quality-spec-after-cutoff-merge` | `quality.spec` limits land on the wrong vertices after `cutoff` merges |
| `fix/015-max-n-strict-outer-layer` | `fm_mesh_2d_inla()`: a single `max.n.strict` never limits the outer layer |
| `fix/016-small-coordinates-hang` | refinement never ends for coordinates on a 1e-4 scale (builds on `fix/006`) |
| `fix/017-one-ulp-segment-hang` | refinement never ends when a segment is too short to split |
| `fix/018-cdtinsertsegment-list-past-end` | `CDTInsertSegment()`'s chain walks step past the end of a `std::list` |
| `fix/019-nonconvex-hull-concave-zero` | `fm_nonconvex_hull(concave = 0)`: interior segments, `eps_rel` ignored |
| `fix/020-segm-split-boundary-flag` | `fm_segm_split()` turns boundary segments into interior ones |
| `fix/021-contour-helper-group-labels` | `fm_segm_contour_helper()`: closed contours get one group label too few |
| `fix/022-fm-crs-character-drops-datum` | `fm_crs("EPSG:27700")` loses the datum (about 100 m off) |
| `fix/023-fm-transform-different-radii-drops-datum` | `fm_transform()` drops the datum shift between ellipsoids of different size |
| `fix/024-fm-transform-sf-non-points` | `fm_transform()` of `sf` lines, polygons and multipoints ignores oblique and spherical CRSs |
| `fix/025-fm-evaluator-lattice-crs-units` | `fm_evaluator_lattice(crs = )` misses a planar mesh in another CRS |
| `fix/026-rcdt-numeric-boundary-sf-hull` | `fm_rcdt_2d_inla(boundary = <number>)` fails with "Not a matrix." |
| `fix/027-basis-1d-degree0-derivatives` | `fm_basis()`: degree-0 1-D derivatives wrong or failing near the ends of the mesh |
| `fix/028-raw-basis-bsplines-sphere-radius` | `fm_raw_basis(type = "b.spline")` wrong on a sphere of radius other than 1 |
| `fix/029-matern-precision-nu-zero` | `fm_matern_precision(alpha = 1)` on a 2-D mesh gives a dense NaN matrix |
| `fix/030-fem-aniso-gamma-squared` | `fm_fem(aniso = )` documents H = γI + vvᵀ but computes γ²I + vvᵀ (documentation fixed) |
| `fix/031-mesh-intersection-drops-crs` | `fm_mesh_intersection()` drops the mesh's CRS |
| `fix/032-cetsphere-cap-limit-radius` | on a sphere of radius R, the enclosure compares the points' cap with π/R instead of πR |
| `fix/033-bisect-offcentre-arc-length-angle` | off-centre segment splits on the sphere take the arc length for the angle |
| `fix/034-edge-intersection-unit-sphere` | crossings of arcs (`fm_split_lines()`, crossing segments) land on the unit sphere |
| `fix/035-sphere-steiner-point-duplicates` | on the sphere, refinement inserts copies of a vertex for ever |
| `fix/036-segm-mesh-grp-ignored` | `fm_segm(<fm_mesh_2d>, grp = )` ignores `grp` |
| `fix/037-sphere-line-weights-wgs84-km` | `fm_int()`: line weights with a CRS on a sphere mesh are km on the WGS 84 ellipsoid |
| `fix/038-cdt-split-segment-absolute-tolerance` | constraint insertion tests for vertices on a segment with an absolute tolerance: `fm_mesh_intersection()` never finishes for coordinates in the thousands or on a globe mesh |
| `fix/039-cyclic-bary-loc-wrap` | `fm_bary_loc()` on a cyclic 1-D mesh ends the interval that wraps round at the first knot instead of one period later |
| `fix/040-collect-points-in-no-space` | `fm_bary()` on an `fm_collect()` space fails for points in no space; `fm_basis()` gives other points' rows for `NA` or unknown indices |

Each commit message explains the bug, the fix and the tests. The commits on
`fixes` are the topic commits applied in order. On `fixes`, the tests of
001–003 share the new `tests/testthat/test-basis.R`, 039 and 040 add theirs to
`tests/testthat/test-barycentric.R`, and those of 009–038 are in new test files
of their own. `fix/016` holds one commit on top of `fix/006`:
its scale-invariant Delaunay test needs the robust predicates that 006
enables. The fixes in 012, 016 and 024 change results beyond the reported
cases: sphere projector matrices by O(h²) (012), triangulations where an
in-circle determinant was positive but below 1e-15 (016), and transformations
of `sf` lines and polygons with oblique or spherical CRSs (024).

How much 016 changes meshes, measured on the 53 meshes of the golden tests of
IntegratedNestedLaplaceApproximation.jl (`fm_mesh_2d_inla()`,
`fm_rcdt_2d_inla()` and `fmesher_rcdt()` cases: points, boundaries, holes,
interior lines, lattices, refinement options): with 006 alone, 3 meshes differ
from devel's; with 006 and 016, 28 do. Of these, 12 differ only in the order
of their vertices and triangles, 13 in less than 3% of their vertices (or only
in some triangles), and 3 with many co-circular points (two lattice meshes and
a mesh of a pentagonal domain) in a quarter to two thirds of their vertices.
