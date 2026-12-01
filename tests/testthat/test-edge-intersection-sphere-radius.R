test_that("Crossings of arcs lie on the sphere of the mesh's radius", {
  lonlat <- function(lon, lat, R = 1) {
    R * cbind(
      cos(lat * pi / 180) * cos(lon * pi / 180),
      cos(lat * pi / 180) * sin(lon * pi / 180),
      sin(lat * pi / 180)
    )
  }
  ## fm_split_lines(): a line split where it crosses the edges of a sphere
  ## mesh of radius 2.
  m <- fm_rcdt_2d_inla(globe = 3)
  m$loc <- 2 * m$loc
  sp <- fm_split_lines(
    m,
    fm_segm(lonlat(c(-20, 30), c(10, 40), 2), idx = matrix(1:2, 1), is.bnd = FALSE)
  )
  expect_gt(nrow(sp$loc), 2)
  expect_equal(sqrt(rowSums(sp$loc^2)), rep(2, nrow(sp$loc)), tolerance = 1e-12)
  ## Two crossing interior segments: their crossing becomes a mesh vertex.
  X <- lonlat(c(-10, 10, -10, 10), c(30, 50, 50, 30), 2)
  m2 <- fm_rcdt_2d_inla(loc = X, interior = fm_segm(X, idx = rbind(c(1, 2), c(3, 4)), is.bnd = FALSE))
  expect_equal(sqrt(rowSums(m2$loc^2)), rep(2, nrow(m2$loc)), tolerance = 1e-12)
})
