test_that("fm_segm_split() keeps the boundary flag", {
  sq <- fm_segm(
    rbind(c(0, 0), c(1, 0), c(1, 1), c(0, 1)),
    grp = c(1L, 1L, 2L, 2L),
    is.bnd = TRUE
  )
  parts <- fm_segm_split(sq)
  expect_length(parts, 2L)
  expect_true(all(unlist(lapply(parts, fm_is_bnd))))
  expect_true(all(fm_is_bnd(fm_segm_join(parts))))
  line <- fm_segm(rbind(c(0, 0), c(1, 0), c(1, 1)), grp = c(1L, 2L), is.bnd = FALSE)
  expect_false(any(unlist(lapply(fm_segm_split(line), fm_is_bnd))))
})
