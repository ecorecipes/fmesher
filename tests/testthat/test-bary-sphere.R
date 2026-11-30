test_that("sphere bases are continuous across edges, and fm_bary_loc() inverts fm_bary()", {
  mesh <- fm_rcdt_2d_inla(globe = 3)
  loc <- mesh$loc
  unit <- function(v) v / sqrt(sum(v^2))
  cross <- function(a, b) {
    c(a[2] * b[3] - a[3] * b[2], a[3] * b[1] - a[1] * b[3], a[1] * b[2] - a[2] * b[1])
  }
  ## Points 1e-9 to either side of the midpoints of the edges of a few
  ## triangles get the same weights on the edge's nodes, up to O(1e-9)
  for (t in 1:5) {
    tri <- mesh$graph$tv[t, ]
    for (e in list(tri[1:2], tri[2:3], tri[c(3, 1)])) {
      mid <- unit(loc[e[1], ] + loc[e[2], ])
      nrm <- unit(cross(loc[e[1], ], loc[e[2], ]))
      pts <- rbind(unit(mid + 1e-9 * nrm), unit(mid - 1e-9 * nrm))
      A <- as.matrix(fm_basis(mesh, pts))
      expect_lt(max(abs(A[1, e] - A[2, e])), 1e-7)
    }
  }
  k <- 1:50
  pts <- cbind(cos(k), sin(1.3 * k), cos(0.7 * k))
  pts <- pts / sqrt(rowSums(pts^2))
  expect_lt(max(abs(fm_bary_loc(mesh, fm_bary(mesh, pts)) - pts)), 1e-12)
})
