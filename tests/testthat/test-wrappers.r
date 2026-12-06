test_that("cimis_data_by_station returns tidy columns with expected types", {
  skip_if_offline(basename(base.url))

  result = cimis_data_by_station(
    station.number = 170,
    start.date = "2018-09-25",
    end.date = "2018-10-01"
  )

  expect_contains(
    names(result),
    c("Date", "Station", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")
  expect_all_equal(result$Station, "170")
})


test_that("mixed daily and hourly data has an Hour column", {
  skip_if_offline(basename(base.url))

  result = cimis_data_by_station(
    station.number = 170,
    start.date = "2018-09-25",
    end.date = "2018-09-27",
    items = c("hly-soil-tmp", "day-air-tmp-avg")
  )

  expect_contains(
    names(result),
    c("Date", "Station", "DataItem", "Value", "Qc", "Unit", "Hour")
  )
  expect_type(result$Hour, "character")

  daily = result$DataItem == "DayAirTmpAvg"
  hourly = result$DataItem == "HlySoilTmp"

  expect_all_true(is.na(result$Hour[daily]))
  expect_all_true(!is.na(result$Hour[hourly]))
})



##  targets = list(
##    "State Capitol" = "1315 10th Street Sacramento, CA 95814",
##    "Grauman's Chinese Theatre" = "6925 Hollywood Boulevard, Los Angeles, CA 90028"
##  )
