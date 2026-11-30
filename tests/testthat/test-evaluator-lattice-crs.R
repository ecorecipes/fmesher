test_that("fm_evaluator_lattice() in another crs covers a planar mesh", {
  ll <- cbind(c(-3, -1, -1, -3, -2), c(52, 52, 54, 54, 53))
  utm <- fm_crs("EPSG:32630")
  wgs84 <- fm_crs("EPSG:4326")
  xy <- fm_transform(ll, crs = utm, crs0 = wgs84)
  mesh <- fm_rcdt_2d_inla(
    loc = xy,
    tv = rbind(c(1, 2, 5), c(2, 3, 5), c(3, 4, 5), c(4, 1, 5)),
    crs = utm
  )
  lat <- fm_evaluator_lattice(mesh, crs = wgs84, dims = c(5, 4))
  r <- apply(fm_transform(mesh$loc[, 1:2], crs = wgs84, crs0 = utm), 2, range)
  expect_equal(range(lat$x), r[, 1])
  expect_equal(range(lat$y), r[, 2])
  expect_gt(sum(fm_evaluator(mesh, lattice = lat)$proj$ok), 0)
})
