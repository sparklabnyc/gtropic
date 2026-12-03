# List available second-level administrative units

Retrieves the G-TROPIC lookup table for second-level administrative
units (ADM2), such as counties, districts, or provinces. The table
provides the geographic identifiers and names used to define study areas
in
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).

Use this function to identify valid geographic values before requesting
exposure data. Filters that do not match a published value produce an
error rather than an empty result.

## Usage

``` r
gtropic_adm2(
  ADM2_NAME = NULL,
  ADM2_GROUP = NULL,
  WHO_ENTITY = NULL,
  WHO_REGION = NULL,
  version = ":latest",
  cache = NULL
)
```

## Arguments

- ADM2_NAME:

  Optional character vector of ADM2 names, matched case-insensitively.

- ADM2_GROUP:

  Optional character vector of published ADM2 groupings, typically
  country or territory codes, matched case-insensitively.

- WHO_ENTITY:

  Optional character vector of WHO entity names, matched
  case-insensitively.

- WHO_REGION:

  Optional character vector of WHO region names or codes, matched
  case-insensitively.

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

A tibble containing the published ADM2 lookup. Each row represents an
administrative unit and includes its stable `ADM2_ID` and available
name, country or territory, and WHO regional classifications.

## See also

Other discovery functions:
[`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md),
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md),
[`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md),
[`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)

## Examples

``` r
if (FALSE) { # interactive()
# Review all available administrative units
gtropic_adm2()

# Find the identifiers used for units in the Philippines
gtropic_adm2(WHO_ENTITY = "Philippines")
}
```
