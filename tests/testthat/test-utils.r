test_that("empty station results have the declared schema and types", {
  result = station_to_df(list())

  expect_named(result, c(
    "StationNbr", "Name", "City", "RegionalOffice", "County",
    "ConnectDate", "DisconnectDate", "IsActive", "IsEtoStation",
    "Elevation", "GroundCover", "HmsLatitude", "HmsLongitude",
    "ZipCodes", "SitingDesc"
  ))

  expect_s3_class(result$ConnectDate, "Date")
  expect_s3_class(result$DisconnectDate, "Date")
  expect_type(result$IsActive, "logical")
  expect_type(result$IsEtoStation, "logical")
  expect_equal(nrow(result), 0L)
})


test_that("station_to_df parses station dates and combines zip codes", {
  record = list(
    StationNbr = "170",
    Name = "Example Station",
    City = "Example City",
    RegionalOffice = "Example Office",
    County = "Example County",
    ConnectDate = "01/15/2000",
    DisconnectDate = "",
    IsActive = "True",
    IsEtoStation = "False",
    Elevation = "100",
    GroundCover = "Grass",
    HmsLatitude = "38 / 38",
    HmsLongitude = "-121 / -121",
    ZipCodes = list("95600", "95601"),
    SitingDesc = "Example site"
  )

  result = station_to_df(record)

  expect_named(result, names(record))
  expect_s3_class(result$ConnectDate, "Date")
  expect_s3_class(result$DisconnectDate, "Date")
  expect_equal(result$ConnectDate, as.Date("2000-01-15"))
  expect_true(is.na(result$DisconnectDate))
  expect_identical(result$IsActive, TRUE)
  expect_identical(result$IsEtoStation, FALSE)
  expect_identical(result$ZipCodes, "95600, 95601")
})


test_that("empty record results have the declared schema and types", {
  result = record_to_df(list())

  expect_named(result,
    c("Date", "Hour", "Julian", "Station", "Standard", "ZipCodes",
      "Scope", "Item", "Value", "Qc", "Unit"))

  expect_s3_class(result$Date, "Date")
  expect_type(result$Julian, "integer")
  expect_type(result$Value, "character")
  expect_type(result$Qc, "character")
  expect_equal(nrow(result), 0L)
})


test_that("record_to_df expands item values into tidy rows", {

  record = list(
    Date = "2018-09-25",
    Julian = "268",
    Station = "224",
    Standard = "english",
    ZipCodes = "",
    Scope = "daily",
    DayAirTmpAvg = list(Value = "78.5", Qc = " ", Unit = "(°F)"),
    DayRelHumAvg = list(Value = "15",  Qc = "Y", Unit = "(%)")
  )

  result = record_to_df(record)

  expect_named(result, c(
    "Date", "Julian", "Station", "Standard",
    "ZipCodes", "Scope", "Item", "Value", "Qc", "Unit"
  ))
  expect_s3_class(result$Date, "Date")
  expect_type(result$Julian, "integer")
  expect_identical(result$Date, rep(as.Date("2018-09-25"), 2))
  expect_identical(result$Julian, rep(268L, 2))
  expect_setequal(result$Item, c("DayAirTmpAvg", "DayRelHumAvg"))
  expect_identical(result$Value[result$Item == "DayAirTmpAvg"], "78.5")
  expect_identical(result$Value[result$Item == "DayRelHumAvg"], "15")
})


test_that("cimis_to_datetime combines Date and Hour in CIMIS time", {
  data = tibble::tibble(
    Date = as.Date(c("2018-09-25", "2018-09-25", "2018-09-26")),
    Hour = c("1300", NA_character_, "0000"),
    Item = c("hly-air-tmp", "day-air-tmp-avg", "hly-air-tmp"),
    Value = c(25, 24, 23)
  )

  result = cimis_to_datetime(data)

  expect_named(result, c("Datetime", "Item", "Value"))
  expect_s3_class(result$Datetime, "POSIXct")
  expect_identical(result$Item, data$Item)
  expect_identical(result$Value, data$Value)
  expect_equal(nrow(result), nrow(data))
  expect_identical(
    format(result$Datetime, "%Y-%m-%d %H%M", tz = cimis.tz),
    c("2018-09-25 1300", "2018-09-25 0000", "2018-09-26 0000")
  )
})

test_that("cimis_to_datetime supplies midnight when Hour is absent", {
  data = tibble::tibble(
    Date = as.Date(c("2018-09-25", "2018-09-26")),
    Item = c("day-air-tmp-avg", "day-air-tmp-avg"),
    Value = c(24, 25)
  )

  result = cimis_to_datetime(data)

  expect_named(result, c("Datetime", "Item", "Value"))
  expect_s3_class(result$Datetime, "POSIXct")
  expect_identical(
    format(result$Datetime, "%H%M", tz = cimis.tz),
    c("0000", "0000")
  )
})

test_that("cimis_to_datetime replaces an NA Hour with midnight", {
  data = tibble::tibble(
    Date = as.Date("2018-09-25"),
    Hour = NA_character_,
    Item = "day-air-tmp-avg"
  )

  result = cimis_to_datetime(data)

  expect_named(result, c("Datetime", "Item"))
  expect_identical(
    format(result$Datetime, "%Y-%m-%d %H%M", tz = cimis.tz),
    "2018-09-25 0000"
  )
})

test_that("as_tibble_fix handles empty-list columns", {
  result = as_tibble_fix(list(
    empty = list(),
    value = 1
  ))

  expect_named(result, c("empty", "value"))
  expect_equal(nrow(result), 1L)
  expect_identical(result$value, 1)
})

test_that("date_seq returns one range when the record limit is not reached", {
  result = date_seq(
    "2020-01-01",
    "2020-01-03",
    max.length = 100L,
    multiplier = 1L
  )

  expect_named(result, c("start.date", "end.date"))
  expect_s3_class(result$start.date, "Date")
  expect_s3_class(result$end.date, "Date")
  expect_equal(nrow(result), 1L)
  expect_identical(result$start.date, as.Date("2020-01-01"))
  expect_identical(result$end.date, as.Date("2020-01-03"))
})


test_that("date_seq splits ranges without gaps or overlaps", {
  result = date_seq(
    "2020-01-01",
    "2020-01-10",
    max.length = 4L,
    multiplier = 1L
  )

  expect_named(result, c("start.date", "end.date"))
  expect_gt(nrow(result), 1L)
  expect_equal(result$start.date[[1]], as.Date("2020-01-01"))
  expect_equal(result$end.date[[nrow(result)]], as.Date("2020-01-10"))
  expect_all_true(result$start.date <= result$end.date)
  expect_equal(
    tail(result$start.date, -1),
    head(result$end.date, -1L) + 1L
  )
})


test_that("cimis_split_query returns daily and hourly query ranges", {
  result = cimis_split_query(
    targets = c(149, 170),
    start.date = "2018-01-01",
    end.date = "2018-01-10",
    items = c("day-air-tmp-avg", "hly-air-tmp"),
    max.records = 100L
  )

  expect_named(result, c("start.date", "end.date", "items", "targets"))
  expect_s3_class(result$start.date, "Date")
  expect_s3_class(result$end.date, "Date")
  expect_true(all(result$start.date <= result$end.date))
  expect_true(all(vapply(result$targets, identical, logical(1), c(149, 170))))
  expect_true(all(vapply(result$items, length, integer(1)) > 0L))
  expect_true(all(vapply(
    result$items,
    function(x) all(x %in% c("day-air-tmp-avg", "hly-air-tmp")),
    logical(1)
  )))
})


test_that("cimis_compass_to_degrees maps recognized labels case-insensitively", {
  directions = c("day-wind-nne", "ENE", "day-wind-ese", "SSE",
                  "SSW", "wsw", "Wnw", "nnw")

  expect_equal(
    cimis_compass_to_degrees(directions),
    c(22.5, 67.5, 112.5, 157.5, 202.5, 247.5, 292.5, 337.5)
  )
})


test_that("cimis_compass_to_degrees rejects unrecognized labels", {
  expect_error(
    cimis_compass_to_degrees(c("NNE", "north")),
    'Unrecognized values in arugment "x"'
  )
})


test_that("cimis_degrees_to_compass returns the expected factor labels", {
  result = cimis_degrees_to_compass(c(30, 83, 120, 140, 190, 240, 300, 330))

  expect_s3_class(result, "factor")
  expect_identical(
    as.character(result),
    c("NNE", "ENE", "ESE", "SSE", "SSW", "WSW", "WNW", "NNW")
  )
})


test_that("compass conversions round-trip at the sector midpoints", {
  directions = c("NNE", "ENE", "ESE", "SSE", "SSW", "WSW", "WNW", "NNW")

  result = cimis_degrees_to_compass(
    cimis_compass_to_degrees(directions)
  )

  expect_identical(as.character(result), directions)
})


test_that("cimis_format_location converts HMS coordinates to decimal degrees", {
  data = tibble::tibble(
    HmsLatitude = "38:30:00 N / 38.5",
    HmsLongitude = "121:30:00 W / -121.5",
    StationNbr = "170"
  )

  result = cimis_format_location(data, "DD")

  expect_named(result, c("Latitude", "Longitude", "StationNbr"))
  expect_type(result$Latitude, "double")
  expect_type(result$Longitude, "double")
  expect_equal(result$Latitude, 38.5)
  expect_equal(result$Longitude, -121.5)
  expect_identical(result$StationNbr, "170")
})


test_that("cimis_format_location returns HMS coordinates when requested", {
  data = tibble::tibble(
    HmsLatitude = "38:30:00 N / 38.5",
    HmsLongitude = "-121:30:00 W / -121.5"
  )

  result = cimis_format_location(data, "HMS")

  expect_named(result, c("Latitude", "Longitude"))
  expect_identical(result$Latitude, "38:30:00 N")
  expect_identical(result$Longitude, "121:30:00 W")
})


test_that("cimis_format_location accepts format case-insensitively", {
  data = tibble::tibble(
    HmsLatitude = "38:30:00 N / 38.5",
    HmsLongitude = "121:30:00 W / -121.5"
  )

  result = cimis_format_location(data, "dd")

  expect_named(result, c("Latitude", "Longitude"))
  expect_equal(result$Latitude, 38.5)
  expect_equal(result$Longitude, -121.5)
})


test_that("cimis_format_location rejects unsupported formats", {
  data = tibble::tibble(
    HmsLatitude = "38:30:00 N / 38.5",
    HmsLongitude = "121:30:00 W / -121.5"
  )

  expect_error(cimis_format_location(data, "DMS"))
})
