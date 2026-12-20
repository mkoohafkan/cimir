devtools::load_all()
withr::with_dir("vignettes", {
  knitr::knit("_quickstart.rmd", "quickstart.rmd")
  knitr::knit("_helper_functions.rmd", "helper_functions.rmd")
})
