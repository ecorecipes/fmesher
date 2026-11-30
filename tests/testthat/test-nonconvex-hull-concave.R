test_that("fm_nonconvex_hull(concave = 0) gives a boundary and honours eps_rel", {
  skip_if_not_installed("splancs")
  x <- cbind(
    c(0.27, 0.37, 0.57, 0.91, 0.20, 0.90, 0.94, 0.66, 0.63, 0.06),
    c(0.21, 0.18, 0.69, 0.38, 0.77, 0.50, 0.72, 0.99, 0.38, 0.78)
  )
  for (concave in c(0.1, 0)) {
    h <- fm_nonconvex_hull(x, convex = 0.2, concave = concave, format = "fm")
    expect_true(all(fm_is_bnd(h)))
    expect_s3_class(fm_nonconvex_hull(x, convex = 0.2, concave = concave), "sfc_POLYGON")
    h_fine <- fm_nonconvex_hull(
      x,
      convex = 0.2,
      concave = concave,
      format = "fm",
      eps_rel = 0.001
    )
    expect_gt(nrow(h_fine$idx), nrow(h$idx))
  }
})
