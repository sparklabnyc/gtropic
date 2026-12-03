# Summarize a G-TROPIC data result

Builds an extended overview of a G-TROPIC retrieval; printing it shows
dataset provenance, retrieval time and size, returned table dimensions,
resolved geographic and storm filters, hazard-specific temporal and
spatial windows, and any diagnostics retained with the result.

## Usage

``` r
# S3 method for class 'gtropic_data'
summary(object, ...)

# S3 method for class 'summary.gtropic_data'
print(x, ...)
```

## Arguments

- object:

  A `gtropic_data` object.

- ...:

  Additional arguments. Currently ignored.

- x:

  A `summary.gtropic_data` object.

## Value

[`summary()`](https://rdrr.io/r/base/summary.html) returns an object of
class `summary.gtropic_data`: a list with the result's `manifest`,
resolved `filters`, retained `diagnostics`, `retrieved_at` time and the
dimensions of each returned table (`tables`, a named character vector).
Its [`print()`](https://rdrr.io/r/base/print.html) method displays it
and returns `x` invisibly.

## See also

Other result methods:
[`format.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md),
[`print.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_data.md),
[`print.gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_filters.md),
[`print.gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_manifest.md)

## Examples

``` r
summary(gtropic_example())
#> 
#> ── G-TROPIC data summary ───────────────────────────────────────────────────────
#> 
#> ── Sources ──
#> 
#> • Server: "example.invalid"
#> • Historical dataset: doi:10.0000/EXAMPLE v1.0
#> • Files retrieved: 9 (43.9 KB)
#> • Retrieved at: 2026-01-05 12:00:00 UTC
#> 
#> ── Tables ──
#> 
#> • wind: 15 rows x 12 columns
#> • precip: 60 rows x 3 columns
#> • flood: 5 rows x 7 columns
#> • zero_pairs: 3 rows x 5 columns
#> • tracks: 8 rows x 10 columns
#> • storm_metadata: 3 rows x 4 columns
#> • adm2: 6 rows x 5 columns
#> • geometry: 6 rows x 2 columns
#> • codebook: 1 entries (list)
#> • links: 18 rows x 11 columns
#> 
#> ── Resolved filters ──
#> 
#> • ADM2 units: 6
#> • Storms: 3
#> • Genesis window: 2020-08-01 to 2020-08-31
#> • Wind radius: 500 km
#> • Precipitation window: -2/ +1 days within 500 km
#> • Flood window: -2/+1 days within 500 km (match: "start")
```
