# GIS
# Geospatial basic code from Coffee and Coding DHSC Session

# Shape file can be obtained from the below link
# https://geoportal.statistics.gov.uk/search?collection=dataset&layout=grid&q=BDY_RGN%3BDEC_2023&sort=Title%7Ctitle%7Casc

# Must have the rstudioapi installed before hand
# Check, install, and load rstudioapi safely
if (!requireNamespace("rstudioapi", quietly = TRUE)) install.packages("rstudioapi")


# Set the directory to the current script location
# File must be saved first for this to work
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))


# installation of sf and tidyverse packages
# sf = simple features for geospatial work
# this will take a long time to install and is not a quick process.
# tidyverse = all "tidy" packages
if (!requireNamespace(c("sf","tidyverse"), quietly = TRUE)) install.packages(c("sf","tidyverse"))

