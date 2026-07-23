# GIS
# Geospatial basic code from Coffee and Coding DHSC Session

# Shape file can be obtained from the below link
# these are hugh res files so take time to load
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

# load libraries
library(sf)
library(tidyverse)

# read in the shape file

shapefile <- sf::st_read("shapefiles/RGN_DEC_2023_EN_BFC.shp")

# try plotting the shape file
ggplot(shapefile) +
  geom_sf(aes(geometry = geometry))

# create some data
df <- data.frame(
  region = shapefile$RGN23NM,
  avg_cups_tea = sample(1:10, size = 9)
)

# join the data
# this is how you map/match the data
geodata <- shapefile |>
  left_join(df, by = c("RGN23NM" = "region"))

# lets plot the data as a choropleth/heat map
ggplot(geodata) +
  geom_sf(aes(
    geometry = geometry,
    fill = avg_cups_tea
  ))

#let's make it fancier
ggplot(geodata) +
  geom_sf(aes(
    geometry = geometry,
    fill = avg_cups_tea)
    ) +
  coord_sf(datum = NA) + #remove the grid lines
  ggtitle("Map of made-up tea-drinking data (average cups\nper person per day)") +
  theme(axis.title.x  = element_blank(), # remove axis label
        axis.title.y  = element_blank()) + # remove axis label
  scale_fill_gradient2(low = "#0000FF", mid = "white", high = "#ff0000ff", # change the colour scale
                      midpoint = 5, limits = c(0,10)) +
  scale_colour_gradient(
    low = "black", #... and the outlines
    high = "black",
    na.value = "black",
    guide = "none"
  )

#let's look at thesome co-ordinates data
coordinates_data <- read.csv()




