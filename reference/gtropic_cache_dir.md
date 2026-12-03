# Locate the G-TROPIC cache

Returns the directory used to store downloaded G-TROPIC source files.
Reusing these files can reduce data transfer and retrieval time for
repeated or overlapping analyses.

## Usage

``` r
gtropic_cache_dir()
```

## Value

A character scalar containing the cache directory path.

## Details

Unless changed through `options(gtropic.cache_dir = ...)` or
[`gtropic_cache_enable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md),
the path is `tools::R_user_dir("gtropic", "cache")`. Calling this
function reports the path but does not create it.

## See also

Other cache functions:
[`gtropic_cache_clear()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_clear.md),
[`gtropic_cache_enable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md),
[`gtropic_cache_list()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_list.md),
[`gtropic_cache_prune()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_prune.md)

## Examples

``` r
gtropic_cache_dir()
#> [1] "/home/runner/.cache/R/gtropic"
```
