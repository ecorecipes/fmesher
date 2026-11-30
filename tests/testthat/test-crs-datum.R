test_that("fm_crs() keeps a datum that the PROJ.4 string cannot carry", {
  p <- cbind(-1.5, 52.5)
  wgs84 <- sf::st_crs("EPSG:4326")
  expected <- sf::sf_project(pts = p, from = wgs84, to = sf::st_crs("EPSG:27700"))
  observed <- sf::sf_project(pts = p, from = wgs84, to = fm_crs("EPSG:27700"))
  expect_equal(observed, expected)
  ## A CRS that its PROJ.4 string describes is still rebuilt from it
  expect_identical(fm_crs("EPSG:4326")$input, wgs84$proj4string)
})
