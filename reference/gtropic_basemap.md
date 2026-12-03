# Natural Earth basemaps cached for the current R session

Countries use the locally installed Natural Earth data package. First
use of an administrative-level-1 layer requires the optional, non-CRAN
`rnaturalearthhires` package. No layer is downloaded by this function.

## Usage

``` r
gtropic_basemap(what = c("countries", "admin1", "none"), scale = "medium")
```

## Arguments

- what:

  One of `"countries"` (the default), `"admin1"`, or `"none"`.

- scale:

  Country resolution: `"small"` (110) or `"medium"` (50). Large (10)
  country layers are deliberately unsupported. Ignored for admin1, which
  uses the resolution supplied by
  [`rnaturalearth::ne_states()`](https://docs.ropensci.org/rnaturalearth/reference/ne_states.html).

## Value

An sf object, or NULL for `what = "none"`. Layers are cached by
resolution and type until the R session ends.

## See also

Other plotting functions:
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md),
[`gtropic_saffir_simpson()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_saffir_simpson.md),
[`gtropic_save()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_save.md),
[`plot.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/plot.gtropic_data.md),
[`scale_fill_gtropic_c()`](https://sparklabnyc.github.io/gtropic/reference/scale_fill_gtropic_c.md),
[`theme_gtropic()`](https://sparklabnyc.github.io/gtropic/reference/theme_gtropic.md)

## Examples

``` r
gtropic_basemap(what = "none")
#> NULL

countries <- gtropic_basemap()
nrow(countries)
#> [1] 242
```
