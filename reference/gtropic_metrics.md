# List G-TROPIC exposure metrics

Summarizes the published wind, precipitation, and flooding exposure
metrics available in G-TROPIC. The returned aggregation is the default
used when a metric is summarized across its published records; it does
not recompute a published exposure value.

## Usage

``` r
gtropic_metrics()
```

## Value

A named list with `wind`, `precip`, and `flood` components. Each
component is a tibble with columns `metric`, `label`, `unit`,
`aggregate`, and `plot_supported`.

## Details

`plot_supported` identifies metrics currently supported by
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md).
`POP_CENTROID_IN_FLOOD_REPORT` is included because it documents a
published flood exposure, although it is not currently available for
plotting.

The flood metrics describe places named in news reports about flooding,
not mapped flood extent, and gtropic returns them under names that
differ from the published ones; see
[gtropic_known_limitations](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md).

## See also

Other discovery functions:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md),
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md),
[`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)

## Examples

``` r
metrics <- gtropic_metrics()
metrics$flood
#> # A tibble: 3 × 5
#>   metric                       label              unit  aggregate plot_supported
#>   <chr>                        <chr>              <chr> <chr>     <lgl>         
#> 1 PROP_POP_IN_FLOOD_REPORT     Population in flo… prop… max       TRUE          
#> 2 PROP_AREA_IN_FLOOD_REPORT    Area in flood rep… prop… max       TRUE          
#> 3 POP_CENTROID_IN_FLOOD_REPORT Population centro… logi… any       FALSE         
```
