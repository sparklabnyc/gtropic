# Report the temporal coverage of G-TROPIC

Reports the genesis calendar years represented in the historical and
current-year G-TROPIC datasets. Storm-linked annual coverage is based on
`STORM_GENESIS_DATE_UTC`, not the season suffix in `STORM_NAME`. This
information can be used to define feasible study periods before
retrieving storm exposure data.

The historical collection contains completed genesis calendar years.
When available, the separate current-year collection is updated as
storms with genesis dates in the current calendar year are published, so
coverage for that calendar year may be provisional.

## Usage

``` r
gtropic_years(version = ":latest")
```

## Arguments

- version:

  Dataset version specification. Use `":latest"` (the default), a single
  version applied to both datasets, or a named character vector such as
  `c(historical = "2.0", current = "3.0")`. A pinned version reads the
  files of that version, and the manifest records their file ids and
  checksums.

## Value

A list of integer vectors with components `historical`, `current`, and
`all`. `all` is the sorted union of the two collections; `current` is
empty when no separate current-year dataset is available.

## See also

Other discovery functions:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md),
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md),
[`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md)

## Examples

``` r
if (FALSE) { # interactive()
coverage <- gtropic_years()
range(coverage$all)
}
```
