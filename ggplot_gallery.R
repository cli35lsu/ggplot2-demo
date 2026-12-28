# =============================================================================
# ggplot_gallery.R - one example of each common ggplot2 chart type
#
# Run everything:      Rscript ggplot_gallery.R
# Run some charts:     Rscript ggplot_gallery.R boxplot heatmap
# In RStudio:          source("ggplot_gallery.R"), then charts$boxplot()
#
# Results go to ./plots : one PNG per chart, plus all_charts.pdf
# Needs only ggplot2. Uses built-in datasets, except where a chart says
# "Simulated data". Charts needing an extra package are skipped if it's missing.
# =============================================================================

if (!requireNamespace("ggplot2", quietly = TRUE)) install.packages("ggplot2")
library(ggplot2)

# ---- Settings you may want to change ----------------------------------------
plot_dir <- "plots"
width_in <- 8
height_in <- 5
dpi <- 150

# ---- Shared look ------------------------------------------------------------
pal  <- c("#257de0", "#f47230", "#00b894", "#f2a600",
          "#ee7fac", "#008a17", "#6a4ce2", "#ec4647")   # colorblind-checked order
blue <- pal[1]
seq_low <- "#cce3fd"; seq_high <- "#0e3d7e"

theme_set(
  theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(face = "bold"),
      plot.title.position = "plot",
      plot.subtitle = element_text(color = "#666666"),
      plot.background = element_rect(fill = "white", color = NA),
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(color = "#e6e6e6", linewidth = 0.3),
      legend.position = "top", legend.justification = "left"
    )
)
no_axes <- theme(axis.text = element_blank(), axis.title = element_blank(),
                 panel.grid = element_blank())

# ---- Shared data ------------------------------------------------------------
cars <- transform(mtcars, model = rownames(mtcars),
                  cyl = factor(cyl, labels = c("4 cyl", "6 cyl", "8 cyl")))
class_counts <- as.data.frame(table(class = mpg$class), responseName = "n")
drv_labels <- c("4" = "4-wheel", f = "Front", r = "Rear")
mpg2 <- transform(as.data.frame(mpg), drive = unname(drv_labels[drv]))

# ---- Charts: each entry is a function that returns a ggplot -----------------
charts <- list()

## 1. Distribution of one variable
charts$histogram <- function()
  ggplot(faithful, aes(waiting)) +
    geom_histogram(binwidth = 3, fill = blue, color = "white") +
    labs(title = "Histogram", subtitle = "Old Faithful: wait between eruptions",
         x = "Minutes", y = "Count")

charts$density <- function()
  ggplot(mpg2, aes(hwy, fill = drive, color = drive)) +
    geom_density(alpha = 0.3, linewidth = 0.8) +
    scale_fill_manual(values = pal) + scale_color_manual(values = pal) +
    labs(title = "Density plot", subtitle = "Highway mileage by drive type",
         x = "Highway mpg", y = "Density", fill = NULL, color = NULL)

charts$frequency_polygon <- function()
  ggplot(mpg2, aes(hwy, color = drive)) +
    geom_freqpoly(binwidth = 3, linewidth = 0.8) +
    scale_color_manual(values = pal) +
    labs(title = "Frequency polygon", x = "Highway mpg", y = "Count", color = NULL)

charts$dotplot <- function()
  ggplot(mtcars, aes(mpg)) +
    geom_dotplot(binwidth = 1, fill = blue, color = "white") +
    scale_y_continuous(NULL, breaks = NULL) +
    labs(title = "Dot plot", subtitle = "Each dot is one car", x = "Miles per gallon")

charts$ecdf <- function()
  ggplot(mpg2, aes(hwy, color = drive)) +
    stat_ecdf(linewidth = 0.8) +
    scale_color_manual(values = pal) +
    labs(title = "Cumulative distribution (ECDF)", x = "Highway mpg",
         y = "Share of cars at or below", color = NULL)

charts$qq_plot <- function()
  ggplot(mtcars, aes(sample = mpg)) +
    stat_qq_line(color = "#999999") + stat_qq(color = blue, size = 2.5) +
    labs(title = "Q-Q plot", subtitle = "Is mpg normally distributed?",
         x = "Theoretical quantiles", y = "Sample quantiles")

## 2. Distribution across groups
charts$boxplot <- function()
  ggplot(mpg, aes(reorder(class, hwy, median), hwy)) +
    geom_boxplot(fill = seq_low, color = seq_high, width = 0.6) +
    labs(title = "Box plot", subtitle = "Highway mileage by vehicle class",
         x = NULL, y = "Highway mpg")

charts$violin <- function()
  ggplot(iris, aes(Species, Petal.Length)) +
    geom_violin(fill = seq_low, color = blue) +
    geom_boxplot(width = 0.08, color = seq_high, outlier.shape = NA) +
    labs(title = "Violin plot", subtitle = "With a small box plot inside",
         x = NULL, y = "Petal length (cm)")

charts$jitter <- function()
  ggplot(iris, aes(Species, Sepal.Length)) +
    geom_jitter(width = 0.15, height = 0, color = blue, alpha = 0.6, size = 2) +
    stat_summary(fun = mean, geom = "crossbar", width = 0.4, color = "#191919") +
    labs(title = "Jitter (strip) plot", subtitle = "Black bar = mean",
         x = NULL, y = "Sepal length (cm)")

## 3. Comparing amounts
charts$bar <- function()
  ggplot(class_counts, aes(reorder(class, -n), n)) +
    geom_col(fill = blue, width = 0.65) +
    geom_text(aes(label = n), vjust = -0.5, color = "#666666") +
    scale_y_continuous(expand = expansion(mult = c(0.02, 0.1))) +
    labs(title = "Bar chart", subtitle = "Number of cars by class", x = NULL, y = "Cars")

charts$horizontal_bar <- function()
  ggplot(class_counts, aes(n, reorder(class, n))) +
    geom_col(fill = blue, width = 0.65) +
    labs(title = "Horizontal bar chart", x = "Cars", y = NULL)

charts$grouped_bar <- function()
  ggplot(cars, aes(cyl, fill = factor(gear))) +
    geom_bar(position = position_dodge2(preserve = "single", padding = 0.1), width = 0.7) +
    scale_y_continuous(breaks = seq(0, 12, 3)) +
    scale_fill_manual(values = pal) +
    labs(title = "Grouped bar chart", x = NULL, y = "Cars", fill = "Gears")

charts$stacked_bar <- function()
  ggplot(cars, aes(cyl, fill = factor(gear))) +
    geom_bar(width = 0.6, color = "white", linewidth = 0.8) +
    scale_fill_manual(values = pal) +
    labs(title = "Stacked bar chart", x = NULL, y = "Cars", fill = "Gears")

charts$percent_stacked_bar <- function()
  ggplot(cars, aes(cyl, fill = factor(gear))) +
    geom_bar(position = "fill", width = 0.6, color = "white", linewidth = 0.8) +
    scale_y_continuous(labels = function(x) paste0(100 * x, "%")) +
    scale_fill_manual(values = pal) +
    labs(title = "100% stacked bar chart", x = NULL, y = "Share of cars", fill = "Gears")

charts$lollipop <- function()
  ggplot(head(cars[order(-cars$mpg), ], 12), aes(mpg, reorder(model, mpg))) +
    geom_segment(aes(x = 0, xend = mpg, yend = model), color = "#bbbbbb") +
    geom_point(color = blue, size = 4) +
    labs(title = "Lollipop chart", subtitle = "12 most efficient cars",
         x = "Miles per gallon", y = NULL)

charts$dumbbell <- function() {
  d <- aggregate(cbind(cty, hwy) ~ class, mpg, mean)
  ggplot(d, aes(y = reorder(class, hwy))) +
    geom_segment(aes(x = cty, xend = hwy, yend = class), color = "#bbbbbb", linewidth = 1.2) +
    geom_point(aes(cty, color = "City"), size = 4) +
    geom_point(aes(hwy, color = "Highway"), size = 4) +
    scale_color_manual(values = pal) +
    labs(title = "Dumbbell chart", subtitle = "Average city and highway mileage",
         x = "Miles per gallon", y = NULL, color = NULL)
}

charts$diverging_bar <- function() {
  d <- transform(cars, z = as.numeric(scale(mpg)))
  ggplot(d, aes(z, reorder(model, z), fill = z > 0)) +
    geom_col(width = 0.7) +
    scale_fill_manual(values = c("TRUE" = blue, "FALSE" = pal[8]),
                      labels = c("TRUE" = "Above average", "FALSE" = "Below average")) +
    theme(axis.text.y = element_text(size = 7)) +
    labs(title = "Diverging bar chart", x = "Mileage (standard deviations from mean)",
         y = NULL, fill = NULL)
}

charts$pie <- function() {
  d <- as.data.frame(table(cyl = cars$cyl), responseName = "n")
  ggplot(d, aes("", n, fill = cyl)) +
    geom_col(width = 1, color = "white", linewidth = 1) +
    geom_text(aes(label = n), position = position_stack(vjust = 0.5), size = 5) +
    coord_polar(theta = "y") + scale_fill_manual(values = pal) + no_axes +
    labs(title = "Pie chart", subtitle = "Cars by number of cylinders", fill = NULL)
}

charts$donut <- function() {
  d <- as.data.frame(table(cyl = cars$cyl), responseName = "n")
  ggplot(d, aes(2, n, fill = cyl)) +
    geom_col(width = 1, color = "white", linewidth = 1) +
    geom_text(aes(label = n), position = position_stack(vjust = 0.5), size = 5) +
    coord_polar(theta = "y") + xlim(0.5, 2.5) +
    scale_fill_manual(values = pal) + no_axes +
    labs(title = "Donut chart", fill = NULL)
}

charts$polar_bar <- function()
  ggplot(class_counts, aes(class, n)) +
    geom_col(fill = blue, width = 0.9) + coord_polar(clip = "off") +
    labs(title = "Polar bar (coxcomb) chart", x = NULL, y = "Cars")

charts$waterfall <- function() {
  d <- data.frame(step = c("Start", "Sales", "Services", "Costs", "Tax", "End"),
                  change = c(100, 60, 25, -45, -20, NA))
  d$end <- c(cumsum(d$change[1:5]), sum(d$change[1:5]))
  d$start <- c(0, head(d$end, 4), 0)
  d$type <- c("Total", ifelse(d$change[2:5] > 0, "Increase", "Decrease"), "Total")
  d$i <- seq_len(nrow(d))
  ggplot(d, aes(fill = type)) +
    geom_rect(aes(xmin = i - 0.35, xmax = i + 0.35, ymin = start, ymax = end)) +
    scale_x_continuous(breaks = d$i, labels = d$step) +
    scale_fill_manual(values = c(Total = "#999999", Increase = blue, Decrease = pal[8])) +
    labs(title = "Waterfall chart", subtitle = "Simulated data", x = NULL, y = "Amount", fill = NULL)
}

## 4. Relationships between variables
charts$scatter <- function()
  ggplot(iris, aes(Petal.Length, Petal.Width, color = Species, shape = Species)) +
    geom_point(size = 2.5, alpha = 0.8) + scale_color_manual(values = pal) +
    labs(title = "Scatter plot", x = "Petal length (cm)", y = "Petal width (cm)",
         color = NULL, shape = NULL)

charts$scatter_with_trend <- function()
  ggplot(mtcars, aes(wt, mpg)) +
    geom_point(color = blue, size = 2.5) +
    geom_smooth(method = "lm", formula = y ~ x, color = pal[2], fill = "#cccccc") +
    labs(title = "Scatter plot with regression line", subtitle = "Band = 95% confidence interval",
         x = "Weight (1000 lb)", y = "Miles per gallon")

charts$bubble <- function()
  ggplot(cars, aes(wt, mpg, size = hp)) +
    geom_point(shape = 21, fill = blue, color = "white", alpha = 0.7) +
    scale_size_area(max_size = 12) +
    labs(title = "Bubble chart", x = "Weight (1000 lb)", y = "Miles per gallon",
         size = "Horsepower")

charts$text_labels <- function()
  ggplot(cars, aes(wt, mpg, label = model)) +
    geom_point(color = blue, size = 2) +
    geom_text(vjust = -0.8, size = 3, check_overlap = TRUE) +
    scale_x_continuous(expand = expansion(mult = 0.12)) +
    labs(title = "Labelled scatter plot", subtitle = "Overlapping labels are dropped",
         x = "Weight (1000 lb)", y = "Miles per gallon")

charts$bin2d <- function()
  ggplot(diamonds, aes(carat, price)) +
    geom_bin_2d(bins = 50) +
    scale_fill_gradient(low = seq_low, high = seq_high, transform = "log10") +
    labs(title = "2D histogram", subtitle = "About 54,000 diamonds; log color scale",
         x = "Carat", y = "Price (USD)", fill = "Count")

if (requireNamespace("hexbin", quietly = TRUE)) {
  charts$hexbin <- function()
    ggplot(diamonds, aes(carat, price)) +
      geom_hex(bins = 40) +
      scale_fill_gradient(low = seq_low, high = seq_high, transform = "log10") +
      labs(title = "Hexbin plot", x = "Carat", y = "Price (USD)", fill = "Count")
} else message('Skipping hexbin: run install.packages("hexbin") to include it')

charts$density_2d <- function()
  ggplot(faithful, aes(eruptions, waiting)) +
    geom_point(color = "#999999", size = 1) + geom_density_2d(color = blue) +
    labs(title = "2D density contours", x = "Eruption length (min)", y = "Wait (min)")

charts$filled_contour <- function()
  ggplot(faithfuld, aes(eruptions, waiting, z = density)) +
    geom_contour_filled(bins = 8) +
    scale_fill_manual(values = colorRampPalette(c(seq_low, seq_high))(8)) +
    theme(legend.position = "right") +
    labs(title = "Filled contour plot", x = "Eruption length (min)", y = "Wait (min)",
         fill = "Density")

charts$heatmap <- function() {
  d <- as.data.frame(as.table(tapply(airquality$Temp,
         list(Month = month.abb[airquality$Month], Day = airquality$Day), mean)),
         responseName = "temp")
  d$Month <- factor(d$Month, levels = rev(month.abb[5:9]))
  ggplot(d[!is.na(d$temp), ], aes(as.integer(as.character(Day)), Month, fill = temp)) +
    geom_tile(color = "white", linewidth = 0.6) +
    scale_fill_gradient(low = seq_low, high = seq_high) +
    labs(title = "Heatmap", subtitle = "New York daily temperature, 1973",
         x = "Day of month", y = NULL, fill = "°F")
}

charts$correlation_matrix <- function() {
  d <- as.data.frame(as.table(cor(mtcars)), responseName = "r")
  ggplot(d, aes(Var1, Var2, fill = r)) +
    geom_tile(color = "white", linewidth = 0.8) +
    geom_text(aes(label = sprintf("%.1f", r), color = abs(r) > 0.65), size = 3) +
    scale_fill_gradient2(low = pal[8], mid = "#efefef", high = blue, limits = c(-1, 1)) +
    scale_color_manual(values = c("FALSE" = "#191919", "TRUE" = "white"), guide = "none") +
    coord_equal() + theme(legend.position = "right") +
    labs(title = "Correlation matrix", x = NULL, y = NULL)
}

## 5. Change over time
charts$line <- function()
  ggplot(economics, aes(date, unemploy / 1000)) +
    geom_line(color = blue, linewidth = 0.8) +
    labs(title = "Line chart", subtitle = "US unemployment", x = NULL, y = "Millions of people")

charts$multi_line <- function()
  ggplot(Orange, aes(age, circumference, color = factor(as.integer(as.character(Tree))))) +
    geom_line(linewidth = 0.8) + geom_point(size = 2.5) +
    scale_color_manual(values = pal) +
    labs(title = "Multiple line chart", subtitle = "Growth of five orange trees",
         x = "Age (days)", y = "Circumference (mm)", color = "Tree")

charts$area <- function()
  ggplot(economics, aes(date, psavert)) +
    geom_area(fill = blue, alpha = 0.3) + geom_line(color = blue, linewidth = 0.8) +
    labs(title = "Area chart", subtitle = "US personal savings rate", x = NULL, y = "Percent")

charts$stacked_area <- function() {
  d <- as.data.frame(as.table(WorldPhones), responseName = "phones")
  d$year <- as.integer(as.character(d$Var1))
  keep <- c("N.Amer", "Europe", "Asia")
  d$region <- factor(ifelse(d$Var2 %in% keep, as.character(d$Var2), "Other"),
                     levels = c(keep, "Other"))
  d <- aggregate(phones ~ year + region, d, sum)
  ggplot(d, aes(year, phones / 1000, fill = region)) +
    geom_area(color = "white", linewidth = 0.6) +
    scale_fill_manual(values = c(pal[1:3], "#999999")) +
    labs(title = "Stacked area chart", subtitle = "Telephones by region",
         x = NULL, y = "Millions", fill = NULL)
}

charts$step <- function()
  ggplot(head(economics, 36), aes(date, uempmed)) +
    geom_step(color = blue, linewidth = 0.8) +
    labs(title = "Step chart", subtitle = "Median weeks unemployed", x = NULL, y = "Weeks")

charts$ribbon <- function() {
  d <- data.frame(year = 1875:1972, level = as.numeric(LakeHuron))
  ggplot(d, aes(year)) +
    geom_ribbon(aes(ymin = level - 1, ymax = level + 1), fill = seq_low) +
    geom_line(aes(y = level), color = blue, linewidth = 0.8) +
    labs(title = "Ribbon plot", subtitle = "Lake Huron level, with a band of 1 foot either side",
         x = NULL, y = "Feet")
}

charts$path <- function()
  ggplot(economics, aes(unemploy / pop, psavert, color = as.numeric(format(date, "%Y")))) +
    geom_path(linewidth = 0.8) +
    scale_color_gradient(low = "#84b9f3", high = seq_high, breaks = c(1970, 1990, 2010)) +
    labs(title = "Path (connected) plot", subtitle = "Two measures traced through time",
         x = "Unemployed share of population", y = "Savings rate (%)", color = "Year")

charts$gantt <- function() {
  d <- data.frame(task = c("Plan", "Design", "Build", "Test", "Launch"),
                  start = as.Date("2026-01-01") + c(0, 10, 25, 50, 70),
                  end   = as.Date("2026-01-01") + c(14, 30, 60, 72, 80))
  ggplot(d, aes(x = start, xend = end, y = reorder(task, -as.numeric(start)), yend = task)) +
    geom_segment(linewidth = 8, color = blue) +
    labs(title = "Gantt chart", subtitle = "Simulated data", x = NULL, y = NULL)
}

## 6. Uncertainty and statistics
charts$error_bars <- function() {
  d <- do.call(rbind, lapply(split(ToothGrowth, ToothGrowth[c("supp", "dose")]), function(g)
    data.frame(supp = g$supp[1], dose = g$dose[1], mean = mean(g$len),
               se = sd(g$len) / sqrt(nrow(g)))))
  dodge <- position_dodge(width = 0.3)
  ggplot(d, aes(factor(dose), mean, color = supp, group = supp)) +
    geom_line(position = dodge, linewidth = 0.8) +
    geom_errorbar(aes(ymin = mean - se, ymax = mean + se), width = 0.15, position = dodge) +
    geom_point(size = 3, position = dodge) +
    scale_color_manual(values = pal, labels = c(OJ = "Orange juice", VC = "Vitamin C")) +
    labs(title = "Means with error bars", subtitle = "Guinea pig tooth growth, mean and standard error",
         x = "Dose (mg/day)", y = "Tooth length", color = NULL)
}

charts$forest <- function() {
  fit <- lm(mpg ~ wt + hp + qsec + am, mtcars)
  ci <- confint(fit)[-1, ]
  d <- data.frame(term = c("Weight", "Horsepower", "Quarter-mile time", "Manual gearbox"),
                  est = coef(fit)[-1], lo = ci[, 1], hi = ci[, 2])
  ggplot(d, aes(est, reorder(term, est))) +
    geom_vline(xintercept = 0, color = "#999999") +
    geom_linerange(aes(xmin = lo, xmax = hi), color = blue, linewidth = 0.8) +
    geom_point(color = blue, size = 3.5) +
    labs(title = "Forest (coefficient) plot", subtitle = "Effect on mpg with 95% confidence interval",
         x = "Change in mpg per unit", y = NULL)
}

if (requireNamespace("survival", quietly = TRUE)) {
  charts$kaplan_meier <- function() {
    fit <- survival::survfit(survival::Surv(time, status) ~ sex, data = survival::lung)
    s <- summary(fit, times = c(0, sort(unique(survival::lung$time))), extend = FALSE)
    d <- data.frame(time = s$time, surv = s$surv, cens = s$n.censor,
                    sex = ifelse(s$strata == "sex=1", "Male", "Female"))
    ggplot(d, aes(time, surv, color = sex)) +
      geom_step(linewidth = 0.8) +
      geom_point(data = d[d$cens > 0, ], shape = 3, size = 2) +
      scale_color_manual(values = pal) + ylim(0, 1) +
      labs(title = "Kaplan-Meier survival curve", subtitle = "Lung cancer data; + = censored",
           x = "Days", y = "Survival probability", color = NULL)
  }
}

charts$function_curve <- function()
  ggplot(data.frame(x = c(-4, 4)), aes(x)) +
    stat_function(fun = dnorm, geom = "area", xlim = c(-1.96, 1.96), fill = seq_low) +
    stat_function(fun = dnorm, color = blue, linewidth = 0.8) +
    labs(title = "Function curve", subtitle = "Normal density; shaded area = 95%",
         x = "z", y = "Density")

## 7. Maps, surfaces and layouts
charts$raster <- function() {
  d <- expand.grid(x = seq_len(nrow(volcano)), y = seq_len(ncol(volcano)))
  d$height <- as.vector(volcano)
  ggplot(d, aes(x, y, fill = height)) +
    geom_raster() + coord_equal(expand = FALSE) +
    scale_fill_gradient(low = seq_low, high = seq_high) +
    labs(title = "Raster image", subtitle = "Maungawhau volcano", x = NULL, y = NULL,
         fill = "Metres")
}

if (requireNamespace("maps", quietly = TRUE)) {
  charts$map <- function() {
    arrests <- transform(USArrests, region = tolower(rownames(USArrests)))
    states <- map_data("state")
    states$murder <- arrests$Murder[match(states$region, arrests$region)]
    ggplot(states, aes(long, lat, group = group, fill = murder)) +
      geom_polygon(color = "white", linewidth = 0.3) +
      coord_quickmap() + no_axes +
      scale_fill_gradient(low = seq_low, high = seq_high) +
      labs(title = "Choropleth map", subtitle = "Murder arrests per 100,000, 1973", fill = NULL)
  }
} else message('Skipping map: run install.packages("maps") to include it')

charts$vector_field <- function() {
  d <- expand.grid(x = -5:5, y = -5:5)
  ggplot(d, aes(x, y, xend = x - y / 8, yend = y + x / 8)) +
    geom_segment(arrow = arrow(length = unit(0.06, "inches")), color = blue) +
    coord_equal() + labs(title = "Vector field", subtitle = "Rotation around the origin")
}

charts$facets <- function()
  ggplot(mpg, aes(displ, hwy)) +
    geom_point(color = blue, alpha = 0.6) + facet_wrap(~class, nrow = 2) +
    labs(title = "Small multiples (facets)", x = "Engine size (L)", y = "Highway mpg")

# ---- Save the charts --------------------------------------------------------
save_charts <- function(which = names(charts)) {
  unknown <- setdiff(which, names(charts))
  if (length(unknown))
    stop("Unknown chart: ", paste(unknown, collapse = ", "),
         "\nAvailable: ", paste(names(charts), collapse = ", "), call. = FALSE)
  dir.create(plot_dir, showWarnings = FALSE)
  built <- lapply(charts[which], function(f) f())
  for (name in which) {
    file <- file.path(plot_dir, paste0(name, ".png"))
    ggsave(file, built[[name]], width = width_in, height = height_in, dpi = dpi)
    message("Saved ", file)
  }
  if (setequal(which, names(charts))) {
    pdf(file.path(plot_dir, "all_charts.pdf"), width = width_in, height = height_in)
    on.exit(dev.off())
    for (p in built) print(p)
  }
  message(length(which), " charts saved in ", normalizePath(plot_dir))
}

# Runs automatically with Rscript; in RStudio call save_charts() yourself.
if (!interactive()) {
  args <- commandArgs(trailingOnly = TRUE)
  save_charts(if (length(args)) args else names(charts))
}
