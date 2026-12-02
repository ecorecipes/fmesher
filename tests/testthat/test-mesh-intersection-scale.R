test_that("fm_mesh_intersection() for coordinates of any scale", {
  ## The split points of the polygon lie on the mesh's edges up to rounding;
  ## constraint insertion must take them as on those edges whatever the
  ## scale of the coordinates, without sliver triangles at the unit scale and
  ## without never finishing in the thousands (metres in a projected CRS).
  base <- fm_rcdt_2d_inla(
    loc = cbind(c(0, 10, 10, 0, 3, 7, 4), c(0, 0, 10, 10, 2, 6, 8)),
    refine = list(max.edge = 3)
  )
  poly <- rbind(c(1.3, 1.1), c(8.7, 2.2), c(7.9, 8.6), c(2.1, 7.3))
  ref <- fm_mesh_intersection(base, fm_segm(poly, is.bnd = TRUE))
  ta <- fm_fem(ref)$ta
  expect_equal(sum(ta), 41.58, tolerance = 1e-12)
  expect_gt(min(ta), 1e-6 * max(ta))
  for (shift in list(c(0, 0), c(5e5, 6e6))) {
    for (s in c(1e3, 1e6)) {
      m <- base
      m$loc[, 1:2] <- s * m$loc[, 1:2] + matrix(shift, nrow(m$loc), 2, byrow = TRUE)
      p <- s * poly + matrix(shift, nrow(poly), 2, byrow = TRUE)
      mi <- fm_mesh_intersection(m, fm_segm(p, is.bnd = TRUE))
      expect_equal(nrow(mi$graph$tv), nrow(ref$graph$tv))
      expect_equal(sum(fm_fem(mi)$ta) / s^2, 41.58, tolerance = 1e-8)
    }
  }
})
