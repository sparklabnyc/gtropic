# Example G-TROPIC result

Returns a small synthetic
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
result for examples, tests and trying out the plotting and accessor
functions without a network connection. All values are invented: six
square administrative units in two made-up places ("Example Coast" and
"Example Pacific", one straddling the antimeridian), three storms in
August 2020, and a manifest that points at the non-existent server
`example.invalid` and the placeholder DOI `doi:10.0000/EXAMPLE`. Do not
use it for analysis.

## Usage

``` r
gtropic_example()
```

## Value

A `gtropic_data` object with the tables `wind`, `precip`, `flood`,
`zero_pairs`, `tracks`, `storm_metadata`, `adm2`, `geometry`, `codebook`
and `links`. `geometry` is an `sf` table when the sf package is
installed and is left out otherwise.

## See also

Other retrieval functions:
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md),
[`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md),
[`gtropic_manifest_write()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)

## Examples

``` r
x <- gtropic_example()
x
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
names(x)
#>  [1] "wind"           "precip"         "flood"          "zero_pairs"    
#>  [5] "tracks"         "storm_metadata" "adm2"           "geometry"      
#>  [9] "codebook"       "links"         
x$wind
#> # A tibble: 15 × 12
#>    ADM2_ID STORM_ID LOCAL_DATETIME_STORM_…¹ STORM_DIST_KM LOCAL_DATE_STORM_CLO…²
#>    <chr>   <chr>    <chr>                           <dbl> <chr>                 
#>  1 PLOT.1  PLOT_A   2020-08-04T23:00:00-05…            10 2020-08-04            
#>  2 PLOT.2  PLOT_A   2020-08-04T23:00:00-05…            80 2020-08-04            
#>  3 PLOT.3  PLOT_A   2020-08-04T23:00:00-05…           200 2020-08-04            
#>  4 PLOT.5  PLOT_A   2020-08-04T23:00:00+12…            90 2020-08-04            
#>  5 PLOT.6  PLOT_A   2020-08-04T23:00:00-12…           300 2020-08-04            
#>  6 PLOT.1  PLOT_B   2020-08-05T23:00:00-05…            10 2020-08-05            
#>  7 PLOT.2  PLOT_B   2020-08-05T23:00:00-05…            80 2020-08-05            
#>  8 PLOT.3  PLOT_B   2020-08-05T23:00:00-05…           200 2020-08-05            
#>  9 PLOT.5  PLOT_B   2020-08-05T23:00:00+12…            90 2020-08-05            
#> 10 PLOT.6  PLOT_B   2020-08-05T23:00:00-12…           300 2020-08-05            
#> 11 PLOT.1  PLOT_C   2020-08-06T23:00:00-05…            10 2020-08-06            
#> 12 PLOT.2  PLOT_C   2020-08-06T23:00:00-05…            80 2020-08-06            
#> 13 PLOT.3  PLOT_C   2020-08-06T23:00:00-05…           200 2020-08-06            
#> 14 PLOT.5  PLOT_C   2020-08-06T23:00:00+12…            90 2020-08-06            
#> 15 PLOT.6  PLOT_C   2020-08-06T23:00:00-12…           300 2020-08-06            
#> # ℹ abbreviated names: ¹​LOCAL_DATETIME_STORM_CLOSEST, ²​LOCAL_DATE_STORM_CLOSEST
#> # ℹ 7 more variables: LOCAL_DATETIME_MAX_WIND <chr>, VMAX_SUST_MS <dbl>,
#> #   SUST_DUR_MINUTES <dbl>, VMAX_GUST_MS <dbl>, GUST_DUR_MINUTES <dbl>,
#> #   WIND_RADII_VMAX_SUST_MS <dbl>, WIND_RADII_SUST_DUR_MINUTES <dbl>
```
