test_that("a single max.n.strict limits both layers, as max.n does", {
  pts <- cbind(seq(0.05, 0.95, length.out = 20), (seq_len(20) * 0.618) %% 1)
  mesh <- function(...) {
    fm_mesh_2d_inla(
      loc = pts,
      max.edge = c(0.02, 0.05),
      offset = c(0.1, 0.5),
      ...
    )
  }
  one <- mesh(max.n.strict = 300)
  two <- mesh(max.n.strict = c(300, 300))
  expect_identical(one$loc, two$loc)
  expect_identical(one$graph$tv, two$graph$tv)
  expect_lte(one$n, 600)
  expect_identical(mesh(max.n = 300)$loc, mesh(max.n = c(300, 300))$loc)
})
