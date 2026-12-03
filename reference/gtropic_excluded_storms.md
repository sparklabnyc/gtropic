# List excluded tropical cyclones

Retrieves records for storms excluded from the published wind data.
These records identify storms that cannot be retrieved with
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).
Published `STORM_NAME` convenience labels can duplicate; the unique
`STORM_ID` values in the returned rows distinguish excluded records.

Date filters are applied to `STORM_GENESIS_DATE_UTC`, the UTC date of
the first best-track observation. They do not select storms by landfall,
closest approach, or date of exposure.

## Usage

``` r
gtropic_excluded_storms(
  date_range = NULL,
  STORM_NAME = NULL,
  version = ":latest",
  cache = NULL
)
```

## Arguments

- date_range:

  Optional vector of one or two endpoints defining an inclusive range of
  storm genesis dates; a single value is used for both endpoints, so
  `date_range = 2005` selects storms that formed in 2005. Bare years,
  year-month values, complete dates, and `Date` or `POSIXct` values are
  accepted as described in
  [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).
  Years outside the published collection are omitted.

- STORM_NAME:

  Optional character vector of published convenience labels in
  `Name-YYYY` form. Labels can duplicate across distinct `STORM_ID`s.
  Matching is case-insensitive; every supplied value must match an
  excluded-storm record. The suffix is the storm season; partitions for
  genesis years `YYYY - 1` and `YYYY` are considered and combined with a
  `date_range` filter using AND.

- version:

  Dataset version specification. Use `":latest"` (the default), a single
  version applied to both datasets, or a named character vector such as
  `c(historical = "2.0", current = "3.0")`. A pinned version reads the
  files of that version, and the manifest records their file ids and
  checksums.

- cache:

  Whether downloaded source files may be cached. `NULL` uses
  `getOption("gtropic.cache_enabled")`; `TRUE` or `FALSE` overrides that
  setting for this call.

## Value

A tibble with `STORM_ID`, `STORM_NAME`, and `STORM_GENESIS_DATE_UTC` for
published excluded storms satisfying the requested genesis period and
name filters. If no exclusion files are available for the selected
years, a warning is issued and an empty tibble is returned.
`STORM_GENESIS_DATE_UTC` is returned as a `Date`.

## See also

Other discovery functions:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md),
[`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md),
[`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)

## Examples

``` r
if (FALSE) { # interactive()
# Review exclusion records for storms that formed during calendar year 2005
gtropic_excluded_storms(date_range = 2005)
}
```
