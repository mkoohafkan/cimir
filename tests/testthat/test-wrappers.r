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



test_that("cimis_data_by_zipcode (station) works", {
  skip_if_offline(basename(base.url))

  result = cimis_data_by_zipcode(
    zipcode = c(93624, 94503, 95667),
    start.date = "2018-09-25",
    end.date = "2018-10-01",
    type = "station"
  )

  expect_contains(
    names(result),
    c("Date", "ZipCodes", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")

})


test_that("cimis_data_by_zipcode (spatial) works", {
  skip_if_offline(basename(base.url))

  result = cimis_data_by_zipcode(
    zipcode = c(93624, 94503, 95667),
    start.date = "2018-09-25",
    end.date = "2018-10-01",
    type = "spatial"
  )

  expect_contains(
    names(result),
    c("Date", "ZipCodes", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$ZipCodes, "character")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")

})


test_that("cimis_data_by_coordinates works", {
  skip_if_offline(basename(base.url))

  result = cimis_data_by_coordinates(
    coords = rbind(c(34.99, -118.34), c(36.45, -118.16)),
    start.date = "2010-01-01",
    end.date = "2010-01-05"
  )

  expect_contains(
    names(result),
    c("Date", "Coordinate", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$Coordinate, "character")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")

})


test_that("cimis_data_by_address works", {

  skip_if_offline(basename(base.url))

  addresses = c(
    "State Capitol" = "1315 10th Street Sacramento, CA 95814",
    "Graumans Chinese Theatre" = "6925 Hollywood Boulevard, Los Angeles, CA 90028"
  )

  result = cimis_data_by_address(
    address = addresses,
    start.date = "2010-01-01",
    end.date = "2010-01-05"
  )

  expect_contains(
    names(result),
    c("Date", "Address", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$Address, "character")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")

})


test_that("cimis_data_by_address works without address names", {

  skip_if_offline(basename(base.url))

  addresses = c(
    "1315 10th Street Sacramento, CA 95814",
    "6925 Hollywood Boulevard, Los Angeles, CA 90028"
  )

  result = cimis_data_by_address(
    address = addresses,
    start.date = "2010-01-01",
    end.date = "2010-01-05"
  )

  expect_contains(
    names(result),
    c("Date", "Address", "DataItem", "Value", "Qc", "Unit")
  )
  expect_s3_class(result$Date, "Date")
  expect_type(result$Address, "character")
  expect_type(result$DataItem, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")

})

