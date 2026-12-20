devtools::load_all()
withr::with_dir("vignettes", {
  knitr::knit("vignettes/_quickstart.rmd", "vignettes/quickstart.rmd")
  knitr::knit("vignettes/_helper_functions.rmd", "vignettes/helper_functions.rmd")
})
