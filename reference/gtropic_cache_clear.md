# Delete all cached G-TROPIC files

Removes all downloaded file content from the configured cache and clears
its index. This operation does not change whether caching is enabled.

## Usage

``` r
gtropic_cache_clear(confirm = TRUE)
```

## Arguments

- confirm:

  Logical. If `TRUE` (the default), confirmation is requested before
  deletion in an interactive R session. No prompt is issued in a
  non-interactive session. Set to `FALSE` to proceed without prompting.

## Value

Invisibly, the number of cached files selected for removal. Returns `0`
if the cache is empty or interactive confirmation is declined.

## See also

Other cache functions:
[`gtropic_cache_dir()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_dir.md),
[`gtropic_cache_enable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md),
[`gtropic_cache_list()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_list.md),
[`gtropic_cache_prune()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_prune.md)

## Examples

``` r
gtropic_cache_enable()
gtropic_cache_clear(confirm = FALSE)
#> ℹ Cache is already empty.
```
