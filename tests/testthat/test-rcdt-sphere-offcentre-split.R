test_that("Off-centre segment splits on spheres of radius other than 1", {
  ## Two interior segments meeting at a sharp angle: refinement splits their
  ## encroached segments off centre, at a fraction of the arc. The same
  ## points on a sphere of radius 2 should be split at the same points,
  ## scaled.
  lonlat <- function(lon, lat) {
    cbind(
      cos(lat * pi / 180) * cos(lon * pi / 180),
      cos(lat * pi / 180) * sin(lon * pi / 180),
      sin(lat * pi / 180)
    )
  }
  V <- lonlat(c(0, 12, 12), c(40, 42.2, 37.8))
  withr::local_seed(1)
  pts <- lonlat(runif(25, -10, 25), runif(25, 30, 50))
  on_segments <- function(R) {
    m <- fm_rcdt_2d_inla(
      loc = R * rbind(V, pts),
      interior = fm_segm(R * V, idx = rbind(c(1, 2), c(1, 3)), is.bnd = FALSE),
      refine = list(min.angle = 21, max.edge = 0.05 * R)
    )
    P <- m$loc[sort(unique(as.vector(m$segm$int$idx))), , drop = FALSE] / R
    P[order(P[, 1], P[, 2], P[, 3]), , drop = FALSE]
  }
  P1 <- on_segments(1)
  P2 <- on_segments(2)
  expect_gt(nrow(P1), 3)
  expect_equal(P2, P1, tolerance = 1e-12)
})
