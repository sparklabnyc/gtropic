# Print a G-TROPIC data result

Displays a concise overview of a G-TROPIC retrieval, including source
dataset versions, resolved genesis period, numbers of storms and ADM2
units, and the dimensions of each returned table. Printing does not
modify or materialize the result.

## Usage

``` r
# S3 method for class 'gtropic_data'
print(x, ...)
```

## Arguments

- x:

  A `gtropic_data` object.

- ...:

  Additional arguments passed to the print method. Currently ignored.

## Value

`x`, invisibly.

## See also

Other result methods:
[`format.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md),
[`print.gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_filters.md),
[`print.gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_manifest.md),
[`summary.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)

## Examples

``` r
print(gtropic_example())
#> 
#> ── G-TROPIC data ───────────────────────────────────────────────────────────────
#> • Historical dataset: doi:10.0000/EXAMPLE (version 1.0)
#> • Genesis dates: "2020-08-01" to "2020-08-31"
#> • Storms: 3
#> • ADM2 units: 6
#> 
#> ── Tables 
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
#> ℹ Use `summary()` for detail.
```
