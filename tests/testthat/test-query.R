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

test_that("Basic query works", {
  result = basic_query("https://et.water.ca.gov/StationWeb/GetDataByStationNumber?stationNbrs=2,8,127&startDate=2010-01-01&endDate=2010-01-05&isHourly=false&unitOfMeasure=E&dataItems=day-air-tmp-avg,day-air-tmp-max,day-air-tmp-min,day-dew-pnt,day-asce-eto,day-asce-etr,day-precip")
  expect_type(result, "list")

})
