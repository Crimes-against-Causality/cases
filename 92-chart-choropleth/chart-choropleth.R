## Chart of the week — the choropleth that shows land, not farmland
## (after the county-level maps of US presidential elections)
library(tidyverse)
library(showtext)
library(sysfonts)
library(ragg)
library(sf)
font_add_google("Special Elite", "special_elite"); font_add_google("Libre Baskerville", "baskerville")
showtext_auto(); showtext_opts(dpi = 150); source("../themes.R")
source("../harland-map/harland-map.R")      # shared map of Harland, same look in every case

hl <- harland_load()
d  <- hl$districts
set.seed(92)

km   <- function(x, y) c(500000 + 1000 * x, 5200000 + 1000 * y)
cent <- st_coordinates(st_centroid(st_geometry(d)))
bump <- function(x, y, height, width) {
  c0 <- km(x, y); height * exp(-((cent[, 1] - c0[1])^2 + (cent[, 2] - c0[2])^2) / (2 * (1000 * width)^2))
}
d$density <- d$population / d$area_km2

# 1. How much of a district is farmland? Harland has no single farm belt:
#    good soils come in pockets of very different size, the uplands (moor,
#    forest, rough grazing) and the built-up city districts have little.
pockets <- bump(-40, -125, 1.0, 38) + bump(-120, -40, 0.8, 26) + bump(150, 45, 0.9, 34) +
           bump(40, 130, 0.8, 28) + bump(-150, 150, 0.6, 24) + bump(110, -90, 0.7, 24) +
           bump(-20, 20, 0.6, 22) + bump(60, -210, 0.6, 24) + bump(180, 170, 0.5, 22)
d$farm_share   <- plogis(-2.4 + 5.0 * pockets - 0.30 * (log(d$area_km2) - 6) + rnorm(nrow(d), 0, 0.75)) *
                  pmin(1, 400 / d$density)^0.8
d$farmland_km2 <- round(d$farm_share * d$area_km2)

# 2. How much of that farmland is organic? Less where farming is intensive,
#    more where it is extensive anyway, and with plenty of exceptions.
d$organic <- 100 * plogis(-0.75 - 4.0 * d$farm_share + 0.25 * (log(d$area_km2) - 6) + rnorm(nrow(d), 0, 0.55))
d$organic <- round(pmin(70, d$organic), 1)
d$class <- cut(d$organic, c(-Inf, 10, 25, Inf), right = FALSE,
               labels = c("under 10%", "10% to under 25%", "25% and above\n(target met)"))
d |> st_drop_geometry() |> select(district_id, area_km2, farmland_km2, organic_pct = organic) |>
  write_csv("harland-organic-farmland.csv")

cols <- setNames(c("#e9f2dc", "#9cc47a", "#2f6f3a"), levels(d$class))

p <- ggplot() +
  geom_sf(data = d, aes(fill = class), color = harland_border, linewidth = 0.2) +
  scale_fill_manual(values = cols, name = "Organic share\nof farmland") +
  harland_frame(hl) +
  labs(title = "Harland goes organic",
       subtitle = "Share of farmland that is farmed organically, by district, 2025") +
  theme_detective() + theme_harland_map() +
  theme(plot.title = element_text(size = 13.5), plot.title.position = "plot",
        legend.key.size = unit(0.55, "cm"), legend.key.spacing.y = unit(0.15, "cm"))
ggsave("chart-choropleth.png", p, width = 7.2, height = 5.9, dpi = 150, device = ragg::agg_png, bg = "black")

# numbers behind the case text
s <- d |> st_drop_geometry() |> mutate(met = organic >= 25)
sh <- function(x, w) round(100 * sum(w[x]) / sum(w))
cat("districts that met the target:", sum(s$met), "of", nrow(s),
    "| share of AREA:", sh(s$met, s$area_km2), "% | share of FARMLAND:", sh(s$met, s$farmland_km2),
    "% | national organic share:", round(weighted.mean(s$organic, s$farmland_km2), 1),
    "% | farmland share of all land:", round(100 * sum(s$farmland_km2) / sum(s$area_km2)), "%",
    "\n  under 10: districts", sum(s$organic < 10), "area", sh(s$organic < 10, s$area_km2), "% farmland", sh(s$organic < 10, s$farmland_km2), "%",
    "\n  within top class: organic share min/median/max", paste(round(quantile(s$organic[s$met], c(0, .5, 1))), collapse = "/"),
    "| districts above 50%:", sum(s$organic > 50),
    "| organic farmland as share of ALL land in top-class districts:",
    round(100 * sum((s$organic / 100 * s$farmland_km2)[s$met]) / sum(s$area_km2[s$met]), 1), "%",
    "\n  farmland share of land: top class", round(100 * sum(s$farmland_km2[s$met]) / sum(s$area_km2[s$met])),
    "% | rest", round(100 * sum(s$farmland_km2[!s$met]) / sum(s$area_km2[!s$met])), "%\n")
# spatial clustering of the organic share (Moran's I, neighbors = shared border)
nb <- st_relate(d, d, pattern = "F***1****"); z <- d$organic - mean(d$organic)
W  <- sapply(seq_along(nb), function(i) mean(z[nb[[i]]]))
cat("  Moran's I:", round(sum(z * W, na.rm = TRUE) / sum(z^2), 2), "\n")
