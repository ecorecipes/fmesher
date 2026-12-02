test_that("fm_int() line weights with a CRS on sphere meshes are in the mesh's units", {
  skip_if_not_installed("sf")
  ## A quarter of the equator, in longitude and latitude
  line <- sf::st_sfc(
    sf::st_linestring(rbind(c(0, 0), c(45, 0), c(90, 0))),
    crs = sf::st_crs("EPSG:4326")
  )
  for (crs in c("sphere", "globe")) {
    mesh <- fm_rcdt_2d_inla(globe = 5, crs = fm_crs(crs))
    radius <- mean(rowSums(mesh$loc^2)^0.5)
    ips <- fm_int(mesh, samplers = line)
    expect_equal(sum(ips$weight), pi / 2 * radius, tolerance = 1e-8)
  }
})
