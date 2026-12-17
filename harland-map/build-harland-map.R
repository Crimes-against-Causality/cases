## The Republic of Harland — shared map data for all cases
## Builds the fictional country once, so that every case draws the same map:
##   harland-country.geojson    outline (with the Ravenport estuary)
##   harland-districts.geojson  districts with district_id, population, area_km2
##   harland-places.geojson     cities and the three nuclear power plants
## Coordinates are projected (EPSG:32630, metres). Case-specific variables are
## added in the case folders, never here. Re-running this script reproduces the
## files exactly (fixed seed).

library(sf)
set.seed(1312)
N_DISTRICTS <- 115

# ---- helpers: fractal ("midpoint displacement") lines ------------------------
# Turns a straight segment into a jagged one. The wobble is proportional to the
# segment's length, so short borders stay tidy and long ones meander.
fractal <- function(p, q, rough, min_len) {
  L <- sqrt(sum((q - p)^2))
  if (L < min_len) return(matrix(p, nrow = 1))
  n <- c(-(q - p)[2], (q - p)[1]) / L
  m <- (p + q) / 2 + n * L * rough * max(-1.5, min(1.5, rnorm(1)))
  rbind(fractal(p, m, rough, min_len), fractal(m, q, rough, min_len))
}
jag <- function(xy, rough, min_len) {
  out <- do.call(rbind, lapply(seq_len(nrow(xy) - 1), function(i)
    fractal(xy[i, ], xy[i + 1, ], rough, min_len)))
  rbind(out, xy[nrow(xy), ])
}

# ---- 1. The country: a blob with a jagged coast and an estuary ---------------
# Planar coordinates in km.
theta <- seq(0, 2 * pi, length.out = 49)[-49]
r <- 200 * (1 + 0.18 * sin(2 * theta + 0.6) + 0.10 * cos(3 * theta - 1.1) +
              0.06 * sin(5 * theta + 2.0) + 0.04 * cos(7 * theta))
coast <- cbind(230 * cos(theta) * r / 200, 260 * sin(theta) * r / 200)
coast <- jag(rbind(coast, coast[1, ]), rough = 0.21, min_len = 2.5)
coast[nrow(coast), ] <- coast[1, ]
country <- st_make_valid(st_sfc(st_polygon(list(coast))))

# Estuary: a wedge opening to the south-east and narrowing inland
est <- rbind(c(260, -300), c(110, -120), c(80, -60), c(60, -20), c(50, 10),
             c(58, 12), c(72, -18), c(95, -55), c(135, -110), c(300, -260))
est <- jag(rbind(est, est[1, ]), rough = 0.07, min_len = 3)
est[nrow(est), ] <- est[1, ]
estuary <- st_buffer(st_make_valid(st_sfc(st_polygon(list(est)))), 4)
country <- st_difference(country, estuary)
parts   <- st_cast(country, "POLYGON")
country <- parts[which.max(st_area(parts))]             # mainland only
bb <- st_bbox(country)

# ---- 2. Cities and plants ----------------------------------------------------
# Ravenport, the second city, sits on the estuary. The capital, Tobias City, lies
# inland. The three plants were sited where demand, cooling water and grid
# already were: the populous south and the two coasts.
# w = weight of the city in the population model, label_dx/dy = label offset (km).
places <- data.frame(
  name = c("Tobias City", "Ravenport", "Sallowfield", "Grenwick", "Northaven",
           "Marrow Head", "Dunmere", "Caldrey Fell"),
  type = c("capital", "city", "city", "city", "city", "plant", "plant", "plant"),
  x = c(  55,  120,  -45, -125,  -5,   95,  -40, -175),
  y = c(  75,  -52, -165,   25, 205, -150,  -90,  100),
  w = c( 1.0, 0.85, 0.45, 0.33, 0.2,   NA,   NA,   NA),
  label_dx = c( 0, 58,  0,  0,  0, 0, 0, 0),
  label_dy = c(25,  0, 25, 25, 25, 17, 17, 17))
places <- st_as_sf(places, coords = c("x", "y"), remove = FALSE)
# keep every place on land, at least 3 km from the coast
inland <- st_buffer(country, -3)
for (i in which(lengths(st_intersects(places, inland)) == 0)) {
  p <- st_cast(st_nearest_points(st_geometry(places)[i], inland), "POINT")[2]
  st_geometry(places)[i] <- p
  places$x[i] <- st_coordinates(p)[1]; places$y[i] <- st_coordinates(p)[2]
}
cities <- places[places$type != "plant", ]
cxy_city <- st_coordinates(cities)

# ---- 3. Districts: many small ones in the cities, few large ones outside -----
far_enough <- function(p, pts, d) is.null(pts) || all(sqrt((pts[, 1] - p[1])^2 + (pts[, 2] - p[2])^2) >= d)
on_land <- function(p) lengths(st_intersects(st_sfc(st_point(p)), country)) > 0
sample_seeds <- function(n_bg) {
  seeds <- NULL
  n_city <- round(c(24, 22, 13, 10, 6))                 # seeds per city, most of them in the core
  for (i in seq_len(nrow(cities))) {
    k <- 0
    while (k < n_city[i]) {
      sd <- if (runif(1) < 0.6) 7 else 20
      p  <- cxy_city[i, ] + rnorm(2, 0, sd)
      if (on_land(p) && far_enough(p, seeds, if (sd == 7) 3.6 else 8)) { seeds <- rbind(seeds, p); k <- k + 1 }
    }
  }
  k <- 0; tries <- 0                                    # a belt of mid-sized districts between the cities
  while (k < 14 && tries < 5000) {
    tries <- tries + 1
    i <- sample(nrow(cities), 1, prob = cities$w)
    p <- cxy_city[i, ] + rnorm(2, 0, 45)
    if (on_land(p) && far_enough(p, seeds, 16)) { seeds <- rbind(seeds, p); k <- k + 1 }
  }
  n_urban <- nrow(seeds)
  k <- 0; tries <- 0                                    # the periphery: building blocks that are
  while (k < n_bg && tries < 20000) {                   # later merged into few, large districts
    tries <- tries + 1
    p <- c(runif(1, bb["xmin"], bb["xmax"]), runif(1, bb["ymin"], bb["ymax"]))
    if (on_land(p) && far_enough(p, seeds, 23)) { seeds <- rbind(seeds, p); k <- k + 1 }
  }
  attr(seeds, "n_urban") <- n_urban
  seeds
}

# Merge neighbouring building blocks of the periphery at random until `target`
# districts are left. Groups of one to five blocks give large districts of very
# different size and shape: compact, elongated, L-shaped.
merge_periphery <- function(cells, is_peri, target, max_blocks = 5) {
  grp <- seq_along(cells)
  nb  <- st_relate(cells, cells, pattern = "F***1****")          # share a border, not just a corner
  it  <- 0
  while (length(unique(grp)) > target && it < 20000) {
    it <- it + 1
    cand <- unique(grp[is_peri]); g <- cand[sample.int(length(cand), 1)]
    members <- which(grp == g)
    ngrp <- setdiff(unique(grp[unlist(nb[members])]), g)
    ngrp <- ngrp[vapply(ngrp, function(h) all(is_peri[grp == h]) &&
                          sum(grp == h) + length(members) <= max_blocks, logical(1))]
    if (!length(ngrp)) next
    grp[grp == ngrp[sample.int(length(ngrp), 1)]] <- g
  }
  do.call(c, lapply(unique(grp), function(g) st_union(cells[grp == g])))
}

make_cells <- function(seeds) {
  pts <- st_sfc(lapply(seq_len(nrow(seeds)), function(i) st_point(seeds[i, ])))
  vor <- st_collection_extract(st_voronoi(st_union(pts), envelope = st_as_sfc(bb + c(-80, -80, 80, 80))), "POLYGON")
  vor <- vor[unlist(st_intersects(pts, vor))]           # order cells like seeds
  cells <- st_make_valid(st_intersection(vor, country))
  # a cell cut in two by the estuary or a bay: keep the part with the seed,
  # hand the other parts to the neighbour they share the longest border with
  main <- vector("list", length(cells)); orphans <- list()
  for (i in seq_along(cells)) {
    ps <- st_cast(st_collection_extract(cells[i], "POLYGON"), "POLYGON")
    if (!length(ps)) next
    k <- which(lengths(st_intersects(ps, pts[i])) > 0); if (!length(k)) k <- which.max(st_area(ps))
    main[[i]] <- ps[k[1]]
    if (length(ps) > 1) orphans <- c(orphans, lapply(setdiff(seq_along(ps), k[1]), function(j) ps[j]))
  }
  keep <- !vapply(main, is.null, logical(1))
  main <- do.call(c, main[keep])
  for (o in orphans) {
    len <- as.numeric(st_length(st_intersection(st_boundary(main), st_boundary(o))))
    j <- which.max(len)
    main[j] <- st_union(main[j], o)
  }
  main
}

n_bg  <- 78                                             # building blocks of the periphery
seeds <- sample_seeds(n_bg)
cells <- make_cells(seeds)
stopifnot(length(cells) == nrow(seeds))
cells <- merge_periphery(cells, seq_along(cells) > attr(seeds, "n_urban"), N_DISTRICTS)
stopifnot(length(cells) == N_DISTRICTS)

# ---- 3b. Jagged borders ------------------------------------------------------
# Take all borders apart into the stretches between junctions, replace every
# inland stretch by a jagged line, and put the districts back together.
lw    <- st_cast(st_line_merge(st_union(st_cast(cells, "MULTILINESTRING"))), "LINESTRING")
coastline <- st_buffer(st_boundary(country), 0.01)
is_coast  <- lengths(st_within(lw, coastline)) > 0
lw[!is_coast] <- st_sfc(lapply(which(!is_coast), function(i) {
  xy <- st_coordinates(lw[i])[, 1:2]
  st_linestring(jag(xy, rough = 0.13, min_len = 1.2))
}))
polys <- st_collection_extract(st_polygonize(st_union(lw)), "POLYGON")
polys <- st_cast(polys, "POLYGON")
polys <- polys[lengths(st_intersects(st_point_on_surface(polys), country)) > 0]
# give every new polygon to the original cell it overlaps most
owner <- vapply(seq_along(polys), function(i) {
  a <- st_area(st_intersection(cells, polys[i])); idx <- unlist(st_intersects(polys[i], cells))
  idx[which.max(vapply(idx, function(j) as.numeric(st_area(st_intersection(cells[j], polys[i]))), numeric(1)))]
}, integer(1))
districts <- st_sf(geometry = do.call(c, lapply(sort(unique(owner)), function(j) st_union(polys[owner == j]))))
stopifnot(nrow(districts) == N_DISTRICTS,
          abs(sum(as.numeric(st_area(districts))) / as.numeric(st_area(country)) - 1) < 0.001)

# order districts from north-west to south-east and number them
cent <- st_coordinates(st_centroid(st_geometry(districts)))
districts <- districts[order(-round(cent[, 2] / 40), cent[, 1]), , drop = FALSE]
districts$district_id <- sprintf("HD-%03d", seq_len(nrow(districts)))

# ---- 3c. Population: ~10 million Harlanders, most of them in and near the cities
cent <- st_coordinates(st_centroid(st_geometry(districts)))
dcity <- sapply(seq_len(nrow(cities)), function(i) sqrt((cent[, 1] - cxy_city[i, 1])^2 + (cent[, 2] - cxy_city[i, 2])^2))
dens  <- drop(exp(-dcity / 9) %*% (cities$w * 2600)) +      # city cores
         drop(exp(-dcity / 38) %*% (cities$w * 190)) +      # commuter belts
         7 * (1 + 1.2 * exp(-(cent[, 2] + 100)^2 / 2e4))    # countryside, denser in the south
area_km2 <- as.numeric(st_area(districts))
pop_raw  <- dens * area_km2 * exp(rnorm(nrow(districts), 0, 0.22))
districts$population <- round(pop_raw / sum(pop_raw) * 10.2e6)
districts$area_km2   <- round(area_km2)

# ---- 4. Write data -----------------------------------------------------------
to_m <- function(x) { st_geometry(x) <- st_geometry(x) * 1000 + c(500000, 5200000); st_set_crs(x, 32630) }
wr <- function(x, f) st_write(x, f, delete_dsn = file.exists(f), quiet = TRUE)
wr(to_m(districts[, c("district_id", "population", "area_km2")]), "harland-districts.geojson")
wr(to_m(places[, c("name", "type", "label_dx", "label_dy")]),     "harland-places.geojson")
wr(to_m(st_sf(geometry = country)),                               "harland-country.geojson")

d <- st_drop_geometry(districts); d$dens <- d$population / d$area_km2
o <- order(-d$dens); cp <- cumsum(d$population[o]) / sum(d$population); ca <- cumsum(d$area_km2[o]) / sum(d$area_km2)
cat("districts:", nrow(d), "| area km2 min/median/max:", range(d$area_km2)[1], median(d$area_km2), range(d$area_km2)[2],
    "| density min/max:", round(range(d$dens)), "\n")
for (q in c(.5, .6, .7)) cat("  densest districts holding", q, "of population cover", round(100 * ca[which(cp >= q)[1]]), "% of the land\n")
