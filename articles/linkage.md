# Linking rainfall and flooding to storms

``` r

library(gtropic)
library(dplyr)
#>
#> Attaching package: 'dplyr'
#> The following objects are masked from 'package:stats':
#>
#>     filter, lag
#> The following objects are masked from 'package:base':
#>
#>     intersect, setdiff, setequal, union
```

This vignette covers how precipitation and flood records are linked to
storms, and how to aggregate them without counting the same record
twice. Use `STORM_ID` as the unique identifier for every join and
grouping: `STORM_NAME` can be the same for two distinct storms occurring
in differing basins.

Wind exposure comes already linked: the `wind` table has one row per
unit and storm.

``` r

jam_05 <- gtropic_data(WHO_ENTITY = "Jamaica", date_range = 2005)
#> Retrieving 0 files (0.0 B); 10 already cached.
#> Warning in gtropic_data(WHO_ENTITY = "Jamaica", date_range = 2005): No non-missing precipitation values were returned for 146 selected ADM2 units.
#> ! "35162164B10440863111199", "35162164B11758798186333",
#>   "35162164B13235352626667", "35162164B13736079230506",
#>   "35162164B14656063603224", "35162164B14734200252425",
#>   "35162164B15393502878039", "35162164B15608303769076",
#>   "35162164B15658417820468", "35162164B15710553395599", and "... and 136 more"
#> ℹ A known current source-data limitation can affect small or coastal ADM2 units
#>   when no ERA5-Land grid cell is assigned.
#> ℹ A future G-TROPIC dataset release is planned to fill these gaps using
#>   finer-resolution ERA5 precipitation data.
#> ℹ See `?gtropic_known_limitations`; complete identifiers are available from
#>   `gtropic_diagnostics()`.

jam_05$wind
#> # A tibble: 3,719 × 12
#>    ADM2_ID  STORM_ID LOCAL_DATETIME_STORM…¹ LOCAL_DATETIME_MAX_W…² STORM_DIST_KM
#>    <chr>    <chr>    <chr>                  <chr>                          <dbl>
#>  1 3516216… 2005186… 2005-07-07T17:45:00-0… 2005-07-07T18:30:00-0…         146.
#>  2 3516216… 2005192… 2005-07-16T16:00:00-0… 2005-07-16T16:45:00-0…         191.
#>  3 3516216… 2005289… 2005-10-15T13:00:00-0… 2005-10-15T13:00:00-0…          94.7
#>  4 3516216… 2005318… 2005-11-16T20:45:00-0… 2005-11-16T21:30:00-0…         356.
#>  5 3516216… 2005186… 2005-07-07T17:45:00-0… 2005-07-07T18:15:00-0…         130.
#>  6 3516216… 2005192… 2005-07-16T15:45:00-0… 2005-07-16T16:15:00-0…         205.
#>  7 3516216… 2005289… 2005-10-15T13:00:00-0… 2005-10-15T13:00:00-0…         111.
#>  8 3516216… 2005318… 2005-11-16T20:15:00-0… 2005-11-16T21:15:00-0…         367.
#>  9 3516216… 2005186… 2005-07-07T17:00:00-0… 2005-07-07T17:45:00-0…         127.
#> 10 3516216… 2005192… 2005-07-16T14:15:00-0… 2005-07-16T14:45:00-0…         198.
#> # ℹ 3,709 more rows
#> # ℹ abbreviated names: ¹​LOCAL_DATETIME_STORM_CLOSEST, ²​LOCAL_DATETIME_MAX_WIND
#> # ℹ 7 more variables: VMAX_SUST_MS <dbl>, SUST_DUR_MINUTES <dbl>,
#> #   VMAX_GUST_MS <dbl>, GUST_DUR_MINUTES <dbl>, WIND_RADII_VMAX_SUST_MS <dbl>,
#> #   WIND_RADII_SUST_DUR_MINUTES <dbl>, LOCAL_DATE_STORM_CLOSEST <date>
```

Precipitation and floods are different. Which rainy days or flood events
“belong” to a storm is a modelling choice, so `gtropic` returns them
once each and lets you make the link.

## Radii and windows

Each hazard has a **radius**. `wind_radius_km`, `precip_radius_km` and
`flood_radius_km`, all 500 km by default, are compared with
`STORM_DIST_KM`, the published distance between the storm track and the
unit’s population-weighted centroid. A pair is kept for a hazard when
that distance is at most the specified radius; `Inf` or `NULL` removes
the bound. Storms that come within no radius of any selected unit are
left out of the result.

Precipitation and floods also have a **temporal window** of local dates
around `LOCAL_DATE_STORM_CLOSEST`, the date the storm passed closest to
the unit:

    [ LOCAL_DATE_STORM_CLOSEST - days_before , LOCAL_DATE_STORM_CLOSEST + days_after ]

It is set by `precip_days_before` and `precip_days_after` (2 and 1 by
default), and separately by `flood_days_before` and `flood_days_after`,
so one can be widened without the other.

**The defaults are not a definition of exposure.** Choose radii and
windows for your study; smaller values also return smaller tables.

## The links table

``` r

jam_05$links
#> # A tibble: 3,719 × 12
#>    STORM_ID      ADM2_ID      LOCAL_DATE_STORM_CLO…¹ STORM_DIST_KM WIND_EXPOSURE
#>    <chr>         <chr>        <date>                         <dbl> <lgl>
#>  1 2005186N12299 35162164B10… 2005-07-07                     146.  TRUE
#>  2 2005192N11318 35162164B10… 2005-07-16                     191.  TRUE
#>  3 2005289N18282 35162164B10… 2005-10-15                      94.7 TRUE
#>  4 2005318N13298 35162164B10… 2005-11-16                     356.  TRUE
#>  5 2005186N12299 35162164B10… 2005-07-07                     130.  TRUE
#>  6 2005192N11318 35162164B10… 2005-07-16                     205.  TRUE
#>  7 2005289N18282 35162164B10… 2005-10-15                     111.  TRUE
#>  8 2005318N13298 35162164B10… 2005-11-16                     367.  TRUE
#>  9 2005186N12299 35162164B10… 2005-07-07                     127.  TRUE
#> 10 2005192N11318 35162164B10… 2005-07-16                     198.  TRUE
#> # ℹ 3,709 more rows
#> # ℹ abbreviated name: ¹​LOCAL_DATE_STORM_CLOSEST
#> # ℹ 7 more variables: WIND_IN_FIELD <lgl>, PRECIP_IN_FIELD <lgl>,
#> #   PRECIP_WINDOW_START <date>, PRECIP_WINDOW_END <date>, FLOOD_IN_FIELD <lgl>,
#> #   FLOOD_WINDOW_START <date>, FLOOD_WINDOW_END <date>
```

Each row of `links` is one unit-storm pair inside the largest requested
radius:

| Column | Meaning |
|----|----|
| `STORM_ID`, `ADM2_ID` | the pair |
| `LOCAL_DATE_STORM_CLOSEST` | local date of closest approach, the window anchor |
| `STORM_DIST_KM` | how close the storm track came to the unit |
| `WIND_EXPOSURE` | `TRUE` for nonzero wind exposure, `FALSE` for none |
| `WIND_IN_FIELD`, `PRECIP_IN_FIELD`, `FLOOD_IN_FIELD` | is the pair inside that hazard’s radius? |
| `PRECIP_WINDOW_START`, `PRECIP_WINDOW_END` | the rainfall window |
| `FLOOD_WINDOW_START`, `FLOOD_WINDOW_END` | the flood window |

A larger `precip_radius_km` or `flood_radius_km` therefore keeps pairs
outside the wind radius; the `*_IN_FIELD` columns say which hazards each
pair counts for.

The geographic filters discussed in
[`vignette("filtering")`](https://sparklabnyc.github.io/gtropic/articles/filtering.md)
define outer geographic bounds. The radii arguments narrow the units
within them but never add others: for instance, a query for the United
States with a large wind radius does not return units in Mexico, even if
the storm’s wind field reached it.

Two more rules decide what the other tables hold. A finite radius leaves
out pairs without a published `STORM_DIST_KM`, while `Inf` or `NULL`
keeps them. And when a requested hazard table has a finite radius, the
returned `adm2`, `pop` and `geometry` rows, and the storms in `tracks`,
are limited to the units and storms in its qualifying links (the union,
for several such hazards); with no finite radius they keep the whole
selected scope.

## Avoiding double counting

When two storms pass the same unit within days of each other, one rainy
day can fall inside both storms’ windows. If that day were returned once
per storm,

``` r

sum(res$precip$PRECIP_MM) # wrong if rows were duplicated
```

would overstate the rainfall. So `precip` has one row per unit and date,
and `flood` one row per flood event, and you join through `links` on
purpose.

### Joining rainfall to storms

Take the storms of 2019 that came within 500 km of a unit in India, with
a precipitation window of a week either side of closest approach:

``` r

india_19 <- gtropic_data(
  WHO_ENTITY = "India",
  date_range = 2019,
  precip_days_before = 7,
  precip_days_after = 7
)
#> Retrieving 0 files (0.0 B); 10 already cached.
#> Warning in gtropic_data(WHO_ENTITY = "India", date_range = 2019, precip_days_before = 7, : No non-missing precipitation values were returned for 2 selected ADM2 units.
#> ! "76128533B41477629049356" and "76128533B56857410767766"
#> ℹ A known current source-data limitation can affect small or coastal ADM2 units
#>   when no ERA5-Land grid cell is assigned.
#> ℹ A future G-TROPIC dataset release is planned to fill these gaps using
#>   finer-resolution ERA5 precipitation data.
#> ℹ See `?gtropic_known_limitations`; complete identifiers are available from
#>   `gtropic_diagnostics()`.
```

**Total rainfall per unit** over the windows needs no join:

``` r

india_19$precip |>
  group_by(ADM2_ID) |>
  summarise(total_mm = sum(PRECIP_MM, na.rm = TRUE))
#> # A tibble: 397 × 2
#>    ADM2_ID                 total_mm
#>    <chr>                      <dbl>
#>  1 76128533B10270619600482  381.
#>  2 76128533B11082155919544   64.7
#>  3 76128533B11421856387892  112.
#>  4 76128533B12079567451207   69.8
#>  5 76128533B12144400448811    1.04
#>  6 76128533B1222571856670    11.6
#>  7 76128533B12294379827032    0.793
#>  8 76128533B12380735325851   27.4
#>  9 76128533B12519626815499  211.
#> 10 76128533B12694285477701   12.2
#> # ℹ 387 more rows
```

**Rainfall per storm** needs a join on the unit and on the date falling
inside the window:

``` r

storm_rain <- india_19$precip |>
  inner_join(
    india_19$links |> filter(PRECIP_IN_FIELD),
    by = join_by(
      ADM2_ID,
      between(LOCAL_DATE, PRECIP_WINDOW_START, PRECIP_WINDOW_END)
    )
  )
```

A day inside two windows now appears twice, once per storm, as intended.
Check whether that happens in your data:

``` r

storm_rain |>
  count(ADM2_ID, LOCAL_DATE) |>
  filter(n > 1)
```

Then sum per storm and unit, or per storm, knowing that a shared day
counts for both storms:

``` r

storm_rain |>
  group_by(STORM_ID, ADM2_ID) |>
  summarise(storm_adm2_mm = sum(PRECIP_MM, na.rm = TRUE), .groups = "drop")
#> # A tibble: 764 × 3
#>    STORM_ID      ADM2_ID                 storm_adm2_mm
#>    <chr>         <chr>                           <dbl>
#>  1 2019116N02090 76128533B10270619600482       381.
#>  2 2019116N02090 76128533B11421856387892        76.0
#>  3 2019116N02090 76128533B12144400448811         1.04
#>  4 2019116N02090 76128533B1222571856670         10.4
#>  5 2019116N02090 76128533B12294379827032         0.793
#>  6 2019116N02090 76128533B12694285477701        12.2
#>  7 2019116N02090 76128533B13437137070957       182.
#>  8 2019116N02090 76128533B13733639953372        75.3
#>  9 2019116N02090 76128533B14292125820380         1.26
#> 10 2019116N02090 76128533B14403163214152        34.0
#> # ℹ 754 more rows
```

``` r

storm_rain |>
  group_by(STORM_ID) |>
  summarise(storm_mm = sum(PRECIP_MM, na.rm = TRUE), .groups = "drop")
#> # A tibble: 7 × 2
#>   STORM_ID      storm_mm
#>   <chr>            <dbl>
#> 1 2019116N02090   20391.
#> 2 2019160N11073    8369.
#> 3 2019264N19071    8369.
#> 4 2019296N15066    6107.
#> 5 2019301N05081   10221.
#> 6 2019302N11118    4889.
#> 7 2019337N11072     981.
```

## Flood matching

Each flood row is one place named in a news report about flooding (from
Groundsource), paired with one unit, so a single flood appears once for
every place its coverage names. `PROP_AREA_IN_FLOOD_REPORT` is the share
of the unit inside that place, not the share that flooded
([`?gtropic_known_limitations`](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md)).
Each record spans an interval, from `FLOOD_START_DATE` to
`FLOOD_END_DATE`:

``` r

india_19$flood
#> # A tibble: 340 × 7
#>    ADM2_ID       FLOOD_ID FLOOD_START_DATE FLOOD_END_DATE PROP_AREA_IN_FLOOD_R…¹
#>    <chr>         <chr>    <date>           <date>                          <dbl>
#>  1 76128533B725… 5393f9b… 2019-05-01       2019-05-01                  0.00197
#>  2 76128533B797… f76129e… 2019-05-03       2019-05-04                  0.00329
#>  3 76128533B528… ec9ea5e… 2019-05-03       2019-05-04                  0.0899
#>  4 76128533B708… ec9ea5e… 2019-05-03       2019-05-04                  0.0000322
#>  5 76128533B989… e938903… 2019-05-03       2019-05-03                  0.0283
#>  6 76128533B286… 8d35cc4… 2019-05-03       2019-05-04                  0.0116
#>  7 76128533B220… 8d35cc4… 2019-05-03       2019-05-04                  0.00355
#>  8 76128533B725… 8d35cc4… 2019-05-03       2019-05-04                  0.944
#>  9 76128533B934… 8d35cc4… 2019-05-03       2019-05-04                  0.00338
#> 10 76128533B777… 7f9bde2… 2019-05-03       2019-05-03                  0.00233
#> # ℹ 330 more rows
#> # ℹ abbreviated name: ¹​PROP_AREA_IN_FLOOD_REPORT
#> # ℹ 2 more variables: PROP_POP_IN_FLOOD_REPORT <dbl>,
#> #   POP_CENTROID_IN_FLOOD_REPORT <lgl>
```

[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)’s
`flood_match` argument decides how an interval is matched to a window:

- **`"start"`** (the default) keeps floods that start inside the window:
  the events the storm may have caused. It is the conservative choice
  for attributing flooding to a storm.
- **`"overlap"`** keeps any flood that overlaps the window, including
  one already under way when it opens. It suits studies of compound
  events, such as a storm striking an already flooded region.

## Summary

- Precipitation and floods are linked to storms per unit-storm pair, by
  a radius and a window of local dates.
- Geographic filters bound everything; radii only narrow within them.
- `precip` and `flood` hold each record once: join through `links` and
  take care when aggregating.
- Radii and windows are recorded in the result’s filters and manifest.

## Where to go next

- [`vignette("getting-started")`](https://sparklabnyc.github.io/gtropic/articles/getting-started.md):
  covers a first query with
  [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
  and the data returned.
- [`vignette("filtering")`](https://sparklabnyc.github.io/gtropic/articles/filtering.md):
  details how place, date and storm filters combine in
  [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).
- [`vignette("linkage")`](https://sparklabnyc.github.io/gtropic/articles/linkage.md):
  illustrates design choices analysts must make when linking
  precipitation and flood data to storms, and how to avoid double
  counting.
- [`vignette("plotting")`](https://sparklabnyc.github.io/gtropic/articles/plotting.md):
  demonstrates how to use
  [`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md)
  to construct static and interactive maps.
- [`vignette("versions-and-caching")`](https://sparklabnyc.github.io/gtropic/articles/versions-and-caching.md):
  walks through reproducible data retrieval, dataset versioning, and how
  to manage the download cache.
- [Data
  sources](https://sparklabnyc.github.io/gtropic/articles/data-sources.html)
  and the [plot
  gallery](https://sparklabnyc.github.io/gtropic/articles/plot-gallery.html)
  on the package website.
