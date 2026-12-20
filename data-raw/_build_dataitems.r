dataitems = as.data.frame(readr::read_csv("dataitems.csv"))
dataflags = as.data.frame(readr::read_csv("dataflags.csv"))

usethis::use_data(dataitems, dataflags, overwrite = TRUE, internal = TRUE)
