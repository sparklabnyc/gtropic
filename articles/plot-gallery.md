# Plot gallery

``` r

library(gtropic)
```

Each map below is drawn from one of two retrievals, with the code that
draws it.
[`vignette("plotting", package = "gtropic")`](https://sparklabnyc.github.io/gtropic/articles/plotting.md)
explains the arguments.

``` r

katrina_id <- gtropic_storms(STORM_NAME = "Katrina-2005")$STORM_ID
katrina <- gtropic_data(STORM_ID = katrina_id, date_range = 2005)
#> Warning in gtropic_data(STORM_ID = katrina_id, date_range = 2005): No non-missing precipitation values were returned for 15 selected ADM2 units.
#> ! "86173395B10183828018242", "86173395B33619167853359",
#>   "86173395B49833060083827", "86173395B5227574641069",
#>   "86173395B64443584385378", "86173395B69111748421310",
#>   "86173395B71884173217057", "86173395B8049186625596",
#>   "86173395B80884224234425", "86173395B82868545095992", and "... and 5 more"
#> ℹ A known current source-data limitation can affect small or coastal ADM2 units
#>   when no ERA5-Land grid cell is assigned.
#> ℹ A future G-TROPIC dataset release is planned to fill these gaps using
#>   finer-resolution ERA5 precipitation data.
#> ℹ See `?gtropic_known_limitations`; complete identifiers are available from
#>   `gtropic_diagnostics()`.
india_19 <- gtropic_data(WHO_ENTITY = "India", date_range = 2019)
#> Warning in gtropic_data(WHO_ENTITY = "India", date_range = 2019): No non-missing precipitation values were returned for 2 selected ADM2 units.
#> ! "76128533B41477629049356" and "76128533B56857410767766"
#> ℹ A known current source-data limitation can affect small or coastal ADM2 units
#>   when no ERA5-Land grid cell is assigned.
#> ℹ A future G-TROPIC dataset release is planned to fill these gaps using
#>   finer-resolution ERA5 precipitation data.
#> ℹ See `?gtropic_known_limitations`; complete identifiers are available from
#>   `gtropic_diagnostics()`.
```

## Aggregation

Total precipitation over each unit’s window, against its largest
single-day total:

``` r

gtropic_plot(katrina, metric = "PRECIP_MM", aggregate = "sum")
```

![Map of the eastern United States, Cuba and the Bahamas shading each
administrative unit near Hurricane Katrina (2005)'s track by its total
precipitation over the storm's window, with the track
overlaid.](figs/katrina-precip-total-1.png)

plot of chunk katrina-precip-total

``` r

gtropic_plot(katrina, metric = "PRECIP_MM", aggregate = "max")
```

![Map of the same area shading each administrative unit by its largest
single-day precipitation during Hurricane Katrina (2005)'s window, with
the track overlaid.](figs/katrina-precip-max-1.png)

plot of chunk katrina-precip-max

## Choosing metrics

Three measures of wind speed:

``` r

gtropic_plot(
  katrina,
  metric = c("VMAX_SUST_MS", "VMAX_GUST_MS", "WIND_RADII_VMAX_SUST_MS")
)
```

![Three map panels comparing best-track maximum sustained wind,
best-track maximum gust and wind-radii maximum sustained wind for each
administrative unit near Hurricane Katrina (2005)'s
track.](figs/katrina-wind-metrics-1.png)

plot of chunk katrina-wind-metrics

Three measures of how long the wind lasted:

``` r

gtropic_plot(
  katrina,
  metric = c("SUST_DUR_MINUTES", "GUST_DUR_MINUTES", "WIND_RADII_SUST_DUR_MINUTES")
)
```

![Three map panels comparing, for each administrative unit near
Hurricane Katrina (2005)'s track, how many minutes it experienced
sustained winds, gusts and wind-radii sustained
winds.](figs/katrina-wind-durations-1.png)

plot of chunk katrina-wind-durations

Two metrics with their own aggregation and palette, on a basemap of
first-level administrative boundaries (needs the `rnaturalearthhires`
package):

``` r

gtropic_plot(
  katrina,
  metric = c("VMAX_SUST_MS", "PRECIP_MM"),
  aggregate = c("max", "sum"),
  palette = c("inferno", "mako"),
  track = FALSE,
  basemap = "admin1"
)
```

![Two map panels with first-level administrative boundaries, showing
maximum sustained wind on an inferno scale and total precipitation on a
mako scale for each administrative unit near Hurricane Katrina (2005)'s
track.](figs/multi-metric-map-1.png)

plot of chunk multi-metric-map

## A custom category key

Two classes, below and at hurricane force:

``` r

two_class_wind <- data.frame(
  category = c("Below hurricane", "Hurricane-force"),
  threshold = c(32, Inf),
  unit = "m/s",
  color = c("#9ECAE1", "#DE2D26")
)

gtropic_plot(
  katrina,
  metric = "VMAX_SUST_MS",
  wind_categories = two_class_wind,
  track = FALSE
)
```

![Map classifying each administrative unit near Hurricane Katrina
(2005)'s track as below hurricane force or hurricane force, using a
custom two-class wind key.](figs/katrina-two-class-1.png)

plot of chunk katrina-two-class

## Several storms

The tracks of the 2019 storms near India:

``` r

gtropic_plot(india_19, type = "track")
```

![Map of the Arabian Sea, the Bay of Bengal and surrounding land showing
the tracks of the storms that formed in 2019 and came within 500 km of
India, with points coloured by Saffir-Simpson
category.](figs/india-tracks-1.png)

plot of chunk india-tracks

The largest sustained wind each unit received from any of them, with
their tracks:

``` r

gtropic_plot(india_19, metric = "VMAX_SUST_MS", track_labels = FALSE)
```

![Map of India's coastal administrative units shaded by the maximum
sustained wind each received from any 2019 storm, with the storm tracks
over the Arabian Sea and the Bay of Bengal drawn on
top.](figs/multi-storm-exposure-1.png)

plot of chunk multi-storm-exposure

Without tracks:

``` r

gtropic_plot(india_19, metric = "VMAX_SUST_MS", track = FALSE)
```

![The same map of India's administrative units shaded by maximum
sustained wind from the 2019 storms, without the
tracks.](figs/multi-storm-no-tracks-1.png)

plot of chunk multi-storm-no-tracks

Zoomed in with `bbox`:

``` r

gtropic_plot(
  india_19,
  metric = "VMAX_SUST_MS",
  track = FALSE,
  bbox = c(xmin = 82.5, ymin = 17.5, xmax = 87.7, ymax = 25),
  expand = 0
)
```

![Map zoomed to the north-east coast of India, around Odisha and West
Bengal, shading each administrative unit by the maximum sustained wind
it received from the 2019 storms.](figs/multi-storm-zoom-1.png)

plot of chunk multi-storm-zoom

## Count maps

Storms instead of days:

``` r

gtropic_plot(india_19, type = "count", count_unit = "storms", track = FALSE)
```

![Map of India's administrative units, each shaded by the number of 2019
storms that brought it maximum sustained wind above the default
threshold.](figs/count-map-storms-1.png)

plot of chunk count-map-storms

Days with any sustained wind, and days with at least 10 mm of
precipitation:

``` r

gtropic_plot(
  india_19,
  type = "count",
  metric = c("VMAX_SUST_MS", "PRECIP_MM"),
  count_unit = "days",
  threshold = list(VMAX_SUST_MS = 0, PRECIP_MM = 10),
  track = FALSE
)
```

![Two map panels of India's administrative units counting the days on
which any sustained wind was recorded and the days with at least 10 mm
of precipitation during the 2019 storm
windows.](figs/count-map-thresholds-1.png)

plot of chunk count-map-thresholds
