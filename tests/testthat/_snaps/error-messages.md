# a transport failure names the request and the server

    Code
      abort_dataverse(simpleError("Could not resolve host: example.invalid"), what = "file listing",
      server = "example.invalid")
    Condition
      Error:
      ! Could not complete file listing against "example.invalid".
      x Could not resolve host: example.invalid
      i Common causes: no network connection; the DOI has moved; the requested dataset version does not exist; or the server is down.
      i Check `getOption('gtropic.server')` and the DOI options (see `?gtropic_options`).

# a checksum mismatch names the file and both checksums

    Code
      verify_checksum(path, strrep("0", 32L), label = "2005.parquet")
    Condition
      Error:
      ! Checksum mismatch for '2005.parquet'.
      x Expected "00000000000000000000000000000000" but the download hashed to "900150983cd24fb0d6963f7d28e17f72".
      i The download was likely truncated. Try again; if it persists the published file may have changed.

# an unmatched filter value suggests the closest names

    Code
      match_values("Example Coastt", c("Example Coast", "Example Bay"), arg = "ADM2_NAME")
    Condition
      Error:
      ! 1 value in `ADM2_NAME` did not match any ADM2 unit.
      x "Example Coastt" - did you mean "Example Coast"?
      i See `gtropic_adm2()` for the full list of valid values.

---

    Code
      abort_empty_intersection(c("WHO_ENTITY", "ADM2_NAME"))
    Condition
      Error:
      ! No ADM2 units satisfy all of the geographic filters supplied.
      x Filters in play: `WHO_ENTITY` and `ADM2_NAME`.
      i Values are combined with OR within an argument and AND across arguments, so these conditions must hold together.
      i Use `gtropic_adm2()` to explore valid combinations.

# an unconfirmed large download states its size

    Code
      apply_guardrail(list(bytes = 1024^3, n_files = 2L, n_cached = 0L))
    Condition
      Error:
      ! This query would download about 1.0 GB across 2 files, above the 0.001 GB confirmation threshold.
      i This session is not interactive, so there is no way to ask you to confirm.
      i Pass `confirm = FALSE` to proceed anyway, or raise the threshold with `options(gtropic.confirm_threshold_gb = 1)`.
      i Narrowing `date_range` or dropping "precip" from `tables` is usually the better fix.

# a rejected manifest says which field is wrong

    Code
      gtropic_data(manifest = bad)
    Condition
      Error in `gtropic_data()`:
      ! `manifest` has an invalid label.
      x Offending value: "../outside.parquet".
      i Manifests made by `gtropic_manifest()` always pass this check; this one may have been edited.

# common argument errors in exported functions read well

    Code
      gtropic_manifest(list())
    Condition
      Error in `gtropic_manifest()`:
      ! `x` must be a <gtropic_data> object returned by `gtropic_data()`.
      x Got an empty list.

---

    Code
      gtropic_data(tables = "wind", quiet = "yes")
    Condition
      Error in `gtropic_data()`:
      ! `quiet` must be a single `TRUE` or `FALSE` value.
      x Got "yes".

---

    Code
      gtropic_data(tables = "winds")
    Condition
      Error in `gtropic_data()`:
      ! Unknown table in `tables`: "winds".
      i Valid values are "wind", "precip", "flood", "pop", "adm2", "codebook", "zero_pairs", "tracks", "geometry", and "storm_metadata".

# argument errors in gtropic_data() come before any request

    Code
      gtropic_data(date_range = 2001:2003, tables = "wind")
    Condition
      Error in `gtropic_data()`:
      ! `date_range` must have one or two elements.
      x Got 3.
      i For example `date_range = 2005`, `date_range = c("2005-08-01", "2005-09-30")` or `date_range = c(2005, 2010)`.

---

    Code
      gtropic_data(date_range = c(2005, 2004), tables = "wind")
    Condition
      Error in `gtropic_data()`:
      ! `date_range` is reversed.
      x Start "2005-01-01" is after end "2004-12-31".
      i Supply the earlier date first.

# an unusable polygon is rejected before any request

    Code
      gtropic_data(polygon = "Example Coast", tables = "wind")
    Condition
      Error in `gtropic_data()`:
      ! `polygon` must be an <sf> or <sfc> object.
      x Got <character>.
      i Read a shapefile or GeoPackage with `sf::st_read()`.

# errors and warnings from assembling a result name gtropic_data()

    Code
      q(ADM2_NAME = "Nowhere", tables = "wind")
    Condition
      Error in `gtropic_data()`:
      ! 1 value in `ADM2_NAME` did not match any ADM2 unit.
      x "Nowhere" - no close match found
      i See `gtropic_adm2()` for the full list of valid values.

---

    Code
      q(date_range = 1990, tables = "wind")
    Condition
      Error in `gtropic_data()`:
      ! No published storm year matches the query.
      i Storm years come from `date_range`, `date_list` and the year in `STORM_NAME`; the collection covers 2001-2003.
      i Run `gtropic_years()` to see what is published.

---

    Code
      res <- q(WHO_ENTITY = "United States", date_range = c("2002-01-01",
        "2003-12-31"), tables = c("wind", "flood"))
    Condition
      Warning in `gtropic_data()`:
      The raw flood data from Groundsource consists of polygons of places named in news reports about flooding, rather than detailed flood maps.
      ! As noted by Groundsource, flood data is both spatially and temporally biased, such that flood events in regions and time periods with more accurate reporting are over-represented while those lacking in news coverage are under-represented.
      i As such, care should be taken when interpreting and utilizing G-TROPIC flood exposure metrics. See `?gtropic_known_limitations`.
      This warning is displayed once per session.

