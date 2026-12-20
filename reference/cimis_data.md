# Query CIMIS Data

Query CIMIS data using the Web API.

## Usage

``` r
cimis_data(
  endpoint,
  targets,
  start.date,
  end.date,
  items,
  prefer = c("WSN", "SCS"),
  measure.unit = c("E", "M")
)
```

## Arguments

- endpoint:

  The REST endpoint to use for the query.

- targets:

  A vector of targets.

- start.date:

  Specifies the start date. The data format is `"yyyy-mm-dd"`.

- end.date:

  Specifies the end date. The data format is `"yyyy-mm-dd"`.

- items:

  a vector of data elements to retrieve. See `data_items()` for a
  complete list of possible data element values.

- prefer:

  choose preferred data provider to satisfy the request ("WSN" or
  "SCS").

- measure.unit:

  The unit of measure may be either `"E"` for English units or `"M"` for
  metric units. The value of this parameter will affect data values in
  the response. For example, designating English units will result in
  temperature values being returned in Fahrenheit rather than Celsius.

## Value

A `tibble` object.
