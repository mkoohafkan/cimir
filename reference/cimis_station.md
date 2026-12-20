# Query CIMIS Station Metadata

Query CIMIS station metadata.

## Usage

``` r
cimis_station(station)

cimis_zipcode(zipcode, type = c("station", "spatial"))
```

## Arguments

- station:

  The station ID. If missing, metadata for all stations is returned.

- zipcode:

  The zip code. If missing, metadata for all stations is returned.

- type:

  The data type to retrieve: station records ("station") or spatial
  estimates ("spatial").

## Value

A `tibble` object.

## Examples

``` r
if(is_key_set()) {
  cimis_station()
  cimis_zipcode()
  cimis_zipcode(type = "spatial")
}
```
