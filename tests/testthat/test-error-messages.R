# The wording of the main errors users see (Plan 01 INFRA-05 item 2). Each
# class in ?gtropic_conditions has one snapshot; the class itself is tested
# in test-conditions.R. Review changes with testthat::snapshot_review().

test_that("a transport failure names the request and the server", {
  local_reproducible_output(width = 80)
  expect_snapshot(
    abort_dataverse(
      simpleError("Could not resolve host: example.invalid"),
      what = "file listing",
      server = "example.invalid"
    ),
    error = TRUE
  )
})

test_that("a checksum mismatch names the file and both checksums", {
  local_reproducible_output(width = 80)
  path <- local_bytes_file(charToRaw("abc"))
  expect_snapshot(
    verify_checksum(path, strrep("0", 32L), label = "2005.parquet"),
    error = TRUE
  )
})

test_that("an unmatched filter value suggests the closest names", {
  local_reproducible_output(width = 80)
  expect_snapshot(
    match_values(
      "Example Coastt",
      c("Example Coast", "Example Bay"),
      arg = "ADM2_NAME"
    ),
    error = TRUE
  )
  expect_snapshot(
    abort_empty_intersection(c("WHO_ENTITY", "ADM2_NAME")),
    error = TRUE
  )
})

test_that("an unconfirmed large download states its size", {
  local_reproducible_output(width = 80)
  withr::local_options(gtropic.confirm_threshold_gb = 0.001)
  local_mocked_bindings(is_interactive = function() FALSE)
  expect_snapshot(
    apply_guardrail(list(bytes = 1024^3, n_files = 2L, n_cached = 0L)),
    error = TRUE
  )
})

test_that("a rejected manifest says which field is wrong", {
  local_reproducible_output(width = 80)
  bad <- gtropic_manifest(gtropic_example())
  bad$files$label[1] <- "../outside.parquet"
  expect_snapshot(gtropic_data(manifest = bad), error = TRUE)
})

# These fail before any request is made.
test_that("common argument errors in exported functions read well", {
  local_reproducible_output(width = 80)
  expect_snapshot(gtropic_manifest(list()), error = TRUE)
  # `tables` is named so the result does not depend on whether sf is
  # installed (without it, the default leaves out "geometry" with a message).
  expect_snapshot(gtropic_data(tables = "wind", quiet = "yes"), error = TRUE)
  expect_snapshot(gtropic_data(tables = "winds"), error = TRUE)
})

# Dates, the polygon and the geometry packages are checked before discovery
# contacts the server; discovery is mocked to fail if it is reached.
test_that("argument errors in gtropic_data() come before any request", {
  local_reproducible_output(width = 80)
  local_mocked_bindings(discover_datasets = function(...) {
    stop("discovery must not run")
  })
  expect_snapshot(
    gtropic_data(date_range = 2001:2003, tables = "wind"),
    error = TRUE
  )
  expect_snapshot(
    gtropic_data(date_range = c(2005, 2004), tables = "wind"),
    error = TRUE
  )
})

test_that("an unusable polygon is rejected before any request", {
  skip_if_not_installed("sf")
  local_reproducible_output(width = 80)
  local_mocked_bindings(discover_datasets = function(...) {
    stop("discovery must not run")
  })
  expect_snapshot(
    gtropic_data(polygon = "Example Coast", tables = "wind"),
    error = TRUE
  )
})

# Errors and warnings raised while the data are assembled name the function
# the user called, not an internal helper.
test_that("errors and warnings from assembling a result name gtropic_data()", {
  local_reproducible_output(width = 80)
  withr::local_options(rlib_warning_verbosity = "verbose")
  local_golden_collection()
  q <- function(...) {
    gtropic_data(..., cache = FALSE, quiet = TRUE, confirm = FALSE)
  }
  expect_snapshot(q(ADM2_NAME = "Nowhere", tables = "wind"), error = TRUE)
  expect_snapshot(q(date_range = 1990, tables = "wind"), error = TRUE)
  expect_snapshot(
    res <- q(
      WHO_ENTITY = "United States",
      date_range = c("2002-01-01", "2003-12-31"),
      tables = c("wind", "flood")
    )
  )
})
