test_that("fm_segm(<fm_mesh_2d>, grp = ) extracts the segments of the given groups", {
  mesh <- fmexample$mesh
  n <- NROW(mesh$segm$bnd$idx)
  mesh$segm$bnd$grp[1:10] <- 2L
  expect_equal(NROW(fm_segm(mesh, grp = 2)$idx), 10)
  expect_true(all(fm_segm(mesh, grp = 2)$grp == 2L))
  expect_equal(NROW(fm_segm(mesh, grp = 3)$idx), 0)
  expect_equal(NROW(fm_segm(mesh)$idx), n)
})
