test_that("fm_transform() of sf lines and polygons transforms them as points", {
  corners <- rbind(c(0, 0), c(10, 0), c(10, 10), c(0, 10))
  ll <- fm_crs("longlat_norm")
  pts <- sf::st_sfc(lapply(1:4, function(i) sf::st_point(corners[i, ])), crs = ll)
  line <- sf::st_sfc(sf::st_linestring(corners), crs = ll)
  poly <- sf::st_sfc(sf::st_polygon(list(rbind(corners, corners[1, ]))), crs = ll)
  xy <- function(x) unname(sf::st_coordinates(x)[1:4, 1:2])
  for (crs in list(fm_crs("longlat_norm", oblique = c(30, 0)), fm_crs("mollweide_globe"))) {
    expected <- xy(fm_transform(pts, crs = crs))
    expect_equal(xy(fm_transform(line, crs = crs)), expected)
    expect_equal(xy(fm_transform(poly, crs = crs)), expected)
  }
  ## The oblique rotation moves longitudes 30 degrees west
  obl <- fm_transform(line, crs = fm_crs("longlat_norm", oblique = c(30, 0)))
  expect_equal(xy(obl), cbind(corners[, 1] - 30, corners[, 2]))
})
