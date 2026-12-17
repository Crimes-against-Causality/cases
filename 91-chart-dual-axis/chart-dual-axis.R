## Chart of the week — the dual axis (after the 2015 Planned Parenthood chart shown to the US Congress)
library(tidyverse)
library(showtext)
library(sysfonts)
library(ragg)
font_add_google("Special Elite", "special_elite"); font_add_google("Libre Baskerville", "baskerville")
showtext_auto(); showtext_opts(dpi = 150); source("../themes.R")

dat <- tibble(
  year   = 2015:2024,
  rent   = c(560, 580, 610, 638, 671, 701, 733, 765, 806, 840),            # average monthly rent, crowns
  income = c(2310, 2333, 2370, 2392, 2420, 2450, 2477, 2509, 2532, 2555)   # average monthly net income, crowns
)
write_csv(dat, "ravenport-rent-income.csv")

# Both series are in crowns per month, but each gets its own, differently truncated axis.
# Income is squeezed onto the rent scale with  left = a + b * income.
# These two numbers decide where (and whether) the lines cross.
# Here 100 crowns on the left equal 50 crowns on the right, so both axes share the same tick positions.
b <- 2; a <- 400 - 2300 * b
cols <- c(rent = "#c0392b", income = "#f1c40f")

p <- ggplot(dat, aes(year)) +
  geom_line(aes(y = rent), color = cols["rent"], linewidth = 1.3) +
  geom_line(aes(y = a + b * income), color = cols["income"], linewidth = 1.3, linetype = "42") +
  annotate("text", x = 2015.1, y = 648, label = "Rent", hjust = 0,
           color = cols["rent"], family = "baskerville", size = 3.6) +
  annotate("text", x = 2016.2, y = 410, label = "Income", hjust = 0,
           color = cols["income"], family = "baskerville", size = 3.6) +
  scale_x_continuous(breaks = seq(2015, 2024, 3)) +
  scale_y_continuous(limits = c(340, 960), breaks = seq(400, 900, 100), expand = c(0, 0),
                     labels = scales::label_comma(),
                     name = "Average monthly rent (crowns)",
                     sec.axis = sec_axis(~ (. - a) / b, breaks = seq(2300, 2550, 50),
                                         labels = scales::label_comma(),
                                         name = "Average monthly net income (crowns)")) +
  labs(title = "Incomes have overtaken rents in Ravenport",
       subtitle = "Average monthly rent and average monthly net income, 2015 to 2024",
       x = NULL) +
  theme_detective() +
  theme(panel.grid.major.x = element_blank(),
        axis.title.y.right = element_text(angle = -90, margin = margin(l = 8)),
        plot.title = element_text(size = 13.5), plot.title.position = "plot",
        plot.caption = element_text(hjust = 0, size = 8.5), plot.caption.position = "plot",
        plot.margin = margin(10, 12, 8, 10))
ggsave("chart-dual-axis.png", p, width = 7.2, height = 4.6, dpi = 150, device = ragg::agg_png, bg = "black")

# numbers behind the case text
with(dat, cat("rent growth:", round(100 * (rent[10] / rent[1] - 1), 1), "% (+", rent[10] - rent[1],
              "crowns) | income growth:", round(100 * (income[10] / income[1] - 1), 1), "% (+",
              income[10] - income[1], "crowns) | rent as share of income:",
              round(100 * rent[c(1, 10)] / income[c(1, 10)], 1), "\n"))
