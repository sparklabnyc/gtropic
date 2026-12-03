# Print a G-TROPIC version manifest

Displays the dataset server, DOI and version information for datasets
actually used, file count and total size, retrieval time, and package
version recorded for a G-TROPIC retrieval. A manifest can be supplied to
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
to request the same published source files in a subsequent analysis.

## Usage

``` r
# S3 method for class 'gtropic_manifest'
print(x, ...)
```

## Arguments

- x:

  A `gtropic_manifest` object returned by
  [`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md).

- ...:

  Additional arguments passed to the print method. Currently ignored.

## Value

`x`, invisibly.

## See also

[`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)

Other result methods:
[`format.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md),
[`print.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_data.md),
[`print.gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_filters.md),
[`summary.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)

## Examples

``` r
print(gtropic_manifest(gtropic_example()))
#> 
#> ── gtropic version manifest ────────────────────────────────────────────────────
#> • Server: "example.invalid"
#> • Historical dataset: doi:10.0000/EXAMPLE (version 1.0)
#> • Files recorded: 9
#> • Total size: 43.9 KB
#> • Retrieved: 2026-01-05 12:00:00 UTC
#> • Package version: "0.1.0"
#> 
#> ℹ Pass this object as `manifest` to `gtropic_data()` to
#> reproduce the same retrieval.
```
