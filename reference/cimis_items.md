# CIMIS Data Items

List CIMIS data items.

## Usage

``` r
cimis_items(type = c("Daily", "Hourly"))
```

## Arguments

- type:

  The type of data item, i.e. `"Daily"` or `"Hourly"`.

## Value

a dataframe of data items.

## Examples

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
