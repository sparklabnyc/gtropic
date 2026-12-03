# Retrieve tropical cyclone exposure data from G-TROPIC

Retrieves and filters published G-TROPIC data for assessing tropical
cyclone exposures at the second-level administrative unit (ADM2).
Available data include wind exposure, daily precipitation, flood events,
population, administrative-unit characteristics, storm tracks, and storm
metadata.

The function subsets published values; it does not recalculate hazard or
exposure measures. This preserves the definitions and provenance of the
source data for environmental health and epidemiologic analyses.

## Usage

``` r
gtropic_data(
  ADM2_ID = NULL,
  ADM2_NAME = NULL,
  ADM2_GROUP = NULL,
  WHO_ENTITY = NULL,
  WHO_REGION = NULL,
  polygon = NULL,
  reproject = TRUE,
  date_range = NULL,
  date_list = NULL,
  date_format = NULL,
  STORM_ID = NULL,
  STORM_NAME = NULL,
  USA_ATCF_ID = NULL,
  wind_radius_km = 500,
  tables = c("wind", "precip", "flood", "pop", "adm2", "codebook", "zero_pairs",
    "tracks", "geometry", "storm_metadata"),
  precip_days_before = 2,
  precip_days_after = 1,
  precip_radius_km = 500,
  flood_days_before = 2,
  flood_days_after = 1,
  flood_radius_km = 500,
  flood_match = c("start", "overlap"),
  geometry_resolution = c("simplified", "full"),
  make_valid = TRUE,
  version = ":latest",
  manifest = NULL,
  cache = NULL,
  confirm = TRUE,
  quiet = getOption("gtropic.quiet", FALSE),
  offline = FALSE
)
```

## Arguments

- ADM2_ID:

  Optional character vector of published ADM2 identifiers. Matching is
  exact and case-sensitive.

- ADM2_NAME:

  Optional character vector of ADM2 names, matched case-insensitively.

- ADM2_GROUP:

  Optional character vector of published ADM2 groupings, typically
  country or territory codes, matched case-insensitively.

- WHO_ENTITY:

  Optional character vector of WHO entity names, matched
  case-insensitively.

- WHO_REGION:

  Optional character vector of WHO region names or codes, matched
  case-insensitively.

- polygon:

  Optional `sf` or `sfc` study area with a coordinate reference system;
  needs the `sf` package. A unit is selected when its published
  population-weighted centroid lies inside the polygon in at least one
  year the query covers, and units whose membership changes between
  years are reported. Centroids are read from the yearly population file
  of every candidate year (about 2 MB each), so without a date filter a
  polygon query downloads one such file for every published year.

- reproject:

  Logical. If `TRUE` (the default), a `polygon` not already in EPSG:4326
  is transformed before evaluation. If `FALSE`, a non-EPSG:4326 polygon
  produces an error.

- date_range:

  Optional vector of one or two endpoints defining an inclusive period
  of storm genesis dates. A single value is used for both endpoints.
  Cannot be combined with `date_list`.

- date_list:

  Optional vector of complete genesis dates to match exactly. Cannot be
  combined with `date_range`.

- date_format:

  Optional character scalar specifying the order of non-ISO dates, such
  as `"ymd"`, `"mdy"`, or `"dmy"`. When supplied, automatic date-order
  inference is not used.

- STORM_ID:

  Optional character vector of published G-TROPIC storm identifiers.
  Each value uniquely identifies one storm. Matching is exact and
  case-sensitive; this is the preferred storm key.

- STORM_NAME:

  Optional character vector of published convenience labels in
  `Name-YYYY` form, such as `Katrina-2005`, matched case-insensitively.
  Complete values can match multiple `STORM_ID`s, including across
  basins. `YYYY` is the published `SEASON` year and need not be the
  genesis calendar year. Use
  [`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md)
  to inspect matches, then prefer `STORM_ID` for retrieval and
  downstream work. Storm and date filters combine with AND.

- USA_ATCF_ID:

  Optional character vector of US Automated Tropical Cyclone Forecasting
  System identifiers. Matching is exact and case-sensitive.

- wind_radius_km:

  Maximum published storm-track distance (km) for returned wind records;
  default 500. Records at exactly this distance are kept. `Inf` or
  `NULL` removes the bound and also keeps records without a published
  distance. It does not filter the returned `zero_pairs`.

- tables:

  Tables to return; default all of `"wind"`, `"precip"`, `"flood"`,
  `"pop"`, `"adm2"`, `"codebook"`, `"zero_pairs"`, `"tracks"`,
  `"geometry"` and `"storm_metadata"`. A shorter vector downloads less.
  `"geometry"` needs the suggested `sf` package: when `tables` is not
  supplied and `sf` is missing, it is left out with a message.
  `storm_metadata` is added whenever a storm-linked table is requested,
  and a `links` table is always returned. Precipitation and flood also
  need the `zero_pairs` files to build links, which adds to the
  download.

- precip_days_before, precip_days_after:

  Days (whole numbers, 0 or more) before and after the local date of
  closest approach in each precipitation window; defaults 2 and 1.

- precip_radius_km:

  Maximum published storm-track distance (km) for a pair to be linked to
  precipitation; default 500. `Inf` or `NULL` removes the bound.

- flood_days_before, flood_days_after:

  Days (whole numbers, 0 or more) before and after the local date of
  closest approach in each flood window; defaults 2 and 1.

- flood_radius_km:

  Maximum published storm-track distance (km) for a pair to be linked to
  floods; default 500. `Inf` or `NULL` removes the bound.

- flood_match:

  How floods are matched to windows: `"start"` (the default) keeps
  floods that start inside the window; `"overlap"` keeps any flood that
  overlaps it, including one already under way when the window opens.

- geometry_resolution:

  Resolution of boundaries returned when `tables` includes `"geometry"`:
  either `"simplified"` (the default) or `"full"`.

- make_valid:

  Logical; default `TRUE`, which repairs invalid returned ADM2
  geometries with
  [`sf::st_make_valid()`](https://r-spatial.github.io/sf/reference/valid.html).
  Repair can change geometry types, for example from polygon to
  multipolygon. `FALSE` keeps the published geometry exactly and skips
  the check. Recorded in the manifest.

- version:

  Dataset version specification. Use `":latest"` (the default), a single
  version applied to both datasets, or a named character vector such as
  `c(historical = "2.0", current = "3.0")`. A pinned version reads the
  files of that version, and the manifest records their file ids and
  checksums.

- manifest:

  Optional `gtropic_manifest` from
  [`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md).
  When supplied, its recorded source files and canonical resolved query
  are used. Data-shaping arguments cannot also be supplied; only
  `cache`, `confirm`, `quiet`, and `offline` may differ during replay.

- cache:

  Whether downloaded source files may be cached. `NULL` uses
  `getOption("gtropic.cache_enabled")`; `TRUE` or `FALSE` overrides that
  setting for this call.

- confirm:

  Logical; default `TRUE`, which asks before a download larger than
  `getOption("gtropic.confirm_threshold_gb")`. `FALSE` downloads without
  asking.

- quiet:

  Logical. If `TRUE`, progress and informational messages are
  suppressed. Warnings and errors are still reported. Defaults to
  `getOption("gtropic.quiet", FALSE)`, so
  `options(gtropic.quiet = TRUE)` silences every call in a session.

- offline:

  Logical; default `FALSE`. `TRUE` uses only cached files and the saved
  discovery snapshot, makes no request to Dataverse, and reports the
  snapshot's age. Requires an enabled cache.

## Value

An object of class `gtropic_data`, implemented as a named list. It
contains the requested data tables and a `links` tibble with one row per
ADM2-storm pair retained by the union of requested hazard radii (or all
available selected pairs when that union is unbounded). `links` includes
`ADM2_ID`, `STORM_ID`, the published local date and distance at closest
approach, logical `WIND_EXPOSURE` (`TRUE` for nonzero wind exposure),
`WIND_IN_FIELD`, `PRECIP_IN_FIELD` and `FLOOD_IN_FIELD`, and the start
and end of each precipitation and flood window. With a finite requested
hazard radius, `tracks` contains only storms with at least one
qualifying link. `pop` has a `YEAR` column taken from each yearly source
file name.

Tabular elements are tibbles, `codebook` is a nested list, and
`geometry` is an `sf` object. Date-only columns (genesis, local and
closest-approach dates, flood start and end, window bounds) are `Date`
vectors; datetimes with a local UTC offset stay ISO 8601 text, as
published.

The object also stores the source-file manifest, original query,
resolved filters, recorded diagnostics, availability metadata, retrieval
time and package version as attributes. Use
[`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md),
[`gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md),
[`gtropic_diagnostics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
and
[`gtropic_availability()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
to read them.

## Details

### Combining filters

Several values in one filter are combined with OR; different filters are
combined with AND. `WHO_ENTITY = c("United States", "Mexico")` selects
units in either country, whereas
`ADM2_NAME = "San Jose", ADM2_GROUP = "CRI"` requires both. A `polygon`
is combined with the other geographic filters the same way. Identifiers
(`ADM2_ID`, `STORM_ID`, `USA_ATCF_ID`) match exactly; names and
classifications match case-insensitively after whitespace is normalised.
Every value must match a published value, and the filters together must
select something:
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md),
[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md)
and
[`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md)
list the valid and excluded values.

The filter arguments are written in capitals because each is named after
the published column it filters, as that column appears in the returned
tables and the codebook.

### Flood columns

Each `flood` row pairs one place named in a news report about flooding
(from Groundsource) with one ADM2 unit. Three published columns are
renamed to say what they measure, so they differ from the files on
Harvard Dataverse and from the codebook:

- `PROP_AREA_IN_FLOOD_REPORT` (published as `PROP_FLOODED_AREA`): the
  share of the unit's area inside the reported place.

- `PROP_POP_IN_FLOOD_REPORT` (published as `PROP_FLOODED_POP`): the
  share of the unit's population inside the reported place.

- `POP_CENTROID_IN_FLOOD_REPORT` (published as `FLOODED_POP_CENTROID`):
  whether the unit's population-weighted centroid lies inside the
  reported place.

These are not flooded area or population: see
[gtropic_known_limitations](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md).

### Dates

`date_range` and `date_list` select storms by `STORM_GENESIS_DATE_UTC`,
the UTC date of the first best-track observation, not by landfall or by
the date of local exposure (see
[`vignette("filtering", package = "gtropic")`](https://sparklabnyc.github.io/gtropic/articles/filtering.md)).
The endpoints of `date_range` are read as follows:

|                     |                |               |
|---------------------|----------------|---------------|
| Input               | Start endpoint | End endpoint  |
| `"2001"` or `2001`  | `2001-01-01`   | `2001-12-31`  |
| `"2001-03"`         | `2001-03-01`   | `2001-03-31`  |
| `"2001-03-04"`      | unchanged      | unchanged     |
| `Date` or `POSIXct` | calendar date  | calendar date |

Values in `date_list` must be complete dates. Non-ISO dates are read in
one order for all values; when more than one order fits, `ymd` is
preferred, then `mdy`, then `dmy`, with a warning. `date_format` fixes
the order.

### Defaults that shape the result

- `wind_radius_km = 500` keeps wind records for pairs whose published
  `STORM_DIST_KM` is at most 500 km.

- Precipitation and flood records are kept for pairs within
  `precip_radius_km` and `flood_radius_km` (500 km each), in windows
  from 2 days before to 1 day after the local date of closest approach.
  `links` keeps every pair inside the largest requested radius, so it
  can hold pairs beyond the wind radius. Each precipitation or flood
  record appears once, even when it falls in several storms' windows:
  join it to `links` to assign it to storms (see
  [`vignette("linkage", package = "gtropic")`](https://sparklabnyc.github.io/gtropic/articles/linkage.md)).

- A download estimated above `getOption("gtropic.confirm_threshold_gb")`
  (1 GB) needs confirmation; in a non-interactive session it is an error
  unless `confirm = FALSE`.

Each result carries a manifest of the dataset versions, files and
checksums it used. Passing it back as `manifest` retrieves the same
source files and replays the resolved query, including the resolved ADM2
and storm identifiers (see
[`vignette("versions-and-caching", package = "gtropic")`](https://sparklabnyc.github.io/gtropic/articles/versions-and-caching.md)).

## See also

[`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md)
and
[`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md)
to look up filter values,
[`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md)
to map the result,
[gtropic_options](https://sparklabnyc.github.io/gtropic/reference/gtropic_options.md)
for settings.

Other retrieval functions:
[`gtropic_example()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_example.md),
[`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md),
[`gtropic_manifest_write()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)

## Examples

``` r
# A small synthetic result, with the same structure as a real one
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

if (FALSE) { # interactive()
# The queries below download data from Harvard Dataverse.

# All available tables for storms with genesis dates in calendar year 2005
# that were evaluated in Jamaica
jamaica <- gtropic_data(WHO_ENTITY = "Jamaica", date_range = 2005)
jamaica

# Find a storm by its convenience label, then query by its unique STORM_ID
gtropic_storms(STORM_NAME = "Haiyan-2013")
haiyan <- gtropic_data(
  STORM_ID = "2013306N07162",
  date_range = 2013,
  tables = c("wind", "adm2")
)

# Define a seven-day rainfall window and a 300-km storm field for an
# epidemiologic study in the Philippines
philippines <- gtropic_data(
  WHO_ENTITY = "Philippines",
  date_range = c("2015-06-01", "2015-12-31"),
  precip_days_before = 3,
  precip_days_after = 3,
  precip_radius_km = 300,
  tables = c("precip", "pop", "adm2")
)

# Retain source-file provenance for a subsequent retrieval
source_manifest <- gtropic_manifest(philippines)
philippines_retrieved_again <- gtropic_data(manifest = source_manifest)
}
```
