# Helper Functions

This document gets illustrates some of the helper functions in `cimir`.

First, simply load the `cimir` library:

``` r

library(cimir)
```

In this vignette, we’ll use some example data from the Markleeville
station (#246). The station metadata can be retrieved with
[`cimis_station()`](https://hydroecology.net/cimir/reference/cimis_station.md):

``` r

station.meta = cimis_station(246)
print(station.meta)
```

[TABLE]

STATION \#:  246  

STATION NAME:  Markleeville  

ETO ZONE:  11  

PREVAILING WINDS:  South  

LOCAL CHARACTER:  The Markleeville Non-ETo CIMIS station is located on
South Tahoe Public Utility District land in eastern California about 5
miles north of the City of Markleeville, the Alpine County Seat.  This
site is east of the Sierra Nevada mountains as Highway 88 (Carson Pass)
leaves the mountain hieghts.  

DESCRIPTION OF STATION SITE: This Non-ETo CIMIS Station is located in a
large unirrigated pasture south of Diamond Valley Road.  The pasture is
below Stevens Lake and within the Carson River watershed.   

NORTH:  

250ft: Pasture  

EAST:  

650ft: Pasture  

SOUTH:  

2400ft: Pasture  

WEST:  

550ft: Pasture  

COMMENTS:  

Future improvements to this site, including irrigation to the
surrounding pasture (300’ in each direction from station equipment) will
provide conditions favorable for an ETo station. This is an impressive
field site with good wind exposure and will be a valuable resource for
the surrounding community.   
\|

Notice that the station latitude and longitude is provided as a text
string, in both Hour Minute Second (HMMS) and Decimal Degree (DD)
format. We can extract one or the other of these formats using
[`cimis_format_location()`](https://hydroecology.net/cimir/reference/cimis_format_location.md):

``` r

station.meta = cimis_format_location(station.meta, "DD")
head(station.meta)
```

[TABLE]

STATION \#:  246  

STATION NAME:  Markleeville  

ETO ZONE:  11  

PREVAILING WINDS:  South  

LOCAL CHARACTER:  The Markleeville Non-ETo CIMIS station is located on
South Tahoe Public Utility District land in eastern California about 5
miles north of the City of Markleeville, the Alpine County Seat.  This
site is east of the Sierra Nevada mountains as Highway 88 (Carson Pass)
leaves the mountain hieghts.  

DESCRIPTION OF STATION SITE: This Non-ETo CIMIS Station is located in a
large unirrigated pasture south of Diamond Valley Road.  The pasture is
below Stevens Lake and within the Carson River watershed.   

NORTH:  

250ft: Pasture  

EAST:  

650ft: Pasture  

SOUTH:  

2400ft: Pasture  

WEST:  

550ft: Pasture  

COMMENTS:  

Future improvements to this site, including irrigation to the
surrounding pasture (300’ in each direction from station equipment) will
provide conditions favorable for an ETo station. This is an impressive
field site with good wind exposure and will be a valuable resource for
the surrounding community.   
\|

Now let’s retrieve some data with
[`cimis_data()`](https://hydroecology.net/cimir/reference/cimis_data.md):

``` r

station.data = cimis_data_by_station(246, "2017-04-01", "2017-04-30",
  c("day-air-tmp-avg", "hly-air-tmp"))
head(station.data)
```

| Name | Type | Owner | Date | Julian | Station | Standard | ZipCodes | Scope | DataItem | Value | Qc | Unit | Hour |
|:---|:---|:---|:---|---:|:---|:---|:---|:---|:---|---:|:---|:---|:---|
| cimis | station | water.ca.gov | 2017-04-01 | 91 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 42.8 |  | (°F) | NA |
| cimis | station | water.ca.gov | 2017-04-02 | 92 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 45.7 |  | (°F) | NA |
| cimis | station | water.ca.gov | 2017-04-03 | 93 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 41.1 |  | (°F) | NA |
| cimis | station | water.ca.gov | 2017-04-04 | 94 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 47.0 |  | (°F) | NA |
| cimis | station | water.ca.gov | 2017-04-05 | 95 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 52.4 |  | (°F) | NA |
| cimis | station | water.ca.gov | 2017-04-06 | 96 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 48.9 |  | (°F) | NA |

Notice that hourly data returns timestamps in two columns “Date” and
“Hour”. Furthermore, since we requested both a daily item and an hourly
item, the daily item records have `NA` values for the “Hour” column. We
can collapse these columns into a single datetime column using
[`cimis_to_datetime()`](https://hydroecology.net/cimir/reference/cimis_to_datetime.md):

``` r

station.data = cimis_to_datetime(station.data)
head(station.data)
```

| Name | Type | Owner | Datetime | Julian | Station | Standard | ZipCodes | Scope | DataItem | Value | Qc | Unit |
|:---|:---|:---|:---|---:|:---|:---|:---|:---|:---|---:|:---|:---|
| cimis | station | water.ca.gov | 2017-04-01 | 91 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 42.8 |  | (°F) |
| cimis | station | water.ca.gov | 2017-04-02 | 92 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 45.7 |  | (°F) |
| cimis | station | water.ca.gov | 2017-04-03 | 93 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 41.1 |  | (°F) |
| cimis | station | water.ca.gov | 2017-04-04 | 94 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 47.0 |  | (°F) |
| cimis | station | water.ca.gov | 2017-04-05 | 95 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 52.4 |  | (°F) |
| cimis | station | water.ca.gov | 2017-04-06 | 96 | 246 | english | 96133, 96120 | daily | DayAirTmpAvg | 48.9 |  | (°F) |

Note that a time of `00:00:00` is used for daily records.

The CIMIS Web API has fairly conservative limitations on the number of
records you can query at once. Large queries can be split automatically
into a series of smaller queries using `cimis_split_queries`:

``` r

queries = cimis_split_query(247, "2017-04-01", "2018-04-30",
  c("day-air-tmp-avg", "hly-air-tmp"))
queries
#> # A tibble: 7 × 4
#>   start.date end.date   items     targets  
#>   <date>     <date>     <list>    <list>   
#> 1 2017-04-01 2018-04-30 <chr [1]> <dbl [1]>
#> 2 2017-04-01 2017-06-04 <chr [1]> <dbl [1]>
#> 3 2017-06-05 2017-08-09 <chr [1]> <dbl [1]>
#> 4 2017-08-10 2017-10-14 <chr [1]> <dbl [1]>
#> 5 2017-10-15 2017-12-18 <chr [1]> <dbl [1]>
#> 6 2017-12-19 2018-02-22 <chr [1]> <dbl [1]>
#> 7 2018-02-23 2018-04-30 <chr [1]> <dbl [1]>
```

The queries can then be run in sequence using
e.g. [`mapply()`](https://rdrr.io/r/base/mapply.html) or
[`purrr::pmap()`](https://purrr.tidyverse.org/reference/pmap.html):

``` r

rbind(purrr::pmap(queries, cimis_data_by_station))
```

Note that the CIMIS API may reject your requests if you submit too many
queries in a short period of time.
