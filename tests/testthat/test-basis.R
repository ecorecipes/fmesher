test_that("Degree 2 free clamped 1d basis derivatives", {
  mesh <- fm_mesh_1d(
    c(0, 0.5, 1.5, 2.5, 4),
    degree = 2,
    boundary = "free",
    free.clamped = TRUE
  )
  x <- c(0.13, 0.4, 1.7, 2.9, 3.65)
  basis <- fm_basis(mesh, x, derivatives = TRUE)

  A <- function(x) as.matrix(fm_basis(mesh, x))
  h <- 1e-5
  expect_equal(
    as.matrix(basis$dA),
    (A(x + h) - A(x - h)) / (2 * h),
    tolerance = 1e-6
  )
  expect_equal(
    as.matrix(basis$d2A),
    (A(x + h) - 2 * A(x) + A(x - h)) / h^2,
    tolerance = 1e-4
  )
})

test_that("Degree 2 cyclic 1d basis derivatives", {
  mesh <- fm_mesh_1d(
    c(0, 0.5, 1.5, 2.5),
    interval = c(0, 4),
    degree = 2,
    boundary = "cyclic"
  )
  x <- c(0.13, 0.4, 1.7, 2.9, 3.65)
  basis <- fm_basis(mesh, x, derivatives = TRUE)

  A <- function(x) as.matrix(fm_basis(mesh, x))
  h <- 1e-5
  expect_equal(
    as.matrix(basis$dA),
    (A(x + h) - A(x - h)) / (2 * h),
    tolerance = 1e-6
  )
  expect_equal(
    as.matrix(basis$d2A),
    (A(x + h) - 2 * A(x) + A(x - h)) / h^2,
    tolerance = 1e-4
  )
})
