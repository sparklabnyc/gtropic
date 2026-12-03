## Submission

This is a new submission.

## R CMD check results

0 errors | 0 warnings | 1 note

* checking CRAN incoming feasibility ... NOTE
  Maintainer: 'Lawrence G. Chillrud <chili@u.northwestern.edu>'
  New submission

  The same NOTE may also list the following. Both URLs work in a browser.

  * "Possibly misspelled words in DESCRIPTION: IBTrACS": an acronym, spelled
    out in the Description ("International Best Track Archive for Climate
    Stewardship").
  * <https://dataverse.harvard.edu/dataverse/gtropic> (status 202): Harvard
    Dataverse answers automated requests to this page with "202 Accepted".
  * <https://ror.org/00hj8s172> (status 429 or a connection timeout), and
    hence "possibly invalid ROR IDs: 00hj8s172": ror.org rate-limits or does
    not answer automated requests. The ID is the Research Organization
    Registry entry of Columbia University, the funder.

## Test environments

* local: macOS 26 (arm64), R 4.6.2: `R CMD check --as-cran` on the built
  tarball, with and without CRAN's incoming checks.
* GitHub Actions, `R CMD check --as-cran --run-donttest`: Ubuntu with R-devel,
  R-release, R-oldrel-1 and R 4.2 (the declared minimum); macOS and Windows
  with R-release; and Ubuntu R-release with only the hard dependencies
  installed (`_R_CHECK_DEPENDS_ONLY_=true`).
* win-builder: R-devel, R-release and R-oldrelease.
* R-hub (R-devel): Linux and Windows, and the `nold` (no long double)
  container.

## Notes for the reviewer

* gtropic is a client for a public web resource, the 'G-TROPIC' collection on
  'Harvard Dataverse'. Even the smallest real query downloads tens of
  megabytes, so the examples that contact it are wrapped in
  `@examplesIf interactive()`. Everything else runs offline, in examples and
  tests, on a small synthetic object returned by `gtropic_example()`; the
  tests replay recorded server responses and use no network on CRAN.
* The vignettes are precomputed (the `.Rmd.orig` approach) for the same
  reason, and build without network access.
* Downloaded files are cached under `tools::R_user_dir("gtropic", "cache")`.
  The cache manages itself: by default, files downloaded more than 180 days
  ago and files superseded by a newer dataset version are removed, and the
  cache is kept under 10 GB. Its location is reported the first time a session
  writes to it. Nothing is written there, or anywhere outside `tempdir()`,
  during `R CMD check`: the examples that use the cache point it at
  `tempdir()` and restore the options afterwards.
* `gtropic_cache_enable()` and `gtropic_cache_disable()` set package options
  by design; that is their documented purpose. Their `persist = TRUE` form,
  which records the choice under `tools::R_user_dir("gtropic", "config")`, is
  shown only inside `\dontrun{}`.
* The tests limit 'Arrow' to one CPU thread and two I/O threads.
