test_that("Refinement on the sphere refuses copies of vertices", {
  ## 32 points on the unit sphere (a cap of 20 points and 6 interior
  ## segments), refined with a minimum angle of 30 degrees. A Steiner point
  ## that equals a vertex of its triangle used to be inserted again and
  ## again; with a strict vertex limit the refinement stops either way.
  lonlat <- function(lon, lat) {
    cbind(
      cos(lat * pi / 180) * cos(lon * pi / 180),
      cos(lat * pi / 180) * sin(lon * pi / 180),
      sin(lat * pi / 180)
    )
  }
  cap_lonlat <- function(n, lon0, lat0, r) {
    lat <- pmax(-89.9, pmin(89.9, lat0 + runif(n, -r, r)))
    lon <- lon0 + runif(n, -r, r) / pmax(cos(lat * pi / 180), 0.05)
    cbind(lon, lat)
  }
  ## The case for seed 3 of a randomised test generator.
  withr::with_seed(3, {
    kind <- sample(c("cap", "global", "boundary", "hole", "interior", "grid", "globe"), 1)
    n <- sample(c(5, 20, 60, 200), 1)
    R <- sample(c(1, 1, 1, 1, 6371, 0.5), 1)
    lon0 <- runif(1, -180, 180)
    lat0 <- runif(1, -70, 70)
    r <- sample(c(1, 10, 30, 60), 1)
    options <- list(
      cutoff = sample(c(1e-12, 1e-3, 0.01), 1), delaunay = TRUE,
      cet_sides = sample(c(3L, 4L, 8L, 16L), 1),
      cet_margin = sample(c(-0.1, -0.05, 0.1), 1)
    )
    if (runif(1) < 0.8) {
      options$rcdt_min_angle <- sample(c(0, 21, 25, 30), 1)
      options$rcdt_max_edge <- sample(c(0.05, 0.1, 0.3, 1), 1)
    }
    if (runif(1) < 0.2) options$rcdt_max_n0 <- as.integer(n + sample(c(10, 100), 1))
    if (runif(1) < 0.2) options$rcdt_max_n1 <- as.integer(n + sample(c(10, 100), 1))
    ll <- cap_lonlat(n, lon0, lat0, r)
    if (runif(1) < 0.3) ll <- round(ll, sample(0:2, 1))
    loc <- lonlat(ll[, 1], ll[, 2])
    k <- sample(2:6, 1)
    lines <- cap_lonlat(2 * k, lon0, lat0, 0.8 * r)
    loc <- rbind(lonlat(lines[, 1], lines[, 2]), loc)
  })
  expect_equal(nrow(loc), 32)
  expect_equal(options$rcdt_min_angle, 30)
  r <- fmesher:::fmesher_rcdt(
    options = modifyList(options, list(rcdt_max_n0 = 1000L)),
    loc = loc,
    interior = cbind(2L * seq_len(k) - 2L, 2L * seq_len(k) - 1L)
  )
  expect_equal(anyDuplicated(r$s), 0)
  expect_lt(nrow(r$s), 1000)
})
