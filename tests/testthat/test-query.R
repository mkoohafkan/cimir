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

