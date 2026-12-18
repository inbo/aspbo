library(knitr)
library(magrittr)

# remove existing data ####
file.remove("./data/interim/data_input_checklist_indicators_interim.tsv")
file.remove("data/output/UAT_processing/data_input_checklist_indicators.tsv")


# run step 1 of Trias workflow ####
# modified for aspbo
tempR <- tempfile(fileext = ".R")
knitr::purl("./src/get_GRIIS/01_get_data_input_checklist_indicators.Rmd", output=tempR)
source(tempR)
unlink(tempR)

print("download successful >> initiating processing")

# run GRIIS_processing script ####
tempR <- tempfile(fileext = ".R")
knitr::purl("./src/get_GRIIS/GRIIS_processing.Rmd", output=tempR)
source(tempR)
unlink(tempR)

print("processing successful")

