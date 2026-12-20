# Quick Start

This document gets you up and running with `cimir`, an R interface to
the [California Irrigiation Management Information
System](https://cimis.water.ca.gov/) (CIMIS) [Web
API](http://et.water.ca.gov/Home/Index). In order to use this package,
you will need to [create a CIMIS
account](https://cimis.water.ca.gov/Auth/Register.aspx) and [request a
web services AppKey](http://et.water.ca.gov/Home/Register/).

First, simply load the `cimir` library:

``` r

library(cimir)
```

If you want `cimir` to automatically use an existing AppKey when you
attach the library, you can either set the option `cimir.appkey` in your
`.Rprofile` or create an environment variable `CIMIS_APPKEY`. To set an
AppKey for a single session, use
[`set_key()`](https://hydroecology.net/cimir/reference/set_key.md):

``` r

set_key("YOUR-APP-KEY-HERE")
```

There are two types of CIMIS queries: station data queries and weather
data queries. Station data queries return metadata on stations, while
weather data queries return environmental monitoring data. For a list of
possible weather data items, use the function
[`cimis_items()`](https://hydroecology.net/cimir/reference/cimis_items.md):

``` r

cimis_items()
#>                         Name        Data Item  Class Data Provider Support
#> 1    Average Air Temperature  day-air-tmp-avg  Daily                   WSN
#> 2    Maximum Air Temperature  day-air-tmp-max  Daily                   WSN
#> 3    Minimum Air Temperature  day-air-tmp-min  Daily                   WSN
#> 4                  Dew Point      day-dew-pnt  Daily                   WSN
#> 5                   ASCE ETo     day-asce-eto  Daily             WSN & SCS
#> 6                   ASCE ETr     day-asce-etr  Daily                   WSN
#> 7              Precipitation       day-precip  Daily                   WSN
#> 8  Average Relative Humidity  day-rel-hum-avg  Daily                   WSN
#> 9  Maximum Relative Humidity  day-rel-hum-max  Daily                   WSN
#> 10 Minimum Relative Humidity  day-rel-hum-min  Daily                   WSN
#> 11  Average Soil Temperature day-soil-tmp-avg  Daily                   WSN
#> 12  Maximum Soil Temperature day-soil-tmp-max  Daily                   WSN
#> 13  Minimum Soil Temperature day-soil-tmp-min  Daily                   WSN
#> 14   Average Solar Radiation  day-sol-rad-avg  Daily             WSN & SCS
#> 15       Net Solar Radiation  day-sol-rad-net  Daily                   WSN
#> 16    Minimum Vapor Pressure day-vap-pres-min  Daily                   WSN
#> 17    Maximum Vapor Pressure day-vap-pres-max  Daily                   WSN
#> 18    Average Vapor Pressure day-vap-pres-avg  Daily                   WSN
#> 19      Wind East-North-East     day-wind-ene  Daily                   WSN
#> 20     Wind South-South-East     day-wind-sse  Daily                   WSN
#> 21      Wind East-South-East     day-wind-ese  Daily                   WSN
#> 22     Wind North-North-East     day-wind-nne  Daily                   WSN
#> 23     Wind North-North-West     day-wind-nnw  Daily                   WSN
#> 24                  Wind Run     day-wind-run  Daily                   WSN
#> 25        Average Wind Speed day-wind-spd-avg  Daily                   WSN
#> 26     Wind South-South-West     day-wind-ssw  Daily                   WSN
#> 27      Wind West-North-West     day-wind-wnw  Daily                   WSN
#> 28      Wind West-South-West     day-wind-wsw  Daily                   WSN
#> 29           Air Temperature      hly-air-tmp Hourly                   WSN
#> 30                 Dew Point      hly-dew-pnt Hourly                   WSN
#> 31             Net Radiation      hly-net-rad Hourly                   WSN
#> 32                  ASCE ETo     hly-asce-eto Hourly                   WSN
#> 33                  ASCE ETr     hly-asce-etr Hourly                   WSN
#> 34             Precipitation       hly-precip Hourly                   WSN
#> 35         Relative Humidity      hly-rel-hum Hourly                   WSN
#> 36            Resultant Wind     hly-res-wind Hourly                   WSN
#> 37          Soil Temperature     hly-soil-tmp Hourly                   WSN
#> 38           Solar Radiation      hly-sol-rad Hourly                   WSN
#> 39            Vapor Pressure     hly-vap-pres Hourly                   WSN
#> 40            Wind Direction     hly-wind-dir Hourly                   WSN
#> 41                Wind Speed     hly-wind-spd Hourly                   WSN
```

To get a list of station IDs, use
[`cimis_station()`](https://hydroecology.net/cimir/reference/cimis_station.md):

``` r

cimis_station()
#> # A tibble: 276 × 15
#>    StationNbr Name        City  RegionalOffice County ConnectDate DisconnectDate
#>    <chr>      <chr>       <chr> <chr>          <chr>  <date>      <date>        
#>  1 1          Fresno/F.S… Fres… South Central… Fresno 1982-06-07  1988-09-25    
#>  2 2          FivePoints  Five… South Central… Fresno 1982-06-07  2050-12-31    
#>  3 3          Beach /San… Wats… South Central… Santa… 1982-05-30  1986-08-25    
#>  4 4          Webb /Sant… Wats… South Central… Santa… 1982-05-30  1988-04-29    
#>  5 5          Shafter     Shaf… South Central… Kern   1982-06-01  2050-12-31    
#>  6 6          Davis       Davis North Central… Yolo   1982-07-17  2050-12-31    
#>  7 7          Firebaugh/… Fire… South Central… Fresno 1982-09-22  2050-12-31    
#>  8 8          Gerber      Gerb… Northern Regi… Tehama 1982-09-22  2014-08-14    
#>  9 9          Lamont      LaMo… South Central… Kern   1982-09-29  1989-04-10    
#> 10 10         Bakersfiel… Mett… South Central… Kern   1982-10-01  1986-04-16    
#> # ℹ 266 more rows
#> # ℹ 8 more variables: IsActive <lgl>, IsEtoStation <lgl>, Elevation <chr>,
#> #   GroundCover <chr>, HmsLatitude <chr>, HmsLongitude <chr>, ZipCodes <chr>,
#> #   SitingDesc <chr>
```

To get metadata for a subset of stations, simply pass a vector of
station IDs. You can also query metadata for stations associated with a
particular zipcode (or spatial zipcode) via
[`cimis_zipcode()`](https://hydroecology.net/cimir/reference/cimis_station.md):

``` r

cimis_zipcode()
#> # A tibble: 1,526 × 5
#>    StationNbr ZipCode ConnectDate DisconnectDate IsActive
#>         <int> <chr>   <date>      <date>         <lgl>   
#>  1         99 90401   1992-12-11  2050-05-08     TRUE    
#>  2         99 90402   1992-12-11  2050-05-08     TRUE    
#>  3         99 90403   1992-12-11  2050-05-08     TRUE    
#>  4         99 90404   1992-12-11  2050-05-08     TRUE    
#>  5         99 90405   1992-12-11  2050-05-08     TRUE    
#>  6         99 90406   1992-12-11  2050-05-08     TRUE    
#>  7         99 90407   1992-12-11  2050-05-08     TRUE    
#>  8         99 90408   1992-12-11  2050-05-08     TRUE    
#>  9         99 90409   1992-12-11  2050-05-08     TRUE    
#> 10         99 90410   1992-12-11  2050-05-08     TRUE    
#> # ℹ 1,516 more rows
cimis_zipcode(type = "spatial")
#> # A tibble: 1,715 × 4
#>    ZipCode ConnectDate DisconnectDate IsActive
#>    <chr>   <date>      <date>         <lgl>   
#>  1 85328   2003-02-20  2030-12-31     TRUE    
#>  2 85334   2003-02-20  2030-12-31     TRUE    
#>  3 85344   2003-02-20  2030-12-31     TRUE    
#>  4 85364   2003-02-20  2030-12-31     TRUE    
#>  5 85365   2003-02-20  2030-12-31     TRUE    
#>  6 86440   2003-02-20  2030-12-31     TRUE    
#>  7 89003   2003-02-20  2030-12-31     TRUE    
#>  8 89010   2003-02-20  2030-12-31     TRUE    
#>  9 89013   2003-02-20  2030-12-31     TRUE    
#> 10 89019   2003-02-20  2030-12-31     TRUE    
#> # ℹ 1,705 more rows
```

Once the stations or regions of interest are identified, you can
retrieve weather data. Weather data can be retrieved from either the
CIMIS Weather Station Network or the Spatial CIMIS System. The Weather
Station Network supports all daily and hourly data items from more than
140 active stations throughout California. The Spatial CIMIS System
provides daily statewide evapotranspiration (ETo) and Solar Radiation
(Rs) data items at a 2-km resolution.

To retrieve weather data by station, use the function
[`cimis_data_by_station()`](https://hydroecology.net/cimir/reference/cimis_data_by_station.md).

``` r

cimis_data_by_station(station.number = 170, start.date = "2018-09-25", end.date = "2018-10-01")
#> # A tibble: 98 × 13
#>    Name  Type   Owner Date       Julian Station Standard ZipCodes Scope DataItem
#>    <chr> <chr>  <chr> <date>      <int> <chr>   <chr>    <chr>    <chr> <chr>   
#>  1 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayAirT…
#>  2 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayAirT…
#>  3 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayAirT…
#>  4 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayDewP…
#>  5 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayAsce…
#>  6 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayPrec…
#>  7 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayRelH…
#>  8 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayRelH…
#>  9 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DayRelH…
#> 10 cimis stati… wate… 2018-09-25    268 170     english  94529, … daily DaySoil…
#> # ℹ 88 more rows
#> # ℹ 3 more variables: Value <dbl>, Qc <chr>, Unit <chr>
```

You can also retrieve weather data for all stations within a zip code
via the function `cimis_data_by_zipcode(type = "station")`.

``` r

cimis_data_by_zipcode(zipcode = 95401, start.date = "2018-09-25", end.date = "2018-10-01",
  type = "station")
#> # A tibble: 196 × 13
#>    Name  Type   Owner Date       Julian Station Standard ZipCodes Scope DataItem
#>    <chr> <chr>  <chr> <date>      <int> <chr>   <chr>    <chr>    <chr> <chr>   
#>  1 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayAirT…
#>  2 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayAirT…
#>  3 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayAirT…
#>  4 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayDewP…
#>  5 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayAsce…
#>  6 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayPrec…
#>  7 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayRelH…
#>  8 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayRelH…
#>  9 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DayRelH…
#> 10 cimis stati… wate… 2018-09-25    268 83      english  95409, … daily DaySoil…
#> # ℹ 186 more rows
#> # ℹ 3 more variables: Value <dbl>, Qc <chr>, Unit <chr>
```

The data are returned in tidy format, i.e. the `"Value"` column displays
the recorded value for the data item specified in the `"Item"` column.
The CIMIS Web API returns a predefined set of data items by default, but
custom item sets can also be passed to
[`cimis_data_by_station()`](https://hydroecology.net/cimir/reference/cimis_data_by_station.md).
Data queries also support zipcodes, spatial coordinates (latitude and
longitude, in decimal degrees) and street addresses, as well as
additional options for data units and data providers. See
[`?cimis_data_by_station`](https://hydroecology.net/cimir/reference/cimis_data_by_station.md)
and the [CIMIS Web API documentation](http://et.water.ca.gov/Rest/Index)
for more information.

When hourly data is retrieved, an additional column `"Hour"` is
returned. If both hourly and daily data items are requested, the
`"Hour"` column will be filled with `NA` values for the daily data
items. The
[`cimis_to_datetime()`](https://hydroecology.net/cimir/reference/cimis_to_datetime.md)
function provides a quick way to combine the columns `"Date"` and
`"Hour"` to a single `"Datetime"` column. Note that when mixed daily and
hourly data is present in the dataframe, the daily values are assumed to
correspond to midnight (00:00).

``` r

cimis_to_datetime(cimis_data_by_station(station.number = 170, start.date = "2018-09-25",
  end.date = "2018-09-27", items = c("hly-soil-tmp", "day-air-tmp-avg")))
#> # A tibble: 75 × 13
#>    Name  Type   Owner Datetime            Julian Station Standard ZipCodes Scope
#>    <chr> <chr>  <chr> <dttm>               <int> <chr>   <chr>    <chr>    <chr>
#>  1 cimis stati… wate… 2018-09-25 00:00:00    268 170     english  94529, … daily
#>  2 cimis stati… wate… 2018-09-26 00:00:00    269 170     english  94529, … daily
#>  3 cimis stati… wate… 2018-09-27 00:00:00    270 170     english  94529, … daily
#>  4 cimis stati… wate… 2018-09-25 01:00:00    268 170     english  94529, … hour…
#>  5 cimis stati… wate… 2018-09-25 02:00:00    268 170     english  94529, … hour…
#>  6 cimis stati… wate… 2018-09-25 03:00:00    268 170     english  94529, … hour…
#>  7 cimis stati… wate… 2018-09-25 04:00:00    268 170     english  94529, … hour…
#>  8 cimis stati… wate… 2018-09-25 05:00:00    268 170     english  94529, … hour…
#>  9 cimis stati… wate… 2018-09-25 06:00:00    268 170     english  94529, … hour…
#> 10 cimis stati… wate… 2018-09-25 07:00:00    268 170     english  94529, … hour…
#> # ℹ 65 more rows
#> # ℹ 4 more variables: DataItem <chr>, Value <dbl>, Qc <chr>, Unit <chr>
```

CIMIS data sometimes includes quality control flags in the `Qc` column
that indicate potential issues with returned data. Descriptions of these
flags can be retrieved
[`cimis_flags()`](https://hydroecology.net/cimir/reference/cimis_flags.md):

``` r

cimis_flags()
#>    Flag       Class  Period
#> 1     I      Severe Current
#> 2     M      Severe Current
#> 3     S      Severe Current
#> 4     A Informative Current
#> 5     E Informative Current
#> 6     T Informative Current
#> 7     H Informative Current
#> 8     J Informative Current
#> 9     K Informative Current
#> 10    L Informative Current
#> 11    N Informative Current
#> 12    P Informative Current
#> 13    Q Informative Current
#> 14    R Informative Current
#> 15    Y Informative Current
#>                                                                                                                                              Description
#> 1                                                                                                                      Data value has no meaning/ignore.
#> 2                                                                                                                                               Missing.
#> 3                                                                                           Sensor is not in service or data is out of sensor threshold.
#> 4                                                                                                                                    Historical average.
#> 5                                                                                Historical average of one of the sensors used to calculate a parameter.
#> 6                                                                                Historical average of one of the sensors used to calculate a parameter.
#> 7  Daily data value flagged when corresponding hourly data is flagged M, Q, and S. This flag is not set when the corresponding hourly data is flagged N.
#> 8                                                                                           Monthly data value flagged when some daily data are missing.
#> 9                                                                                         Monthly data value flagged when daily data values are flagged.
#> 10                                                                     Monthly data value flagged when some daily data are missing and some are flagged.
#> 11                                                                                                          Data value is not collected by this station.
#> 12                                                                                                                                 Quality test pending.
#> 13       All quality control could not be performed because a comparison sensor is severe. This flag is not set when the comparison sensor is flagged N.
#> 14                                                                                                                 Data is far out of historical limits.
#> 15                                                                                                          Data is moderately out of historical limits.
```

Note that quality control flag designations were changed in 1993. For
more information, see the [CIMIS Data Overview - Quality
Control](https://cimis.water.ca.gov/Resources.aspx). web page.

Spatial CIMIS System data can be retrieved by zip code, coordinates, or
street address using the functions
`cimis_data_by_zipcode(type = "spatial")`,
[`cimis_data_by_coordinates()`](https://hydroecology.net/cimir/reference/cimis_data_by_station.md),
or
[`cimis_data_by_address()`](https://hydroecology.net/cimir/reference/cimis_data_by_station.md).

``` r

cimis_data_by_zipcode(zipcode = 95401, start.date = "2018-09-25", end.date = "2018-10-01",
  type = "spatial")

# supply a two-column matrix of coordinates (latitude, longitude)
cimis_data_by_coordinates(coords = matrix(c(34.99, -118.34), ncol = 2),
  start.date = "2010-01-01", end.date = "2010-01-05")

# supply an address as an (optionally named) list or vector
cimis_data_by_address(
  address = c("State Capitol" = "1315 10th Street Sacramento, CA 95814"),
  start.date = "2010-01-01",
  end.date = "2010-01-05"
)
```

Zip code requests are unique because both the Weather Station Network
and the Spatial CIMIS Network may qualify to satisfy the request.
