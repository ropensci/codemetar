testthat::test_that("get_root_path is covered", {

  x <- get_root_path("jsonld")
  testthat::expect_true(file.exists(x))
  x <- get_root_path("not_a_package")
  testthat::expect_equal(x, "not_a_package")
})

testthat::test_that("example_file() works", {

  example_dir <- system.file("examples", package = "codemetar")

  testthat::expect_identical(example_file(), example_dir)

  filenames <- dir(example_dir)

  paths <- vapply(filenames, example_file, character(1), USE.NAMES = FALSE)

  testthat::expect_identical(paths, dir(example_dir, full.names = TRUE))
})

testthat::test_that("example_file works", {

  expect_match(example_file(), "/examples")
  expect_match(example_file("abc"), "^$")
  expect_true(file.exists(example_file("codemeta.json")))

})

testthat::test_that("dot_to_package", {
  non_pkg_dir <- withr::local_tempdir()
  withr::with_dir(non_pkg_dir, {
    testthat::expect_error(dot_to_package("."),
                           "Unable to find root directory")
  })

  pkg_dir <- withr::local_tempdir()
  file.create(file.path(pkg_dir, c("DESCRIPTION", "NAMESPACE")))
  sub_dir <- file.path(pkg_dir, "vignettes")
  dir.create(sub_dir)

  testthat::expect_true(is_package(pkg_dir))
  testthat::expect_false(is_package(non_pkg_dir))
  testthat::expect_identical(
    withr::with_dir(pkg_dir, dot_to_package(".")),
    normalizePath(pkg_dir)
  )
  testthat::expect_identical(
    withr::with_dir(sub_dir, dot_to_package(".")),
    normalizePath(pkg_dir)
  )
})
