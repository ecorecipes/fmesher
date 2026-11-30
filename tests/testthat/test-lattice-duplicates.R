test_that("lattices with duplicated axis values are rejected", {
  expect_error(fm_lattice_2d(c(0, 1, 1, 2), c(0, 1)), "duplicated")
  expect_error(fm_lattice_Nd(list(c(0, 1, 1), c(0, 1))), "duplicated")
  ## Distinct values (in any order) are still accepted
  expect_identical(fm_lattice_2d(c(2, 0, 1), c(0, 1))$dims, c(3L, 2L))
  expect_identical(as.integer(fm_lattice_Nd(list(c(0, 1, 2), c(0, 1)))$dims), c(3L, 2L))
})
