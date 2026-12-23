# run GRIIS_processing script ####
tempR <- tempfile(fileext = ".R")
knitr::purl("./src/get_GRIIS/GRIIS_processing.Rmd", output=tempR)
source(tempR)
unlink(tempR)

print("processing successful")
