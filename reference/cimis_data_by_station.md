# Get CIMIS Data

Download CIMIS data by station, zipcode, address, or coordinates.

## Usage

``` r
cimis_data_by_station(
  station.number,
  start.date,
  end.date,
  items,
  measure.unit = c("E", "M")
)

cimis_data_by_zipcode(
  zipcode,
  start.date,
  end.date,
  items,
  measure.unit = c("E", "M"),
  type = c("station", "spatial")
)

cimis_data_by_coordinates(
  coords,
  start.date,
  end.date,
  items,
  measure.unit = c("E", "M")
)

cimis_data_by_address(
  address,
  start.date,
  end.date,
  items,
  measure.unit = c("E", "M")
)
```

## Arguments

- station.number:

  A vector of station numbers.

- start.date:

  Specifies the start date. The data format is `"yyyy-mm-dd"`.

- end.date:

  Specifies the end date. The data format is `"yyyy-mm-dd"`.

- items:

  a vector of data elements to retrieve. See `data_items()` for a
  complete list of possible data element values.

- measure.unit:

  The unit of measure may be either `"E"` for English units or `"M"` for
  metric units. The value of this parameter will affect data values in
  the response. For example, designating English units will result in
  temperature values being returned in Fahrenheit rather than Celsius.

- zipcode:

  A vector of zipcodes.

- type:

  The data type to retrieve: station records ("station") or spatial
  estimates ("spatial").

- coords:

  A two-column matrix of latitudes and longitudes.

- address:

  A named vector or list of addresses.

## Value

A `tibble` object.

## Examples

``` r
if(is_key_set()) {
  cimis_data_by_station(station.number = 170, start.date = Sys.Date() - 4,
    end.date = Sys.Date() - 1)
}
```
