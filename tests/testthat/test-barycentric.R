test_that("point location", {
  mesh_loc <- rbind(
    c(0, 0),
    c(1, 0),
    c(1, 1),
    c(0, 1)
  )
  mesh_tv <- rbind(
    c(1L, 2L, 3L),
    c(3L, 4L, 1L)
  )
  loc <- cbind(
    c(0.8, 0.2),
    c(0.1, 0.8)
  )
  b <-
    fmesher_bary(
      mesh_loc = mesh_loc,
      mesh_tv = mesh_tv - 1L,
      loc = loc,
      options = list()
    )

  expect_equal(
    rbind(
      b$where[1, , drop = FALSE] %*%
        mesh_loc[mesh_tv[b$index[1] + 1L, ], , drop = FALSE],
      b$where[2, , drop = FALSE] %*%
        mesh_loc[mesh_tv[b$index[2] + 1L, ], , drop = FALSE]
    ),
    loc
  )
})

test_that("point location", {
  mesh_loc <- rbind(
    c(0, 0),
    c(1, 0),
    c(1, 1),
    c(0, 1)
  )
  mesh_tv <- rbind(
    c(1L, 2L, 3L),
    c(3L, 4L, 1L)
  )
  mesh <- fm_rcdt_2d_inla(loc = mesh_loc, tv = mesh_tv)
  loc <- cbind(
    c(0.8, 0.2),
    c(0.1, 0.8)
  )
  b <- fm_bary(mesh, loc)

  expect_equal(
    rbind(
      b$where[1, , drop = FALSE] %*%
        mesh_loc[mesh_tv[b$index[1], ], , drop = FALSE],
      b$where[2, , drop = FALSE] %*%
        mesh_loc[mesh_tv[b$index[2], ], , drop = FALSE]
    ),
    loc
  )
})

test_that("point location near an edge", {
  # Two triangles sharing the edge from (0, 1) to (1/16, 15/16 - 2^-48). The
  # point (1/32, 31/32) is in the first triangle, 2^-49 above the edge in y
  # (barycentric coordinates 0.5, 0.5, 1.9e-14), but the walk through the
  # mesh can stop in the second triangle, where the coordinate for its
  # opposite vertex is -2.1e-14.
  mesh_loc <- rbind(
    c(0, 1),
    c(1 / 16, 15 / 16 - 2^-48),
    c(1 / 16, 33 / 32),
    c(-1 / 128, 59 / 64)
  )
  loc <- rbind(c(1 / 32, 31 / 32))
  for (mesh_tv in list(
    rbind(c(1L, 2L, 3L), c(4L, 2L, 1L)),
    rbind(c(4L, 2L, 1L), c(1L, 2L, 3L))
  )) {
    b <-
      fmesher_bary(
        mesh_loc = mesh_loc,
        mesh_tv = mesh_tv - 1L,
        loc = loc,
        options = list()
      )

    expect_identical(mesh_tv[b$index + 1L, ], c(1L, 2L, 3L))
    expect_equal(b$where %*% mesh_loc[1:3, ], loc)
  }
})

test_that("cyclic 1D barycentric locations wrap to the end of the period", {
  loc <- c(0.5, 4, 7, 7.5)
  for (degree in c(1, 2)) {
    mesh <- fm_mesh_1d(
      c(0, 1, 3, 6),
      interval = c(0, 8),
      boundary = "cyclic",
      degree = degree
    )
    expect_equal(fm_bary_loc(mesh, fm_bary(mesh, loc)), loc)
  }

  # With the first knot inside the interval, the wrapping interval ends one
  # period after the first knot.
  mesh <- fm_mesh_1d(c(1, 3, 6), interval = c(0, 8), boundary = "cyclic")
  expect_equal(
    fm_bary_loc(mesh, fm_bary(mesh, c(1.5, 4, 7, 7.5))),
    c(1.5, 4, 7, 7.5)
  )
  expect_equal(fm_bary_loc(mesh, fm_bary(mesh, 0.5)), 8.5)
})

test_that("fm_bary and fm_basis on a collection with points in no space", {
  space <- fm_collect(list(
    a = fm_mesh_1d(c(0, 1, 3)),
    b = fm_mesh_1d(c(0, 2, 4))
  ))

  bary <- fm_bary(space, list(loc = c(0.5, 2), index = c(1, 3)))
  expect_equal(bary$index, c(1L, NA))
  expect_equal(bary$where, rbind(c(0.5, 0.5), c(NA, NA)), ignore_attr = TRUE)
  expect_equal(bary$collect.index, c(1, 3))

  bary <- fm_bary(space, list(loc = c(0.5, 2, 3), index = c("b", "z", "a")))
  expect_equal(bary$index, c(1L, NA, 2L))
  expect_equal(
    bary$where,
    rbind(c(0.75, 0.25), c(NA, NA), c(0, 1)),
    ignore_attr = TRUE
  )

  # Unknown names and NA indices belong to no space
  A <- rbind(
    c(0, 0, 0, 0.75, 0.25, 0),
    c(0, 0, 0, 0, 0, 0),
    c(0, 0, 1, 0, 0, 0)
  )
  for (index in list(c("b", "z", "a"), c(2, NA, 1), c(2, 3, 1))) {
    basis <- fm_basis(
      space,
      list(loc = c(0.5, 2, 3), index = index),
      full = TRUE
    )
    expect_equal(as.matrix(basis$A), A, ignore_attr = TRUE)
    expect_equal(basis$ok, c(TRUE, FALSE, TRUE))
  }

  # Nested collections
  nested <- fm_collect(list(x = space, y = fm_mesh_1d(c(0, 5, 10))))
  bary <- fm_bary(
    nested,
    list(loc = c(0.5, 2, 7), index = cbind(c(1, 1, 2), c(2, 3, 1)))
  )
  expect_equal(bary$index, c(1L, NA, 2L))
})
