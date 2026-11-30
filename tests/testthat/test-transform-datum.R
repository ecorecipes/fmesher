test_that("fm_transform() keeps the datum shift between ellipsoids of different size", {
  p <- cbind(-1.5, 52.5)
  wgs84 <- sf::st_crs("EPSG:4326")
  for (code in c("EPSG:32630", "EPSG:27700")) {
    to <- sf::st_crs(code)
    expect_equal(
      fm_transform(p, crs = to, crs0 = wgs84),
      sf::sf_project(pts = p, from = wgs84, to = to)
    )
  }
  ## The predefined spherical CRSs still go through the unit sphere: "globe"
  ## is a sphere of radius 6370.997 km
  globe <- fm_transform(p, crs = fm_crs("globe"), crs0 = wgs84)
  expect_equal(sqrt(sum(globe^2)), 6370.997)
})
