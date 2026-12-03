# List available tropical cyclones

Retrieves metadata for tropical cyclones represented in G-TROPIC,
including storm identifiers, names, and genesis dates. This function can
be used to identify storms and confirm temporal coverage before
retrieving exposure data with
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).

Date filters are applied to `STORM_GENESIS_DATE_UTC`, the UTC date of
the first best-track observation. They do not select storms by landfall,
closest approach, or date of exposure.

When a requested `STORM_NAME` is not available, G-TROPIC checks the
published exclusion records and reports whether the storm is excluded or
absent from both lists.

`STORM_NAME` is a convenience lookup and can identify multiple storms.
If a name matches multiple unique `STORM_ID`s after all filters are
applied, this function returns every match and warns. Use
`gtropic_storms(STORM_NAME = ...)` to identify the intended `STORM_ID`,
then query
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
with `STORM_ID`, which is unique and preferred.

## Usage

``` r
gtropic_storms(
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
  `Name-YYYY` form, such as `Katrina-2005`. Labels can duplicate across
  distinct `STORM_ID`s. Matching is case-insensitive; every supplied
  value must match a published name. The suffix is the storm season.
  Because Southern Hemisphere storms can form in the preceding calendar
  year, partitions for both `YYYY - 1` and `YYYY` are considered. This
  candidate set is combined with a `date_range` filter using AND.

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

A tibble containing the published metadata records for storms that
satisfy the requested genesis period and name filters. If no metadata
files are available for the selected years, a warning is issued and an
empty tibble is returned. `STORM_GENESIS_DATE_UTC` is returned as a
`Date`.

## See also

Other discovery functions:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md),
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md),
[`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md),
[`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)

## Examples

``` r
if (FALSE) { # interactive()
# Review storms that formed during calendar year 2005
gtropic_storms(date_range = 2005)

# Retrieve the published identifiers and dates for Hurricane Katrina
gtropic_storms(STORM_NAME = "Katrina-2005")
}
```
