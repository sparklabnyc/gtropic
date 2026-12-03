# Retrieve the G-TROPIC data codebook

Downloads the published G-TROPIC codebook. The codebook describes the
tables, variables, measurement units, and data provenance needed to
interpret wind, precipitation, flood, population, and storm metadata in
an exposure analysis.

## Usage

``` r
gtropic_codebook(version = ":latest", cache = NULL)
```

## Arguments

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

A nested list preserving the structure of the published JSON codebook.

## See also

Other discovery functions:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md),
[`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md),
[`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)

## Examples

``` r
if (FALSE) { # interactive()
codebook <- gtropic_codebook()
names(codebook)
}
```
