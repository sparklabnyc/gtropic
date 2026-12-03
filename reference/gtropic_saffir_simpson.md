# Saffir-Simpson tropical-cyclone wind categories

Provides the category thresholds and conventional display colors for the
Saffir-Simpson Hurricane Wind Scale. Thresholds are sustained wind
speeds in meters per second. Each threshold is the upper bound of its
category, except for `"Cat5"`, which has no upper bound.

## Usage

``` r
gtropic_saffir_simpson()
```

## Value

A tibble with one row per category and columns `category`, `threshold`,
`unit`, and `color`. `threshold` is numeric and `"Cat5"` has an infinite
threshold.

## See also

Other plotting functions:
[`gtropic_basemap()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_basemap.md),
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md),
[`gtropic_save()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_save.md),
[`plot.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/plot.gtropic_data.md),
[`scale_fill_gtropic_c()`](https://sparklabnyc.github.io/gtropic/reference/scale_fill_gtropic_c.md),
[`theme_gtropic()`](https://sparklabnyc.github.io/gtropic/reference/theme_gtropic.md)

## Examples

``` r
gtropic_saffir_simpson()
#> # A tibble: 7 × 4
#>   category threshold unit  color  
#>   <chr>        <dbl> <chr> <chr>  
#> 1 TD              17 m/s   #6EC1EA
#> 2 TS              32 m/s   #55FFFF
#> 3 Cat 1           42 m/s   #FFFFD9
#> 4 Cat 2           49 m/s   #FBDA8C
#> 5 Cat 3           58 m/s   #F89F59
#> 6 Cat 4           70 m/s   #F6738A
#> 7 Cat 5          Inf m/s   #A188FC
```
