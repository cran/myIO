## ----setup, include = FALSE---------------------------------------------------
# Widgets are not evaluated here so the built vignette stays small; run the
# chunks in R to see the charts.
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", eval = FALSE)
library(myIO)

## ----read, eval = FALSE-------------------------------------------------------
# walk <- read_mydar_walk("path/to/walk", max_points = 20000)
# walk

## ----walk, eval = TRUE--------------------------------------------------------
walk <- mydar_iphone_walk
walk

## ----line, eval = TRUE--------------------------------------------------------
ym <- mean(range(walk$track$y))
line <- list(from = c(0, ym), to = c(22, ym))

## ----cloud--------------------------------------------------------------------
# mydar_cloud_view(walk, points = mydar_iphone_cloud(), profile = line)

## ----terrain------------------------------------------------------------------
# mydar_terrain_view(walk, azimuth = 315, altitude = 45)

## ----raster-generic-----------------------------------------------------------
# grid <- expand.grid(x = seq(0, 5, by = 0.1), y = seq(0, 3, by = 0.1))
# grid$value <- sin(grid$x) * cos(grid$y)
# myIO() |>
#   addIoLayer(type = "raster", label = "value", data = grid,
#              mapping = list(x_var = "x", y_var = "y", value = "value"),
#              options = list(palette = "cividis"))

## ----profile------------------------------------------------------------------
# mydar_profile_view(walk, from = line$from, to = line$to, width = 0.5)

## ----profile-table, eval = TRUE-----------------------------------------------
head(mydar_profile(walk, from = line$from, to = line$to))

## ----qa-----------------------------------------------------------------------
# mydar_trajectory_view(walk)
# mydar_gps_view(walk)
# mydar_sigma_view(walk)
# mydar_accuracy_view(walk)

## ----dashboard----------------------------------------------------------------
# mydar_dashboard(walk, points = mydar_iphone_cloud())

