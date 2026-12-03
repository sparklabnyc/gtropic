# Options used by gtropic

`gtropic` is configured entirely through
[`options()`](https://rdrr.io/r/base/options.html). Setting these is how
you point the package at a different Dataverse installation, or change
how it caches and confirms downloads, without needing a package update.

## Value

These are options, not a function; nothing is returned. This topic
exists for documentation only.

## Details

|  |  |  |
|----|----|----|
| Option | Default | Meaning |
| `gtropic.server` | `"dataverse.harvard.edu"` | Dataverse host name (requests always use HTTPS), optionally with a port. |
| `gtropic.doi_historical` | `"doi:10.7910/DVN/EAVWC3"` | DOI of the historical dataset. |
| `gtropic.doi_current` | `"doi:10.7910/DVN/FZBAKO"` | DOI of the current-year dataset. Used only as a fallback if automatic discovery fails. |
| `gtropic.collection` | `"gtropic"` | Dataverse collection (alias) searched during discovery. |
| `gtropic.cache_enabled` | `TRUE` | Whether downloaded files are kept on disk. |
| `gtropic.cache_dir` | `tools::R_user_dir("gtropic", "cache")` | Where cached files live. |
| `gtropic.cache_max_age_days` | `180` | Cached files downloaded more than this many days ago are removed automatically after a retrieval that adds to the cache. `Inf` keeps them. |
| `gtropic.cache_max_gb` | `10` | Size cap, in gigabytes, for the cache: after a retrieval that adds to it, the least recently downloaded files are removed until it fits. `Inf` disables the cap. |
| `gtropic.confirm_threshold_gb` | `1` | Download size, in gigabytes, above which you are asked to confirm. |
| `gtropic.timeout` | `600` | Seconds to wait for the server. A metadata request that takes longer is abandoned (and retried, see `gtropic.max_tries`), and so is a download that receives no data for this long; a download that keeps receiving data may take longer. `Inf` waits indefinitely. |
| `gtropic.max_tries` | `3` | Maximum attempts per request. Only transient failures are retried: a lost or refused connection, a timeout, and HTTP 408, 429 and 5xx responses. |
| `gtropic.quiet` | `FALSE` | Session-wide default for `quiet`: `TRUE` suppresses progress and informational messages from every call. |
| `gtropic.discovery_ttl` | `600` | Seconds for which a session reuses what it learned about the collection's `":latest"` datasets before asking the server again. A new weekly release is therefore seen within this time. `0` asks on every call; a pinned `version` is looked up once per session. |

Each option is checked when it is read, and an invalid value is an error
that names the option.

A "cache" here means a folder of previously downloaded files on your own
computer. It is enabled by default and uses a standard per-user location
chosen by R. Use
[`gtropic_cache_disable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md)
or `cache = FALSE` on a retrieval to bypass it. See
[`gtropic_cache_enable()`](https://sparklabnyc.github.io/gtropic/reference/gtropic_cache_enable.md)
to persist an enabled or disabled choice across R sessions; a persisted
choice replaces the default of `gtropic.cache_enabled` when the package
is loaded.

## Examples

``` r
# Inspect a setting
getOption("gtropic.server")
#> [1] "dataverse.harvard.edu"

# Change one for a while, then restore it
old <- options(gtropic.confirm_threshold_gb = 2)
getOption("gtropic.confirm_threshold_gb")
#> [1] 2
options(old)
```
