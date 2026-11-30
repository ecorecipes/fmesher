test_that("fm_segm_contour_helper() gives every segment its contour's group", {
  x <- seq(-1, 1, length.out = 41)
  y <- seq(-1, 1, length.out = 41)
  z <- outer(x, y, function(a, b) sqrt(a^2 + b^2))
  s <- fm_segm_contour_helper(x, y, z, levels = c(0.3, 0.6), groups = c(1L, 2L))
  expect_identical(length(s$grp), nrow(s$idx))
  mid <- (s$loc[s$idx[, 1], ] + s$loc[s$idx[, 2], ]) / 2
  expect_identical(s$grp, ifelse(sqrt(rowSums(mid^2)) < 0.45, 1L, 2L))
})
