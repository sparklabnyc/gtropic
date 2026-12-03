# Extract metadata from a G-TROPIC result

These accessor functions retrieve provenance, resolved query settings,
and recorded diagnostic information from an object returned by
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md).

`gtropic_manifest()` identifies the source datasets and files used in
the retrieval, including their versions and checksums. Supplying the
manifest to a later
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
call requests those same source files, provided they remain available.

Every file is checked against its published checksum when it is
downloaded and again before a cached copy is used; the manifest records
each checksum and its algorithm (`checksum_type`). The checksums are
published by the same server as the files, and are usually MD5, so they
detect truncated or corrupted transfers and silent changes to a
published file, but they do not prove who published it.

To keep or share a manifest, save it as JSON with
[`gtropic_manifest_write()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md).
A manifest saved with [`saveRDS()`](https://rdrr.io/r/base/readRDS.html)
works too, but [`readRDS()`](https://rdrr.io/r/base/readRDS.html) can
run code hidden in the file, so only read `.rds` files from people you
trust.

`gtropic_filters()` reports the filters as resolved by the package,
including selected ADM2 and storm identifiers, genesis-date bounds,
years represented by the selected storms, the wind radius, and
precipitation and flood window settings. These values support
transparent reporting and quality assurance in downstream analyses.
Resolved storm identifiers are unique `STORM_ID` values, the preferred
keys for reproducible joins and grouping.

`gtropic_diagnostics()` returns diagnostic details retained with the
result. This can include complete values that were abbreviated in a
console warning, such as ADM2 units whose polygon membership varied over
time. It is not a log of every warning that may have been emitted during
retrieval.

`gtropic_availability()` returns structured source update schedules,
known coverage, and the requested time range used for availability
diagnostics.

## Usage

``` r
gtropic_manifest(x)

gtropic_filters(x)

gtropic_diagnostics(x)

gtropic_availability(x)
```

## Arguments

- x:

  A `gtropic_data` object.

## Value

`gtropic_manifest()` returns an object of class `gtropic_manifest`.
`gtropic_filters()` returns a named `gtropic_filters` list of resolved
query settings. List elements retain their complete values; printing
shows a compact preview. `gtropic_diagnostics()` returns a named list of
recorded diagnostics, which is empty when none were retained.
`gtropic_availability()` returns a named list of source availability and
coverage metadata.

## See also

Other retrieval functions:
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md),
[`gtropic_example()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_example.md),
[`gtropic_manifest_write()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)

## Examples

``` r
x <- gtropic_example()
gtropic_manifest(x)
#> 
#> ── gtropic version manifest ────────────────────────────────────────────────────
#> • Server: "example.invalid"
#> • Historical dataset: doi:10.0000/EXAMPLE (version 1.0)
#> • Files recorded: 9
#> • Total size: 43.9 KB
#> • Retrieved: 2026-01-05 12:00:00 UTC
#> • Package version: "0.1.0"
#> 
#> ℹ Pass this object as `manifest` to `gtropic_data()` to
#> reproduce the same retrieval.
gtropic_filters(x)
#> 
#> ── G-TROPIC resolved filters ───────────────────────────────────────────────────
#> • adm2_ids (6 values): ["PLOT.1", "PLOT.2", "PLOT.3", "PLOT.4", "PLOT.5",
#> "PLOT.6"]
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
gtropic_diagnostics(x)
#> list()
names(gtropic_availability(x))
#> [1] "assessed_on"        "requested"          "coverage"          
#> [4] "gtropic"            "ibtracs"            "era5_land"         
#> [7] "groundsource_flood"
```
