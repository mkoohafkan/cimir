test_that("cimis_flags type selection works", {

  severe = cimis_flags("Severe")
  informative = cimis_flags("informative")

  expect_all_true(severe$Class == "Severe")
  expect_all_true(informative$Class == "Informative")

})
