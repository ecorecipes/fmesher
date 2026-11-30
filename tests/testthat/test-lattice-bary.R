test_that("lattice bases have empty rows for outside and NA points", {
  lat <- fm_lattice_2d(x = 1:3, y = 1:4)
  latN <- fm_lattice_Nd(list(1:3, 1:4))
  p <- rbind(c(1.5, 3.2), c(0, 0), c(3.5, 2.5), c(NA, 2), c(2.5, 1.5))
  inside <- c(TRUE, FALSE, FALSE, FALSE, TRUE)
  for (lattice in list(lat, latN)) {
    b <- fm_bary(lattice, p)
    expect_identical(nrow(b), nrow(p))
    expect_identical(is.na(b$index), !inside)
    A <- fm_basis(lattice, p)
    expect_identical(nrow(A), nrow(p))
    expect_equal(Matrix::rowSums(A), as.numeric(inside))
    ## (1.5, 3.2) is in the cell with nodes 7, 8, 10 and 11: u = 0.5, v = 0.2
    expect_equal(as.vector(A[1, c(7, 8, 10, 11)]), c(0.4, 0.4, 0.1, 0.1))
    ## fm_bary objects with NA indices can be passed back in
    expect_equal(fm_basis(lattice, b), A)
  }
})
