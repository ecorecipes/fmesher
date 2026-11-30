test_that("quality.spec limits stay with points merged by the cutoff", {
  ## The second point is 1e-4 from the first, so cutoff = 1e-3 merges them;
  ## its limit, 0.02, is the finest.
  loc <- rbind(c(0, 0), c(1e-4, 0), c(3, 0), c(0, 3), c(3, 3))
  q <- c(0.5, 0.02, 0.5, 0.5, 0.5)
  mesh <- function(loc, q, cutoff) {
    fm_rcdt_2d_inla(
      loc = loc,
      cutoff = cutoff,
      quality.spec = list(loc = q),
      refine = list(max.edge = 0.5),
      extend = list(offset = 0.5)
    )
  }
  merged <- mesh(loc, q, cutoff = 1e-3)
  ## The merged vertex at (0, 0) keeps the smallest limit of its points:
  ## the mesh is that of the four distinct points with 0.02 at (0, 0).
  single <- mesh(loc[-2, ], c(0.02, 0.5, 0.5, 0.5), cutoff = 1e-12)
  expect_identical(merged$loc, single$loc)
  expect_identical(merged$graph$tv, single$graph$tv)
})
