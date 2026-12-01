test_that("fm_fem(aniso = list(gamma, v)) is the stiffness matrix of H = gamma^2 I + v v'", {
  ## For a constant H = A A', the stiffness matrix of div(H grad) is det(A)
  ## times the ordinary stiffness matrix of the mesh mapped by A^(-1).
  mesh <- fmexample$mesh
  nv <- mesh$n
  stiffness <- function(H) {
    e <- eigen(H, symmetric = TRUE)
    A <- e$vectors %*% diag(sqrt(e$values)) %*% t(e$vectors)
    m2 <- mesh
    m2$loc[, 1:2] <- mesh$loc[, 1:2] %*% t(solve(A))
    fm_fem(m2)$g1 * det(A)
  }
  gamma <- 2
  for (v in list(c(0, 0), c(1, 0.5))) {
    fem <- fm_fem(mesh, aniso = list(rep(gamma, nv), matrix(v, nv, 2, byrow = TRUE)))
    expect_lt(max(abs(fem$g1aniso - stiffness(gamma^2 * diag(2) + v %o% v))), 1e-8)
  }
})
