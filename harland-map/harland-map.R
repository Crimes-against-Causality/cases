## Shared helpers for drawing the Republic of Harland the same way in every case.
## Usage from a case folder:
##   source("../harland-map/harland-map.R")
##   hl <- harland_load()                       # list: country, districts, places, cities, plants
##   ggplot() + geom_sf(data = my_districts, aes(fill = x), color = harland_border, linewidth = 0.2) +
##     harland_frame(hl) + theme_detective() + theme_harland_map()

harland_dir    <- normalizePath(file.path("..", "harland-map"), mustWork = FALSE)
harland_border <- "#1a1a1a"      # district borders
harland_coast  <- "#8c8c8c"      # country outline

harland_load <- function(dir = harland_dir) {
  rd <- function(f) sf::st_read(file.path(dir, f), quiet = TRUE)
  places <- rd("harland-places.geojson")
  list(country = rd("harland-country.geojson"), districts = rd("harland-districts.geojson"),
       places = places, cities = places[places$type != "plant", ], plants = places[places$type == "plant", ])
}

# City markers and labels (the capital gets a square), used by every Harland map.
# `km` is the length of one kilometre in map units: 1000 for the shared files (metres).
harland_cities <- function(cities, km = 1000) {
  xy  <- sf::st_coordinates(cities)
  lab <- data.frame(name = cities$name, x = xy[, 1] + cities$label_dx * km, y = xy[, 2] + cities$label_dy * km,
                    hjust = ifelse(cities$label_dx > 0, 0, 0.5))
  lab$x <- ifelse(cities$label_dx > 0, xy[, 1] + 12 * km, lab$x)
  list(
    ggplot2::geom_sf(data = cities, ggplot2::aes(shape = type), size = 2.9, fill = "white", color = "black", stroke = 0.6),
    ggplot2::scale_shape_manual(values = c(capital = 22, city = 21), guide = "none"),
    ggplot2::geom_label(data = lab, ggplot2::aes(x, y, label = name, hjust = hjust), family = "baskerville",
                        fontface = "italic", color = "white", fill = scales::alpha("black", 0.55), size = 3.1,
                        border.colour = NA, label.padding = ggplot2::unit(0.12, "lines")))
}

# Outline, cities, 100 km scale bar, and the common map extent.
harland_frame <- function(hl, cities = TRUE, scalebar = TRUE) {
  bb <- sf::st_bbox(hl$country)
  out <- list(ggplot2::geom_sf(data = hl$country, fill = NA, color = harland_coast, linewidth = 0.4))
  if (cities) out <- c(out, harland_cities(hl$cities))
  if (scalebar) out <- c(out, list(
    ggplot2::annotate("segment", x = bb[["xmin"]] + 10000, xend = bb[["xmin"]] + 110000,
                      y = bb[["ymin"]] - 8000, yend = bb[["ymin"]] - 8000, color = "#e6e6e6", linewidth = 0.9),
    ggplot2::annotate("text", x = bb[["xmin"]] + 60000, y = bb[["ymin"]] - 20000, label = "100 km",
                      color = "#e6e6e6", family = "baskerville", size = 3)))
  c(out, list(ggplot2::coord_sf(xlim = c(bb[["xmin"]] - 20000, bb[["xmax"]] + 20000),
                                ylim = c(bb[["ymin"]] - 30000, bb[["ymax"]] + 20000),
                                datum = NA, expand = FALSE)))
}

# Add after theme_detective(): no grid or axes, legend on the right.
theme_harland_map <- function() {
  ggplot2::theme(
    panel.grid.major = ggplot2::element_blank(), axis.line = ggplot2::element_blank(),
    axis.text = ggplot2::element_blank(), axis.title = ggplot2::element_blank(),
    legend.position = "right",
    legend.title = ggplot2::element_text(color = "#e6e6e6", family = "baskerville", size = 10, lineheight = 0.9),
    legend.text  = ggplot2::element_text(color = "#d0d0d0", family = "baskerville", size = 9),
    plot.margin = ggplot2::margin(10, 10, 10, 10))
}
