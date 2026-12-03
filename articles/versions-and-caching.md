# Versions, reproducibility and caching

``` r

library(gtropic)
```

G-TROPIC is published as two Harvard Dataverse datasets:

- a **historical** dataset, 1980 to the previous calendar year, updated
  about once a year with the latest complete year and any corrections
  (IBTrACS, for example, replaces provisional tracks with final ones);
  and
- a **current-year** dataset, updated weekly with the storms of the
  current calendar year.

``` r

gtropic_years()
#> $historical
#>  [1] 1980 1981 1982 1983 1984 1985 1986 1987 1988 1989 1990 1991 1992 1993 1994
#> [16] 1995 1996 1997 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009
#> [31] 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024
#> [46] 2025
#>
#> $current
#> [1] 2026
#>
#> $all
#>  [1] 1980 1981 1982 1983 1984 1985 1986 1987 1988 1989 1990 1991 1992 1993 1994
#> [16] 1995 1996 1997 1998 1999 2000 2001 2002 2003 2004 2005 2006 2007 2008 2009
#> [31] 2010 2011 2012 2013 2014 2015 2016 2017 2018 2019 2020 2021 2022 2023 2024
#> [46] 2025 2026
```

Both are versioned, so any published version can be retrieved again.
This vignette covers how `gtropic` records versions, replays a
retrieval, and manages the files it downloads.

## The manifest

Every
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
result carries a **manifest**: the published files the query used, with
their paths, concrete dataset versions, sizes and checksums.

``` r

usa_05 <- gtropic_data(
  WHO_ENTITY = "United States",
  date_range = 2005,
  tables = c("wind", "adm2")
)
#> Retrieving 0 files (0.0 B); 3 already cached.

mf <- gtropic_manifest(usa_05)
mf$files
#> # A tibble: 3 × 10
#>   source_role dataset_doi dataset_version directory_label label file_id checksum
#>   <chr>       <chr>       <chr>           <chr>           <chr>   <int> <chr>
#> 1 Historical  doi:10.791… 1.0             metadata        adm2…  1.44e7 716c6bc…
#> 2 Historical  doi:10.791… 1.0             02_wind/storm_… 2005…  1.44e7 f5d0cb0…
#> 3 Historical  doi:10.791… 1.0             02_wind/exposu… 2005…  1.44e7 87340a4…
#> # ℹ 3 more variables: checksum_type <chr>, size_bytes <dbl>,
#> #   downloaded_at <dttm>
```

`downloaded_at` is when each file was first downloaded from Dataverse; a
later cache hit keeps that time. `mf$retrieved_at` is the latest of
them. The manifest holds more than the file list:

``` r

names(mf)
#> [1] "files"           "server"          "datasets"        "resolved_query"
#> [5] "availability"    "retrieved_at"    "schema_version"  "gtropic_version"
```

## Replaying a retrieval

A manifest retrieves the same files again, even after `":latest"` has
moved on. Save it as JSON, a plain-text file you can keep with your
code:

``` r

gtropic_manifest_write(mf, "usa-2005-manifest.json")
```

Then replay it, on any machine:

``` r

mf <- gtropic_manifest_read("usa-2005-manifest.json")
usa_05 <- gtropic_data(manifest = mf)
```

Prefer JSON to [`saveRDS()`](https://rdrr.io/r/base/readRDS.html) for
any manifest you share or receive: reading an `.rds` file with
[`readRDS()`](https://rdrr.io/r/base/readRDS.html) can run code hidden
in it, so only read `.rds` files from people you trust.
[`gtropic_manifest_read()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)
reads plain text and checks every field.

A replay uses the recorded files and the recorded query: resolved units
and storms, filters, tables, windows and the metadata years scanned. Do
not repeat data-shaping arguments such as `version`, `tables`,
geography, storm filters or radii; that is an error. Only `cache`,
`confirm`, `quiet` and `offline` may change, since they affect how the
data are fetched, not which data.

Each file is checked against its published checksum when it is
downloaded, when a replay fetches it again, and before a cached copy is
used. The checksums come from the same server as the files and are
usually MD5: they detect truncated or corrupted transfers and silent
changes to a published file, but they do not prove who published it.

## Asking for a specific version

`version` pins dataset versions:

``` r

gtropic_data(
  WHO_ENTITY = "Cuba",
  date_range = c(2019, 2026),
  version = c(historical = "4.0", current = "16.0")
)
```

The manifest is still the most precise record: it pins the exact files,
not only the versions.

With the default `version = ":latest"`, an R session reuses what it
learned about the latest available versions for
`getOption("gtropic.discovery_ttl")` seconds (600 by default) before
checking the Harvard Dataverse data collection again, so a new weekly
release is seen within ten minutes.

## Caching

The **cache** keeps downloaded files so that repeating or extending a
query does not fetch them again. It is on by default, lives in R’s
per-user cache directory, and is created only when a retrieval first
stores a file; a message says where.

``` r

gtropic_cache_dir()
#> On Linux, for example: "~/.cache/R/gtropic"
```

``` r

# Off, or back on, for this session
gtropic_cache_disable()
gtropic_cache_enable()

# The same, remembered for future sessions
gtropic_cache_disable(persist = TRUE)
gtropic_cache_enable(persist = TRUE)

# Somewhere with more space
gtropic_cache_enable(dir = "/path/with/space/gtropic-cache")

# Bypass it for one query
gtropic_data(WHO_ENTITY = "United States", date_range = 2025, cache = FALSE)
```

### What gets cached

The cache stores whole published files, exactly as Dataverse serves
them, before any filter is applied. Most files hold one genesis year of
one table for the whole world, so:

- after a query for 2001-2003, a query for 2002-2005 downloads only 2004
  and 2005, unless a new dataset version changed the earlier files;
- a query for the United States in 2025 and a later one for Cuba in 2025
  use the same 2025 files.

Files are stored by checksum, so a file that did not change between two
dataset versions is stored once.

### Offline retrieval

With an enabled cache, `offline = TRUE` uses only cached files and the
discovery snapshot saved by an earlier online retrieval. It makes no
request, reports how old the snapshot is, and stops if a file it needs
is not cached:

``` r

usa_05_offline <- gtropic_data(
  WHO_ENTITY = "United States",
  date_range = 2005,
  tables = c("wind", "adm2"),
  offline = TRUE
)

# A manifest replay can also run from the cache alone
usa_05_again <- gtropic_data(manifest = mf, offline = TRUE)
```

### Managing the cache

The cache manages itself. After each retrieval that adds files,
`gtropic` removes cached files downloaded more than 180 days ago, files
superseded by a newer dataset version fetched with
`version = ":latest"`, and then the least recently downloaded files
until the cache holds at most 10 GB. Files the retrieval just used are
never removed. Change the limits with
`options(gtropic.cache_max_age_days = )` and
`options(gtropic.cache_max_gb = )`; `Inf` switches a limit off. You can
also inspect and tidy it yourself:

``` r

gtropic_cache_list() # one row per cached file
gtropic_cache_size() # total bytes on disk

# Keep it under 5 GB, and drop anything older than three months
gtropic_cache_prune(max_size_gb = 5, older_than_days = 90)

# Start over
gtropic_cache_clear()
```

## The download guardrail

Before downloading,
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
estimates the size of the files it still needs and compares it with
`getOption("gtropic.confirm_threshold_gb")`, 1 GB by default. Above
that, an interactive session asks before continuing, and a
non-interactive one, such as a scheduled job or a rendered report, stops
with an error. `confirm = FALSE` skips the check, and the option raises
the threshold:

``` r

gtropic_data(WHO_ENTITY = "India", date_range = c(1990, 2020), confirm = FALSE)
options(gtropic.confirm_threshold_gb = 3)
```

Usually the better answer is a narrower query: fewer years or fewer
`tables`.

## Keeping memory use down

Results are tibbles held in memory, so the levers are in the query:

- request only the `tables` you need; precipitation is by far the
  largest;
- narrow `date_range`, so fewer yearly files are read;
- narrow the geographic filters and the `*_radius_km` arguments, so
  fewer rows are returned.

To work with a table in Arrow, convert it after retrieval:
`arrow::as_arrow_table(res$precip)`.

## What to record in a paper

Report the dataset DOIs and versions from the manifest, and publish the
manifest’s JSON file with your code, so that others can retrieve exactly
the files you used.

## Summary

- A manifest records the exact files, versions, checksums and resolved
  query of a retrieval, and replays it.
- The cache stores files by checksum, avoids repeated downloads, and
  manages its own size and age.
- `offline = TRUE` works only for files and discovery already cached.

## Where to go next

- [`vignette("getting-started")`](https://sparklabnyc.github.io/gtropic/articles/getting-started.md):
  covers a first query with
  [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
  and the data returned.
- [`vignette("filtering")`](https://sparklabnyc.github.io/gtropic/articles/filtering.md):
  details how place, date and storm filters combine in
  [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).
- [`vignette("linkage")`](https://sparklabnyc.github.io/gtropic/articles/linkage.md):
  illustrates design choices analysts must make when linking
  precipitation and flood data to storms, and how to avoid double
  counting.
- [`vignette("plotting")`](https://sparklabnyc.github.io/gtropic/articles/plotting.md):
  demonstrates how to use
  [`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md)
  to construct static and interactive maps.
- [`vignette("versions-and-caching")`](https://sparklabnyc.github.io/gtropic/articles/versions-and-caching.md):
  walks through reproducible data retrieval, dataset versioning, and how
  to manage the download cache.
- [Data
  sources](https://sparklabnyc.github.io/gtropic/articles/data-sources.html)
  and the [plot
  gallery](https://sparklabnyc.github.io/gtropic/articles/plot-gallery.html)
  on the package website.
