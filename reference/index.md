# Package index

## Retrieval

The cornerstone data retrieval function and its associated helpers
accessing query metadata.

- [`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md)
  : Retrieve tropical cyclone exposure data from G-TROPIC
- [`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
  [`gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
  [`gtropic_diagnostics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
  [`gtropic_availability()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)
  : Extract metadata from a G-TROPIC result
- [`print(`*`<gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_data.md)
  : Print a G-TROPIC data result
- [`print(`*`<gtropic_filters>`*`)`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_filters.md)
  : Print resolved G-TROPIC filters
- [`summary(`*`<gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)
  [`print(`*`<summary.gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)
  : Summarize a G-TROPIC data result
- [`print(`*`<gtropic_manifest>`*`)`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_manifest.md)
  : Print a G-TROPIC version manifest
- [`gtropic_manifest_write()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)
  [`gtropic_manifest_read()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest_write.md)
  : Save and load a manifest as JSON
- [`format(`*`<gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md)
  [`format(`*`<summary.gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md)
  [`format(`*`<gtropic_manifest>`*`)`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md)
  [`format(`*`<gtropic_filters>`*`)`](https://sparklabnyc.github.io/gtropic/reference/format.gtropic_data.md)
  : Format G-TROPIC objects as text
- [`gtropic_example()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_example.md)
  : Example G-TROPIC result

## Discovery

Functions to explore the available administrative units, storms, years
and column definitions.

- [`gtropic_adm2()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_adm2.md)
  : List available second-level administrative units
- [`gtropic_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_storms.md)
  : List available tropical cyclones
- [`gtropic_excluded_storms()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_excluded_storms.md)
  : List excluded tropical cyclones
- [`gtropic_metrics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_metrics.md)
  : List G-TROPIC exposure metrics
- [`gtropic_years()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_years.md)
  : Report the temporal coverage of G-TROPIC
- [`gtropic_codebook()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_codebook.md)
  : Retrieve the G-TROPIC data codebook

## Cache

Optional storage of downloaded files between R sessions.

- [`gtropic_cache_dir()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_dir.md)
  : Locate the G-TROPIC cache
- [`gtropic_cache_enable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md)
  [`gtropic_cache_disable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md)
  : Enable or disable caching
- [`gtropic_cache_list()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_list.md)
  [`gtropic_cache_size()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_list.md)
  : Inspect cached G-TROPIC files
- [`gtropic_cache_clear()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_clear.md)
  : Delete all cached G-TROPIC files
- [`gtropic_cache_prune()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_prune.md)
  : Prune cached G-TROPIC files by size or age

## Plotting

Publication-ready static and interactive visualizations of locally
available G-TROPIC tables.

- [`gtropic_plot()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_plot.md)
  : Plot G-TROPIC data as static or interactive maps
- [`plot(`*`<gtropic_data>`*`)`](https://sparklabnyc.github.io/gtropic/reference/plot.gtropic_data.md)
  : Plot a G-TROPIC retrieval result
- [`gtropic_saffir_simpson()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_saffir_simpson.md)
  : Saffir-Simpson tropical-cyclone wind categories
- [`theme_gtropic()`](https://sparklabnyc.github.io/gtropic/reference/theme_gtropic.md)
  : Publication defaults for G-TROPIC plots
- [`scale_fill_gtropic_c()`](https://sparklabnyc.github.io/gtropic/reference/scale_fill_gtropic_c.md)
  [`scale_fill_gtropic_d()`](https://sparklabnyc.github.io/gtropic/reference/scale_fill_gtropic_c.md)
  : Color-blind-safe fill scales for G-TROPIC plots
- [`gtropic_basemap()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_basemap.md)
  : Natural Earth basemaps cached for the current R session
- [`gtropic_save()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_save.md)
  : Save a plot or interactive widget

## Configuration

Options controlling the server, dataset identifiers, timeouts and the
large query download guardrail, and the classes of the errors and
warnings gtropic signals.

- [`gtropic_options`](https://sparklabnyc.github.io/gtropic/reference/gtropic_options.md)
  : Options used by gtropic
- [`gtropic_conditions`](https://sparklabnyc.github.io/gtropic/reference/gtropic_conditions.md)
  : Conditions signalled by gtropic

## Data notes

Known limitations in the published G-TROPIC source data.

- [`gtropic_known_limitations`](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md)
  : Known G-TROPIC data limitations
