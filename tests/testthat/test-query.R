test_that("URL building works", {

  expect_equal(
    build_url("https://foo", "bar", "baz"),
    "https://foo/bar/baz"
  )

  expect_equal(
    build_url("https://foo", "bar", "baz",
      params = list(a = "one", b = "two")),
    "https://foo/bar/baz?a=one&b=two"
  )
})


test_that("cimis_data returns tidy columns with expected types", {
  skip_on_cran()

  result = cimis_data(
    targets = 170,
    start.date = "2018-09-25",
    end.date = "2018-10-01"
  )

  expect_contains(names(result), c("Date", "Item", "Value", "Qc", "Unit"))
  expect_s3_class(result$Date, "Date")
  expect_type(result$Item, "character")
  expect_type(result$Value, "double")
  expect_type(result$Qc, "character")
  expect_type(result$Unit, "character")
})


test_that("mixed daily and hourly data has an Hour column", {
  skip_on_cran()

  result = cimis_data(
    targets = 170,
    start.date = "2018-09-25",
    end.date = "2018-09-27",
    items = c("hly-soil-tmp", "day-air-tmp-avg")
  )

  expect_contains(
    names(result),
    c("Date", "Item", "Value", "Qc", "Unit", "Hour")
  )
  expect_type(result$Hour, "character")

  daily = result$Item == "DayAirTmpAvg"
  hourly = result$Item == "HlySoilTmp"

  expect_all_true(is.na(result$Hour[daily]))
  expect_all_true(!is.na(result$Hour[hourly]))
})


test_that("cimis_to_datetime combines Date and Hour into Datetime", {
  skip_on_cran()

  data = cimis_data(
    targets = 170,
    start.date = "2018-09-25",
    end.date = "2018-09-27",
    items = c("hly-soil-tmp", "day-air-tmp-avg")
  )
  result = cimis_to_datetime(data)

  expected_names = c(setdiff(names(data), c("Date", "Hour")), "Datetime")
  expect_named(result, expected_names, ignore.order = TRUE)
  expect_s3_class(result$Datetime, "POSIXct")
  expect_equal(nrow(result), nrow(data))

  daily = result$Item == "DayAirTmpAvg"
  expect_true(all(format(result$Datetime[daily], "%H:%M:%S") == "00:00:00"))
})
