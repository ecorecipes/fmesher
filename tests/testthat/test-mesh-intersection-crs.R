test_that("fm_mesh_intersection() keeps the mesh's CRS", {
  skip_if_not_installed("sf")
  crs <- fm_crs("EPSG:32633")
  mesh <- fm_mesh_2d(cbind(c(0, 10, 10, 0), c(0, 0, 10, 10)), max.edge = 3, crs = crs)
  poly <- fm_segm(rbind(c(2, 2), c(8, 2), c(8, 8), c(2, 8)), is.bnd = TRUE, crs = crs)
  mi <- fm_mesh_intersection(mesh, poly)
  expect_true(fm_crs_is_identical(fm_crs(mi), fm_crs(mesh)))
  expect_no_error(fm_transform(mi, crs = fm_crs("EPSG:4326")))
})
