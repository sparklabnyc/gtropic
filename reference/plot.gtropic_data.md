# Plot a G-TROPIC retrieval result

Thin S3 interface to
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md).

## Usage

``` r
# S3 method for class 'gtropic_data'
plot(x, type = "exposure", ...)
```

## Arguments

- x:

  A `gtropic_data` object.

- type:

  Plot type, defaulting to `"exposure"`.

- ...:

  Arguments passed to
  [`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md).

## Value

The plot object returned by
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md).

## See also

Other plotting functions:
[`gtropic_basemap()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_basemap.md),
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md),
[`gtropic_saffir_simpson()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_saffir_simpson.md),
[`gtropic_save()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_save.md),
[`scale_fill_gtropic_c()`](https://sparklabnyc.github.io/gtropic/reference/scale_fill_gtropic_c.md),
[`theme_gtropic()`](https://sparklabnyc.github.io/gtropic/reference/theme_gtropic.md)

## Examples

``` r
plot(gtropic_example(), metric = "VMAX_SUST_MS", basemap = "none")
```
