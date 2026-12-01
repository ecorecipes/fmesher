test_that("fm_raw_basis(type = 'b.spline') on a sphere of radius other than 1", {
  ## The B-splines are functions of the direction: a mesh of the same
  ## directions on a sphere of radius 6371 has the same basis.
  mesh <- fm_rcdt_2d_inla(globe = 2)
  big <- mesh
  big$loc <- 6371 * mesh$loc
  B1 <- as.matrix(fm_raw_basis(mesh, type = "b.spline", n = 3, degree = 2))
  B2 <- as.matrix(fm_raw_basis(big, type = "b.spline", n = 3, degree = 2))
  expect_equal(B2, B1, tolerance = 1e-12)
})
