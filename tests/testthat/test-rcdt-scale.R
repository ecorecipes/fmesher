test_that("triangulations do not depend on the coordinates' scale", {
  pts <- matrix(c(0.12, 0.81, 0.94, 0.33, 0.48, 0.27, 0.66, 0.92,
                  0.05, 0.44, 0.71, 0.58, 0.29, 0.06, 0.88, 0.71), ncol = 2, byrow = TRUE)
  dt <- function(scale) {
    fmesher_rcdt(
      options = list(cutoff = 1e-12, delaunay = TRUE),
      loc = cbind(scale * pts, 0)
    )
  }
  expect_identical(dt(1e-4)$tv, dt(1)$tv)
  ## The refinement finishes at a scale of 1e-4 (max.n is only a guard).
  mesh <- fm_mesh_2d_inla(loc = 1e-4 * pts, max.edge = 0.15e-4, max.n = 1000)
  expect_lt(mesh$n, 200)
})
