# Format G-TROPIC objects as text

The lines the corresponding
[`print()`](https://rdrr.io/r/base/print.html) method displays, as a
character vector, for example to include in a log or a report.

## Usage

``` r
# S3 method for class 'gtropic_data'
format(x, ...)

# S3 method for class 'summary.gtropic_data'
format(x, ...)

# S3 method for class 'gtropic_manifest'
format(x, ...)

# S3 method for class 'gtropic_filters'
format(x, ...)
```

## Arguments

- x:

  A `gtropic_data`, `summary.gtropic_data`, `gtropic_manifest` or
  `gtropic_filters` object.

- ...:

  Passed to the [`print()`](https://rdrr.io/r/base/print.html) method.

## Value

A character vector with one element per printed line.

## See also

Other result methods:
[`print.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_data.md),
[`print.gtropic_filters()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_filters.md),
[`print.gtropic_manifest()`](https://sparklabnyc.github.io/gtropic/reference/print.gtropic_manifest.md),
[`summary.gtropic_data()`](https://sparklabnyc.github.io/gtropic/reference/summary.gtropic_data.md)

## Examples

``` r
format(gtropic_manifest(gtropic_example()))
#>  [1] ""                                                                                                                               
#>  [2] "\033[36m──\033[39m \033[1mgtropic version manifest\033[22m \033[36m────────────────────────────────────────────────────\033[39m"
#>  [3] "\033[36m•\033[39m Server: \033[34m\"example.invalid\"\033[39m"                                                                  
#>  [4] "\033[36m•\033[39m Historical dataset: doi:10.0000/EXAMPLE (version 1.0)"                                                        
#>  [5] "\033[36m•\033[39m Files recorded: 9"                                                                                            
#>  [6] "\033[36m•\033[39m Total size: 43.9 KB"                                                                                          
#>  [7] "\033[36m•\033[39m Retrieved: 2026-01-05 12:00:00 UTC"                                                                           
#>  [8] "\033[36m•\033[39m Package version: \033[34m\"0.1.0\"\033[39m"                                                                   
#>  [9] ""                                                                                                                               
#> [10] "\033[36mℹ\033[39m Pass this object as `manifest` to `gtropic_data()` to"                                                        
#> [11] "reproduce the same retrieval."                                                                                                  
```
