test_that("fm_matern_precision() needs nu = alpha - dim / 2 > 0", {
  mesh2 <- fm_rcdt_2d_inla(globe = 1)
  expect_error(fm_matern_precision(mesh2, alpha = 1, rho = 1, sigma = 1), "nu must be positive")
  Q <- fm_matern_precision(mesh2, alpha = 2, rho = 1, sigma = 1)
  expect_false(anyNA(Q@x))
  mesh1 <- fm_mesh_1d(seq(0, 1, length.out = 5))
  Q <- fm_matern_precision(mesh1, alpha = 1, rho = 1, sigma = 1)
  expect_false(anyNA(Q@x))
})
