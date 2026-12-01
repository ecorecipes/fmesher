test_that("fm_basis(<degree-0 fm_mesh_1d>) derivatives near the ends", {
  ## Knots 1, 2, 4, 7: a point nearest to an interior knot j gets the central
  ## difference over its neighbours, a point nearest to an end knot a zero row.
  mesh <- fm_mesh_1d(c(1, 2, 4, 7), degree = 0)
  loc <- c(1.1, 2.9, 3.9, 6.9)
  expected <- matrix(0, length(loc), 4)
  expected[2, c(1, 3)] <- c(-1, 1) / 3
  expected[3, c(2, 4)] <- c(-1, 1) / 5
  dA <- as.matrix(fm_basis(mesh, loc, derivatives = TRUE)$dA)
  expect_equal(unname(dA), expected)
})
