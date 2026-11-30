test_that("refinement ends when a segment is too short to split", {
  ## 60 points in UTM metres. With a 3-sided enclosure, the lowest point
  ## lies one ulp outside it, and the refinement meets a boundary segment
  ## one ulp long, whose midpoint rounds to an end point.
  x <- c(587, 517, 598, 566, 542, 519, 513, 506, 563, 577, 507, 573, 597, 524, 510,
         542, 544, 561, 547, 526, 544, 593, 586, 568, 527, 563, 575, 550, 550, 559,
         565, 549, 542, 565, 600, 533, 581, 586, 599, 595, 505, 509, 567, 556, 523,
         566, 550, 547, 526, 595, 575, 550, 533, 534, 572, 553, 544, 527, 521, 541)
  y <- c(6051, 6076, 6050, 6031, 6081, 6085, 6046, 6084, 6089, 6013, 6021, 6091,
         6033, 6091, 6017, 6056, 6094, 6086, 6060, 6006, 6075, 6073, 6063, 6027,
         6047, 6047, 6011, 6040, 6031, 6055, 6083, 6088, 6061, 6030, 6034, 6039,
         6064, 6050, 6051, 6082, 6060, 6014, 6055, 6063, 6084, 6085, 6036, 6083,
         6067, 6085, 6020, 6002, 6067, 6066, 6042, 6032, 6014, 6057, 6045, 6083)
  loc <- cbind(1000 * x, 1000 * y, 0)
  options <- list(
    cutoff = 2000, delaunay = TRUE, cet_sides = 3L, cet_margin = -0.05,
    rcdt_min_angle = 25, rcdt_max_edge = 2e5
  )
  mesh <- fmesher_rcdt(options = options, loc = loc)
  expect_gt(nrow(mesh$s), nrow(loc))
})
