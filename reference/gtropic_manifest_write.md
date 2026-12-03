# Save and load a manifest as JSON

`gtropic_manifest_write()` saves the manifest of a result as a JSON
file; `gtropic_manifest_read()` reads one back as a `gtropic_manifest`
that can be passed to `gtropic_data(manifest = )`.

A JSON manifest is plain text. It is the safe way to share a manifest:
reading an `.rds` file with
[`readRDS()`](https://rdrr.io/r/base/readRDS.html) can run code placed
in it by whoever made it, but reading JSON cannot. It is also readable,
and easy to keep in version control next to an analysis.
`gtropic_manifest_read()` checks every field, and then applies the same
validation as a replay, so a file that is not a manifest made by gtropic
is rejected with an error of class `gtropic_error_manifest` (see
[gtropic_conditions](https://sparklabnyc.github.io/gtropic/reference/gtropic_conditions.md)).

## Usage

``` r
gtropic_manifest_write(x, path)

gtropic_manifest_read(path)
```

## Arguments

- x:

  A `gtropic_manifest`, or a `gtropic_data` result whose manifest is
  saved.

- path:

  Path of the JSON file.

## Value

`gtropic_manifest_write()` returns `path`, invisibly.
`gtropic_manifest_read()` returns a `gtropic_manifest`.

## See also

Other retrieval functions:
[`gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_data.md),
[`gtropic_example()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_example.md),
[`gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_manifest.md)

## Examples

``` r
path <- tempfile(fileext = ".json")
gtropic_manifest_write(gtropic_example(), path)
manifest <- gtropic_manifest_read(path)
manifest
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
unlink(path)
```
