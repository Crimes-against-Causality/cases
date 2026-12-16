## Chart of the week — the cumulative curve (after Apple's 2013 cumulative iPhone sales chart)
library(tidyverse)
library(showtext)
library(sysfonts)
library(ragg)
font_add_google("Special Elite", "special_elite"); font_add_google("Libre Baskerville", "baskerville")
showtext_auto(); showtext_opts(dpi = 150); source("../themes.R")
q <- seq(as.Date("2019-01-01"), as.Date("2026-04-01"), by = "quarter")
n <- length(q)
# Quarterly registrations = smooth market trend x seasonality x one-off shocks x noise,
# so the series behaves like real registration data rather than a drawn curve.
set.seed(2026)
trend <- c(1800, 2100, 2500, 3100, 3400, 3900, 4600, 5400, 6300, 7500, 8800, 10200,
           11300, 12400, 13100, 13800, 14200, 14600, 14300, 13500, 12600, 11800, 11000,
           10400, 9900, 9600, 9400, 9300, 8900, 8400)
qtr      <- (as.integer(format(q, "%m")) - 1) %/% 3 + 1
seasonal <- c(0.88, 1.01, 0.96, 1.15)[qtr]            # slow winters, year-end rush
shock    <- rep(1, n)
shock[q == as.Date("2020-04-01")] <- 0.62             # showrooms closed
shock[q == as.Date("2020-07-01")] <- 1.12             # catch-up
shock[q == as.Date("2021-10-01")] <- 0.86             # chip shortage, delivery delays
shock[q == as.Date("2023-10-01")] <- 1.16             # rush before the purchase grant ends
shock[q == as.Date("2024-01-01")] <- 0.74             # ... and the hangover after
noise    <- exp(rnorm(n, 0, 0.05))
quarterly <- round(trend * seasonal * shock * noise)
stopifnot(length(quarterly) == n)
dat <- tibble(quarter = q, label = paste0(format(q, "%Y"), " Q", (as.integer(format(q, "%m")) - 1) %/% 3 + 1),
              registrations = quarterly, cumulative = cumsum(quarterly))
write_csv(dat, "harland-ev-registrations.csv")
p <- ggplot(dat, aes(quarter, cumulative)) +
  geom_area(fill = "#f1c40f", alpha = 0.25) +
  geom_line(color = "#f1c40f", linewidth = 1.2) +
  geom_point(color = "#f1c40f", size = 1.3) +
  scale_y_continuous(labels = scales::label_comma(), breaks = seq(0, 300000, 50000),
                     expand = c(0, 0), limits = c(0, 290000)) +
  scale_x_date(date_breaks = "1 year", date_labels = "%Y", expand = c(0.01, 0)) +
  labs(title = "Cumulative electric vehicle sales in Harland, since 2019",
       subtitle = "Sales keep accelerating.",
       x = NULL, y = "Registrations",
       caption = "Source: Harland Vehicle Licensing Agency. Chart: The Metropolitan Ledger.") +
  theme_detective() +
  theme(panel.grid.major.x = element_blank(), plot.caption = element_text(hjust = 0, size = 8.5),
        plot.title = element_text(size = 13.5), plot.title.position = "plot",
        plot.caption.position = "plot", plot.margin = margin(10, 16, 8, 10))
ggsave("chart-cumulative.png", p, width = 7.2, height = 4.6, dpi = 150, device = ragg::agg_png, bg = "black")

# numbers quoted in the case text
pk <- which.max(dat$registrations)
cat("total:", sum(dat$registrations), "| peak:", dat$label[pk], dat$registrations[pk],
    "| last 4 quarters:", tail(dat$registrations, 4),
    "| by year:", tapply(dat$registrations, format(dat$quarter, "%Y"), sum), "\n")
