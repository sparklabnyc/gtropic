
<!-- README.md is generated from README.Rmd. Please edit that file, then run
     devtools::build_readme(). -->

# gtropic <img src="man/figures/logo.png" align="right" height="145" alt="" />

<!-- badges: start -->

[![R-CMD-check](https://github.com/sparklabnyc/gtropic/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/sparklabnyc/gtropic/actions/workflows/R-CMD-check.yaml)
[![Codecov test
coverage](https://codecov.io/gh/sparklabnyc/gtropic/graph/badge.svg)](https://app.codecov.io/gh/sparklabnyc/gtropic)
[![pkgdown](https://github.com/sparklabnyc/gtropic/actions/workflows/pkgdown.yaml/badge.svg)](https://sparklabnyc.github.io/gtropic/)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![Project Status:
Active](https://www.repostatus.org/badges/latest/active.svg)](https://www.repostatus.org/#active)
[![r-universe](https://sparklabnyc.r-universe.dev/badges/gtropic)](https://sparklabnyc.r-universe.dev/gtropic)
[![OpenSSF
Scorecard](https://api.scorecard.dev/projects/github.com/sparklabnyc/gtropic/badge)](https://scorecard.dev/viewer/?uri=github.com/sparklabnyc/gtropic)
[![License: GPL (\>=
3)](https://img.shields.io/badge/license-GPL%20(%3E%3D%203)-blue.svg)](https://www.gnu.org/licenses/gpl-3.0.html)
[![Data
DOI](https://img.shields.io/badge/data%20DOI-10.7910%2FDVN%2FEAVWC3-blue.svg)](https://doi.org/10.7910/DVN/EAVWC3)
<!-- badges: end -->

The `gtropic` R package retrieves, filters and maps tropical cyclone
exposure data from the
[G-TROPIC](https://dataverse.harvard.edu/dataverse/gtropic) data
collection: a live, multi-exposure dataset, resolved at ADM2-level,
spanning global tropical storms from 1980 onward, published on Harvard
Dataverse, and updated weekly with version control to incorporate the
latest available data.

With `gtropic` you can quickly and easily work with the latest,
ADM2-resolution storm exposure data directly in R. Exposures and
metadata include:

- 🌪️ modeled wind and wind-radii metrics derived from IBTrACS storm
  tracks;
- 🌧️ precipitation data collated from ERA5-Land;
- 🌊 flood data obtained via Groundsource;
- 🏘️ population data from GHSL; and
- 🌍 second-level administrative unit (ADM2) polygons from geoBoundaries

## Installation

Install the development version from R-universe, which provides binary
packages:

``` r
install.packages(
  "gtropic",
  repos = c("https://sparklabnyc.r-universe.dev", "https://cloud.r-project.org")
)
```

or from GitHub:

``` r
# install.packages("pak")
pak::pak("sparklabnyc/gtropic")
```

## Example usage

Let’s retrieve exposure data associated with Hurricane Katrina (2005)
and map it using the package defaults:

``` r
library(gtropic)

katrina <- gtropic_data(STORM_NAME = "Katrina-2005")
```

``` r
katrina
#> 
#> ── G-TROPIC data ───────────────────────────────────────────────────────────────
#> • Historical dataset: doi:10.7910/DVN/EAVWC3 (version 1.0)
#> • Genesis dates: all available
#> • Storms: 1
#> • ADM2 units: 1477
#> 
#> ── Tables
#> • wind: 1477 rows x 12 columns
#> • precip: 5908 rows x 3 columns
#> • flood: 237 rows x 7 columns
#> • zero_pairs: 39531 rows x 5 columns
#> • tracks: 64 rows x 10 columns
#> • pop: 1477 rows x 6 columns
#> • storm_metadata: 1 rows x 4 columns
#> • adm2: 1477 rows x 5 columns
#> • geometry: 1477 rows x 2 columns
#> • codebook: 7 entries (list)
#> • links: 1477 rows x 12 columns
#> 
#> ℹ Use `summary()` for detail; 2 warning(s) recorded, see gtropic_diagnostics().
```

``` r
gtropic_plot(katrina)
```

<img src="man/figures/README-katrina-map-1.png" alt="Three map panels of the eastern United States, Cuba and the Bahamas showing, for each administrative unit near Hurricane Katrina (2005)'s track, maximum sustained wind, cumulative precipitation and whether a flood was reported, with the track drawn on each panel and coloured by Saffir-Simpson category." width="100%" />

Every result carries a manifest of the exact files it used. Saved as
JSON, it replays the same retrieval later, even after the dataset has
been revised:

``` r
path <- tempfile(fileext = ".json")
gtropic_manifest_write(katrina, path)
gtropic_data(manifest = gtropic_manifest_read(path))
```

## Main functions

| Function | Purpose |
|----|----|
| `gtropic_storms()`, `gtropic_adm2()` | Look up storms and administrative units |
| `gtropic_data()` | Retrieve exposure tables for chosen storms, places and dates |
| `gtropic_plot()` | Draw static or interactive maps of a result |
| `gtropic_manifest_write()`, `gtropic_manifest_read()` | Save a retrieval and replay it |
| `gtropic_cache_list()`, `gtropic_cache_prune()` | Inspect and tidy the download cache |

## Getting help

Package documentation is available offline within R, as well as on [our
pkgdown
website](https://sparklabnyc.github.io/gtropic/reference/index.html).

Check out the `gtropic` package vignettes:

- [Getting
  started](https://sparklabnyc.github.io/gtropic/articles/getting-started.html):
  covers a first query with `gtropic_data()` and the data returned.
- [Filtering](https://sparklabnyc.github.io/gtropic/articles/filtering.html):
  details how place, date and storm filters combine in `gtropic_data()`.
- [Linkage](https://sparklabnyc.github.io/gtropic/articles/linkage.html):
  illustrates design choices analysts must make when linking
  precipitation and flood data to storms, and how to avoid double
  counting.
- [Plotting](https://sparklabnyc.github.io/gtropic/articles/plotting.html):
  demonstrates how to use `gtropic_plot()` to construct static and
  interactive maps.
- [Versions and
  caching](https://sparklabnyc.github.io/gtropic/articles/versions-and-caching.html):
  walks through reproducible data retrieval and how to manage the
  download cache.

To report a bug or suggest a new feature, please [open an
issue](https://github.com/sparklabnyc/gtropic/issues).

To ask questions about the `gtropic` package, the G-TROPIC dataset, or
how you can use gtropic tools in your research, or if you’d like to
share ideas and research you’re working on as it pertains to `gtropic`,
[participate in our Discussions
page](https://github.com/sparklabnyc/gtropic/discussions)!

## Data provenance

The backend G-TROPIC data pipeline that maintains the G-TROPIC data
collection on Harvard Dataverse is open source and available at
[github.com/sparklabnyc/gtropic_backend](https://github.com/sparklabnyc/gtropic_backend).

The backend relies on the following raw data sources:

- 🌪️ IBTrACS storm track data
- 🌧️ ERA5-Land precipitation data
- 🌊 Groundsource flood polygons
- 🏘️ GHSL population rasters
- 🌍 geoBoundaries ADM2 polygons

Our [data
sources](https://sparklabnyc.github.io/gtropic/articles/data-sources.html)
article describes these sources in more detail, their update schedules,
and the helper functions within `gtropic` that list available years,
ADM2s and storms.

## Citation

Please cite both the package and the G-TROPIC datasets. The dataset DOIs
and versions behind a result are listed by `gtropic_manifest()`.
