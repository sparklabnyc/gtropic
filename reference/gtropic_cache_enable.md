# Enable or disable caching

`gtropic_cache_enable()` enables storage of downloaded G-TROPIC source
files for reuse. `gtropic_cache_disable()` stops using the cache for
subsequent retrievals but leaves existing files unchanged.

## Usage

``` r
gtropic_cache_enable(dir = NULL, persist = FALSE)

gtropic_cache_disable(persist = FALSE)
```

## Arguments

- dir:

  Optional path for the cache. If `NULL`, the current value returned by
  [`gtropic_cache_dir()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_dir.md)
  is used. A custom location may be useful when exposure files must be
  stored on a larger disk.

- persist:

  Logical. Should this enabled or disabled state be used in future R
  sessions? Defaults to `FALSE`, so the change affects only the current
  session.

## Value

Invisibly, a character scalar containing the cache directory path.

## Details

Caching is enabled by default for each R session. These functions change
the `gtropic.cache_enabled` option for the current session. Set
`persist = TRUE` to use the same choice in future sessions; this writes
the setting under `tools::R_user_dir("gtropic", "config")`. The package
never edits `.Rprofile`. Enabling creates the cache directory if needed;
disabling does not delete cached files. Use
[`gtropic_cache_clear()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_clear.md)
to delete them.

The first time in a session that a file is cached, a message says where.
The cache is managed automatically: after each retrieval that adds to
it, files downloaded more than `getOption("gtropic.cache_max_age_days")`
(180) days ago, files superseded by a newer dataset version retrieved
with `version = ":latest"`, and then the least recently downloaded files
beyond `getOption("gtropic.cache_max_gb")` (10) gigabytes are removed.
Files used by that retrieval are never removed. Set either option to
`Inf` to switch its rule off; see
[gtropic_options](https://sparklabnyc.github.io/gtropic/reference/gtropic_options.md).

## See also

Other cache functions:
[`gtropic_cache_clear()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_clear.md),
[`gtropic_cache_dir()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_dir.md),
[`gtropic_cache_list()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_list.md),
[`gtropic_cache_prune()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_prune.md)

## Examples

``` r
# Stop caching for the rest of this session, then start again
gtropic_cache_disable()
gtropic_cache_enable()

if (FALSE) { # \dontrun{
# Not run: persist = TRUE writes the choice to your configuration directory
gtropic_cache_disable(persist = TRUE)
} # }
```
