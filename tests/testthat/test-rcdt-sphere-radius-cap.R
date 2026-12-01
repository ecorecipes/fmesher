test_that("fm_rcdt_2d_inla() encloses points alike on spheres of any radius", {
  ## The enclosure of points on a sphere through them (no CRS) is a cap, or
  ## the whole sphere if their covering cap is too large; the same points on
  ## spheres of other radii should get the same triangulation, scaled.
  lonlat <- function(lon, lat) {
    cbind(
      cos(lat * pi / 180) * cos(lon * pi / 180),
      cos(lat * pi / 180) * sin(lon * pi / 180),
      sin(lat * pi / 180)
    )
  }
  withr::local_seed(1)
  cap <- lonlat(runif(20, -30, 30), runif(20, 20, 60))
  m1 <- fm_rcdt_2d_inla(loc = cap)
  for (R in c(2, 6371)) {
    m <- fm_rcdt_2d_inla(loc = R * cap)
    expect_equal(nrow(m$loc), nrow(m1$loc))
    expect_equal(nrow(m$graph$tv), nrow(m1$graph$tv))
    expect_equal(NROW(m$segm$bnd$idx), NROW(m1$segm$bnd$idx))
  }
  ## Points around the whole sphere of radius 0.5: a closed mesh of them all.
  gp <- fmesher_globe_points(globe = 3)
  m <- fm_rcdt_2d_inla(loc = 0.5 * gp)
  expect_equal(nrow(m$loc), nrow(gp))
  expect_false(anyNA(m$idx$loc))
  expect_equal(NROW(m$segm$bnd$idx), 0)
})
