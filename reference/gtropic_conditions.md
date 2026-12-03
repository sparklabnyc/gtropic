# Conditions signalled by gtropic

Errors and warnings that a script may want to handle carry classes, so
they can be caught with
[`tryCatch()`](https://rdrr.io/r/base/conditions.html) or
[`withCallingHandlers()`](https://rdrr.io/r/base/conditions.html) by
class rather than by matching message text.

### Errors

Each inherits from `gtropic_error` (and then `rlang_error`):

- `gtropic_error_network`: a request to the Dataverse server failed, for
  example because there is no network connection, the DOI or version
  does not exist, or the server is down.

- `gtropic_error_checksum`: a downloaded file does not match the
  checksum published for it.

- `gtropic_error_no_match`: a filter value matches nothing in the
  published metadata, or the filters together select no storm or ADM2
  unit.

- `gtropic_error_download_size`: a query is larger than
  `getOption("gtropic.confirm_threshold_gb")` and was not confirmed, or
  a download was stopped because the server sent more than the file's
  listed size (plus 1 MB or 1 %, whichever is more), or more than 8 GB
  for a file listed without a size.

- `gtropic_error_manifest`: a manifest failed validation before replay.

Other errors, such as an invalid argument value, are ordinary `rlang`
errors.

### Warnings

Each inherits from `gtropic_warning`:

- `gtropic_warning_availability`: the requested period reaches recent
  data that may still lag or change.

- `gtropic_warning_polygon`: ADM2 units moved in or out of a `polygon`
  filter across the years evaluated.

- `gtropic_warning_precip_all_missing`: some ADM2 units have no
  non-missing precipitation values (see
  [gtropic_known_limitations](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md)).

- `gtropic_warning_flood_reports`: the result contains flood rows, which
  record places named in news reports about flooding (see
  [gtropic_known_limitations](https://sparklabnyc.github.io/gtropic/reference/gtropic_known_limitations.md)).
  Shown once per session.

- `gtropic_warning_ambiguous_storm_name` and
  `gtropic_warning_ambiguous_excluded_storm_name`: a `STORM_NAME`
  matches more than one `STORM_ID`.

## Value

This topic documents condition classes; it has no return value.

## See also

[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md),
[`gtropic_diagnostics()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)

## Examples

``` r
# A manifest from elsewhere that fails validation:
bad <- gtropic_manifest(gtropic_example())
bad$files$label[1] <- "../outside.parquet"
tryCatch(
  gtropic_data(manifest = bad),
  gtropic_error_manifest = function(e) "rejected the manifest"
)
#> [1] "rejected the manifest"
```
