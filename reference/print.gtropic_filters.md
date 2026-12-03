# Print resolved G-TROPIC filters

Displays each resolved filter with a compact value preview. Long
vectors, such as selected ADM2 identifiers, show at most `n` values and
state how many values were omitted. The complete values remain available
through ordinary list access.

## Usage

``` r
# S3 method for class 'gtropic_filters'
print(x, n = 10L, ...)
```

## Arguments

- x:

  A `gtropic_filters` object returned by
  [`gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md).

- n:

  Maximum number of values to display for each filter.

- ...:

  Additional arguments passed to the print method. Currently ignored.

## Value

`x`, invisibly.

## See also

Other result methods:
[`format.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md),
[`print.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_data.md),
[`print.gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_manifest.md),
[`summary.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)

## Examples

``` r
print(gtropic_filters(gtropic_example()), n = 3)
#> 
#> ── G-TROPIC resolved filters ───────────────────────────────────────────────────
#> • adm2_ids (6 values): ["PLOT.1", "PLOT.2", "PLOT.3"] (3 values omitted)
#> • storm_ids (3 values): ["PLOT_A", "PLOT_B", "PLOT_C"]
#> • date_start (1 value): [2020-08-01]
#> • date_end (1 value): [2020-08-31]
#> • date_order (1 value): ["ymd"]
#> • years_scanned (1 value): [2020]
#> • wind_radius_km (1 value): [500]
#> • precip_days_before (1 value): [2]
#> • precip_days_after (1 value): [1]
#> • precip_radius_km (1 value): [500]
#> • flood_days_before (1 value): [2]
#> • flood_days_after (1 value): [1]
#> • flood_radius_km (1 value): [500]
#> • flood_match (1 value): ["start"]
#> • inconsistent_adm2_ids (0 values): <empty>
```
