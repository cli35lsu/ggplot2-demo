[README.md](https://github.com/user-attachments/files/36939260/README.md)
# ggplot2 Chart Gallery

An R program that creates one example of each common ggplot2 chart type and
saves them as images. Use it to see what's available, then copy the code for
the chart you need.

## What's in this folder

| File | What it is |
|---|---|
| `ggplot_gallery.R` | The program |
| `plots/` | One PNG image per chart |
| `plots/all_charts.pdf` | Every chart in one PDF |
# ggplot2 Chart Gallery

An R program that creates one example of each common ggplot2 chart type and
saves them as images. Use it to see what's available, then copy the code for
the chart you need.

## What's in this folder

| File | What it is |
|---|---|
| `ggplot_gallery.R` | The program |
| `gallery.html` | Each chart beside its code; double-click to open in a browser |
| `plots/` | One PNG image per chart |
| `plots/all_charts.pdf` | Every chart in one PDF |

## What you need

- R (tested with R 4.5.1 and ggplot2 4.0.0)
- The `ggplot2` package, which the program installs if it's missing

The hexbin and map charts each need an extra package and are skipped without it.
To install both, run this in R:

```r
install.packages(c("hexbin", "maps"))
```

The Kaplan-Meier chart uses the `survival` package, which normally comes with R.

## How to run it

### In RStudio

1. Open `ggplot_gallery.R`.
2. Choose **Session > Set Working Directory > To Source File Location**.
3. Click **Source**.
4. In the Console, type one of these:

```r
charts$boxplot()                      # show one chart
names(charts)                         # list all chart names
save_charts()                         # save every chart
save_charts(c("boxplot", "heatmap"))  # save only some charts
```

### In Terminal

```bash
cd ~/"Documents/Forever LSU/claude/ggplot2-demo"
Rscript ggplot_gallery.R                  # save every chart
Rscript ggplot_gallery.R boxplot heatmap  # save only some charts
```

Images are saved in `plots`, inside the folder you run the program from. Running
it again replaces the earlier images. The PDF is only updated when you save every
chart.

## Using your own data

Each chart is a short function in `ggplot_gallery.R`. Copy the one you want, then
replace the data and column names. For example, to make a box plot from a CSV file:

```r
library(ggplot2)
my_data <- read.csv("my_file.csv")

ggplot(my_data, aes(group, value)) +
  geom_boxplot() +
  labs(title = "My box plot", x = NULL, y = "Value")
```

Here `group` and `value` are column names; change them to match your file.

## Changing the look

Near the top of `ggplot_gallery.R`:

- `width_in`, `height_in`, `dpi`: image size and sharpness
- `plot_dir`: where images are saved
- `pal`: chart colors
- `theme_set(...)`: fonts, gridlines and legend position

## About the data

The charts use example datasets that come with R and its packages. The waterfall
and Gantt charts use made-up numbers and are labelled "Simulated data".

## Charts and their code

Click a name to jump to its image and code. To run any snippet, first run the
[setup code](#setup-code) once.

- **Distribution of one variable:** [Histogram](#histogram), [Density plot](#density), [Frequency polygon](#frequency_polygon), [Dot plot](#dotplot), [Cumulative distribution (ECDF)](#ecdf), [Q-Q plot](#qq_plot)
- **Distribution across groups:** [Box plot](#boxplot), [Violin plot](#violin), [Jitter (strip) plot](#jitter)
- **Comparing amounts:** [Bar chart](#bar), [Horizontal bar chart](#horizontal_bar), [Grouped bar chart](#grouped_bar), [Stacked bar chart](#stacked_bar), [100% stacked bar chart](#percent_stacked_bar), [Lollipop chart](#lollipop), [Dumbbell chart](#dumbbell), [Diverging bar chart](#diverging_bar), [Pie chart](#pie), [Donut chart](#donut), [Polar bar (coxcomb) chart](#polar_bar), [Waterfall chart](#waterfall)
- **Relationships between variables:** [Scatter plot](#scatter), [Scatter plot with regression line](#scatter_with_trend), [Bubble chart](#bubble), [Labelled scatter plot](#text_labels), [2D histogram](#bin2d), [Hexbin plot](#hexbin), [2D density contours](#density_2d), [Filled contour plot](#filled_contour), [Heatmap](#heatmap), [Correlation matrix](#correlation_matrix)
- **Change over time:** [Line chart](#line), [Multiple line chart](#multi_line), [Area chart](#area), [Stacked area chart](#stacked_area), [Step chart](#step), [Ribbon plot](#ribbon), [Path (connected) plot](#path), [Gantt chart](#gantt)
- **Uncertainty and statistics:** [Means with error bars](#error_bars), [Forest (coefficient) plot](#forest), [Kaplan-Meier survival curve](#kaplan_meier), [Function curve](#function_curve)
- **Maps, surfaces and layouts:** [Raster image](#raster), [Choropleth map](#map), [Vector field](#vector_field), [Small multiples (facets)](#facets)

### Setup code

```r
library(ggplot2)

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
```

### Distribution of one variable

<a id="histogram"></a>

#### Histogram (`histogram`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/histogram.png" alt="Histogram" width="400"></td>
<td valign="top">

```r
ggplot(faithful, aes(waiting)) +
  geom_histogram(binwidth = 3, fill = blue, color = "white") +
  labs(title = "Histogram", subtitle = "Old Faithful: wait between eruptions",
       x = "Minutes", y = "Count")
```

</td>
</tr>
</table>

<a id="density"></a>

#### Density plot (`density`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/density.png" alt="Density plot" width="400"></td>
<td valign="top">

```r
ggplot(mpg2, aes(hwy, fill = drive, color = drive)) +
  geom_density(alpha = 0.3, linewidth = 0.8) +
  scale_fill_manual(values = pal) + scale_color_manual(values = pal) +
  labs(title = "Density plot", subtitle = "Highway mileage by drive type",
       x = "Highway mpg", y = "Density", fill = NULL, color = NULL)
```

</td>
</tr>
</table>

<a id="frequency_polygon"></a>

#### Frequency polygon (`frequency_polygon`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/frequency_polygon.png" alt="Frequency polygon" width="400"></td>
<td valign="top">

```r
ggplot(mpg2, aes(hwy, color = drive)) +
  geom_freqpoly(binwidth = 3, linewidth = 0.8) +
  scale_color_manual(values = pal) +
  labs(title = "Frequency polygon", x = "Highway mpg", y = "Count", color = NULL)
```

</td>
</tr>
</table>

<a id="dotplot"></a>

#### Dot plot (`dotplot`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/dotplot.png" alt="Dot plot" width="400"></td>
<td valign="top">

```r
ggplot(mtcars, aes(mpg)) +
  geom_dotplot(binwidth = 1, fill = blue, color = "white") +
  scale_y_continuous(NULL, breaks = NULL) +
  labs(title = "Dot plot", subtitle = "Each dot is one car", x = "Miles per gallon")
```

</td>
</tr>
</table>

<a id="ecdf"></a>

#### Cumulative distribution (ECDF) (`ecdf`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/ecdf.png" alt="Cumulative distribution (ECDF)" width="400"></td>
<td valign="top">

```r
ggplot(mpg2, aes(hwy, color = drive)) +
  stat_ecdf(linewidth = 0.8) +
  scale_color_manual(values = pal) +
  labs(title = "Cumulative distribution (ECDF)", x = "Highway mpg",
       y = "Share of cars at or below", color = NULL)
```

</td>
</tr>
</table>

<a id="qq_plot"></a>

#### Q-Q plot (`qq_plot`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/qq_plot.png" alt="Q-Q plot" width="400"></td>
<td valign="top">

```r
ggplot(mtcars, aes(sample = mpg)) +
  stat_qq_line(color = "#999999") + stat_qq(color = blue, size = 2.5) +
  labs(title = "Q-Q plot", subtitle = "Is mpg normally distributed?",
       x = "Theoretical quantiles", y = "Sample quantiles")
```

</td>
</tr>
</table>

### Distribution across groups

<a id="boxplot"></a>

#### Box plot (`boxplot`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/boxplot.png" alt="Box plot" width="400"></td>
<td valign="top">

```r
ggplot(mpg, aes(reorder(class, hwy, median), hwy)) +
  geom_boxplot(fill = seq_low, color = seq_high, width = 0.6) +
  labs(title = "Box plot", subtitle = "Highway mileage by vehicle class",
       x = NULL, y = "Highway mpg")
```

</td>
</tr>
</table>

<a id="violin"></a>

#### Violin plot (`violin`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/violin.png" alt="Violin plot" width="400"></td>
<td valign="top">

```r
ggplot(iris, aes(Species, Petal.Length)) +
  geom_violin(fill = seq_low, color = blue) +
  geom_boxplot(width = 0.08, color = seq_high, outlier.shape = NA) +
  labs(title = "Violin plot", subtitle = "With a small box plot inside",
       x = NULL, y = "Petal length (cm)")
```

</td>
</tr>
</table>

<a id="jitter"></a>

#### Jitter (strip) plot (`jitter`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/jitter.png" alt="Jitter (strip) plot" width="400"></td>
<td valign="top">

```r
ggplot(iris, aes(Species, Sepal.Length)) +
  geom_jitter(width = 0.15, height = 0, color = blue, alpha = 0.6, size = 2) +
  stat_summary(fun = mean, geom = "crossbar", width = 0.4, color = "#191919") +
  labs(title = "Jitter (strip) plot", subtitle = "Black bar = mean",
       x = NULL, y = "Sepal length (cm)")
```

</td>
</tr>
</table>

### Comparing amounts

<a id="bar"></a>

#### Bar chart (`bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/bar.png" alt="Bar chart" width="400"></td>
<td valign="top">

```r
ggplot(class_counts, aes(reorder(class, -n), n)) +
  geom_col(fill = blue, width = 0.65) +
  geom_text(aes(label = n), vjust = -0.5, color = "#666666") +
  scale_y_continuous(expand = expansion(mult = c(0.02, 0.1))) +
  labs(title = "Bar chart", subtitle = "Number of cars by class", x = NULL, y = "Cars")
```

</td>
</tr>
</table>

<a id="horizontal_bar"></a>

#### Horizontal bar chart (`horizontal_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/horizontal_bar.png" alt="Horizontal bar chart" width="400"></td>
<td valign="top">

```r
ggplot(class_counts, aes(n, reorder(class, n))) +
  geom_col(fill = blue, width = 0.65) +
  labs(title = "Horizontal bar chart", x = "Cars", y = NULL)
```

</td>
</tr>
</table>

<a id="grouped_bar"></a>

#### Grouped bar chart (`grouped_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/grouped_bar.png" alt="Grouped bar chart" width="400"></td>
<td valign="top">

```r
ggplot(cars, aes(cyl, fill = factor(gear))) +
  geom_bar(position = position_dodge2(preserve = "single", padding = 0.1), width = 0.7) +
  scale_y_continuous(breaks = seq(0, 12, 3)) +
  scale_fill_manual(values = pal) +
  labs(title = "Grouped bar chart", x = NULL, y = "Cars", fill = "Gears")
```

</td>
</tr>
</table>

<a id="stacked_bar"></a>

#### Stacked bar chart (`stacked_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/stacked_bar.png" alt="Stacked bar chart" width="400"></td>
<td valign="top">

```r
ggplot(cars, aes(cyl, fill = factor(gear))) +
  geom_bar(width = 0.6, color = "white", linewidth = 0.8) +
  scale_fill_manual(values = pal) +
  labs(title = "Stacked bar chart", x = NULL, y = "Cars", fill = "Gears")
```

</td>
</tr>
</table>

<a id="percent_stacked_bar"></a>

#### 100% stacked bar chart (`percent_stacked_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/percent_stacked_bar.png" alt="100% stacked bar chart" width="400"></td>
<td valign="top">

```r
ggplot(cars, aes(cyl, fill = factor(gear))) +
  geom_bar(position = "fill", width = 0.6, color = "white", linewidth = 0.8) +
  scale_y_continuous(labels = function(x) paste0(100 * x, "%")) +
  scale_fill_manual(values = pal) +
  labs(title = "100% stacked bar chart", x = NULL, y = "Share of cars", fill = "Gears")
```

</td>
</tr>
</table>

<a id="lollipop"></a>

#### Lollipop chart (`lollipop`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/lollipop.png" alt="Lollipop chart" width="400"></td>
<td valign="top">

```r
ggplot(head(cars[order(-cars$mpg), ], 12), aes(mpg, reorder(model, mpg))) +
  geom_segment(aes(x = 0, xend = mpg, yend = model), color = "#bbbbbb") +
  geom_point(color = blue, size = 4) +
  labs(title = "Lollipop chart", subtitle = "12 most efficient cars",
       x = "Miles per gallon", y = NULL)
```

</td>
</tr>
</table>

<a id="dumbbell"></a>

#### Dumbbell chart (`dumbbell`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/dumbbell.png" alt="Dumbbell chart" width="400"></td>
<td valign="top">

```r
d <- aggregate(cbind(cty, hwy) ~ class, mpg, mean)
ggplot(d, aes(y = reorder(class, hwy))) +
  geom_segment(aes(x = cty, xend = hwy, yend = class), color = "#bbbbbb", linewidth = 1.2) +
  geom_point(aes(cty, color = "City"), size = 4) +
  geom_point(aes(hwy, color = "Highway"), size = 4) +
  scale_color_manual(values = pal) +
  labs(title = "Dumbbell chart", subtitle = "Average city and highway mileage",
       x = "Miles per gallon", y = NULL, color = NULL)
```

</td>
</tr>
</table>

<a id="diverging_bar"></a>

#### Diverging bar chart (`diverging_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/diverging_bar.png" alt="Diverging bar chart" width="400"></td>
<td valign="top">

```r
d <- transform(cars, z = as.numeric(scale(mpg)))
ggplot(d, aes(z, reorder(model, z), fill = z > 0)) +
  geom_col(width = 0.7) +
  scale_fill_manual(values = c("TRUE" = blue, "FALSE" = pal[8]),
                    labels = c("TRUE" = "Above average", "FALSE" = "Below average")) +
  theme(axis.text.y = element_text(size = 7)) +
  labs(title = "Diverging bar chart", x = "Mileage (standard deviations from mean)",
       y = NULL, fill = NULL)
```

</td>
</tr>
</table>

<a id="pie"></a>

#### Pie chart (`pie`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/pie.png" alt="Pie chart" width="400"></td>
<td valign="top">

```r
d <- as.data.frame(table(cyl = cars$cyl), responseName = "n")
ggplot(d, aes("", n, fill = cyl)) +
  geom_col(width = 1, color = "white", linewidth = 1) +
  geom_text(aes(label = n), position = position_stack(vjust = 0.5), size = 5) +
  coord_polar(theta = "y") + scale_fill_manual(values = pal) + no_axes +
  labs(title = "Pie chart", subtitle = "Cars by number of cylinders", fill = NULL)
```

</td>
</tr>
</table>

<a id="donut"></a>

#### Donut chart (`donut`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/donut.png" alt="Donut chart" width="400"></td>
<td valign="top">

```r
d <- as.data.frame(table(cyl = cars$cyl), responseName = "n")
ggplot(d, aes(2, n, fill = cyl)) +
  geom_col(width = 1, color = "white", linewidth = 1) +
  geom_text(aes(label = n), position = position_stack(vjust = 0.5), size = 5) +
  coord_polar(theta = "y") + xlim(0.5, 2.5) +
  scale_fill_manual(values = pal) + no_axes +
  labs(title = "Donut chart", fill = NULL)
```

</td>
</tr>
</table>

<a id="polar_bar"></a>

#### Polar bar (coxcomb) chart (`polar_bar`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/polar_bar.png" alt="Polar bar (coxcomb) chart" width="400"></td>
<td valign="top">

```r
ggplot(class_counts, aes(class, n)) +
  geom_col(fill = blue, width = 0.9) + coord_polar(clip = "off") +
  labs(title = "Polar bar (coxcomb) chart", x = NULL, y = "Cars")
```

</td>
</tr>
</table>

<a id="waterfall"></a>

#### Waterfall chart (`waterfall`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/waterfall.png" alt="Waterfall chart" width="400"></td>
<td valign="top">

```r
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
```

</td>
</tr>
</table>

### Relationships between variables

<a id="scatter"></a>

#### Scatter plot (`scatter`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/scatter.png" alt="Scatter plot" width="400"></td>
<td valign="top">

```r
ggplot(iris, aes(Petal.Length, Petal.Width, color = Species, shape = Species)) +
  geom_point(size = 2.5, alpha = 0.8) + scale_color_manual(values = pal) +
  labs(title = "Scatter plot", x = "Petal length (cm)", y = "Petal width (cm)",
       color = NULL, shape = NULL)
```

</td>
</tr>
</table>

<a id="scatter_with_trend"></a>

#### Scatter plot with regression line (`scatter_with_trend`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/scatter_with_trend.png" alt="Scatter plot with regression line" width="400"></td>
<td valign="top">

```r
ggplot(mtcars, aes(wt, mpg)) +
  geom_point(color = blue, size = 2.5) +
  geom_smooth(method = "lm", formula = y ~ x, color = pal[2], fill = "#cccccc") +
  labs(title = "Scatter plot with regression line", subtitle = "Band = 95% confidence interval",
       x = "Weight (1000 lb)", y = "Miles per gallon")
```

</td>
</tr>
</table>

<a id="bubble"></a>

#### Bubble chart (`bubble`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/bubble.png" alt="Bubble chart" width="400"></td>
<td valign="top">

```r
ggplot(cars, aes(wt, mpg, size = hp)) +
  geom_point(shape = 21, fill = blue, color = "white", alpha = 0.7) +
  scale_size_area(max_size = 12) +
  labs(title = "Bubble chart", x = "Weight (1000 lb)", y = "Miles per gallon",
       size = "Horsepower")
```

</td>
</tr>
</table>

<a id="text_labels"></a>

#### Labelled scatter plot (`text_labels`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/text_labels.png" alt="Labelled scatter plot" width="400"></td>
<td valign="top">

```r
ggplot(cars, aes(wt, mpg, label = model)) +
  geom_point(color = blue, size = 2) +
  geom_text(vjust = -0.8, size = 3, check_overlap = TRUE) +
  scale_x_continuous(expand = expansion(mult = 0.12)) +
  labs(title = "Labelled scatter plot", subtitle = "Overlapping labels are dropped",
       x = "Weight (1000 lb)", y = "Miles per gallon")
```

</td>
</tr>
</table>

<a id="bin2d"></a>

#### 2D histogram (`bin2d`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/bin2d.png" alt="2D histogram" width="400"></td>
<td valign="top">

```r
ggplot(diamonds, aes(carat, price)) +
  geom_bin_2d(bins = 50) +
  scale_fill_gradient(low = seq_low, high = seq_high, transform = "log10") +
  labs(title = "2D histogram", subtitle = "About 54,000 diamonds; log color scale",
       x = "Carat", y = "Price (USD)", fill = "Count")
```

</td>
</tr>
</table>

<a id="hexbin"></a>

#### Hexbin plot (`hexbin`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/hexbin.png" alt="Hexbin plot" width="400"></td>
<td valign="top">

```r
ggplot(diamonds, aes(carat, price)) +
  geom_hex(bins = 40) +
  scale_fill_gradient(low = seq_low, high = seq_high, transform = "log10") +
  labs(title = "Hexbin plot", x = "Carat", y = "Price (USD)", fill = "Count")
```

</td>
</tr>
</table>

<a id="density_2d"></a>

#### 2D density contours (`density_2d`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/density_2d.png" alt="2D density contours" width="400"></td>
<td valign="top">

```r
ggplot(faithful, aes(eruptions, waiting)) +
  geom_point(color = "#999999", size = 1) + geom_density_2d(color = blue) +
  labs(title = "2D density contours", x = "Eruption length (min)", y = "Wait (min)")
```

</td>
</tr>
</table>

<a id="filled_contour"></a>

#### Filled contour plot (`filled_contour`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/filled_contour.png" alt="Filled contour plot" width="400"></td>
<td valign="top">

```r
ggplot(faithfuld, aes(eruptions, waiting, z = density)) +
  geom_contour_filled(bins = 8) +
  scale_fill_manual(values = colorRampPalette(c(seq_low, seq_high))(8)) +
  theme(legend.position = "right") +
  labs(title = "Filled contour plot", x = "Eruption length (min)", y = "Wait (min)",
       fill = "Density")
```

</td>
</tr>
</table>

<a id="heatmap"></a>

#### Heatmap (`heatmap`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/heatmap.png" alt="Heatmap" width="400"></td>
<td valign="top">

```r
d <- as.data.frame(as.table(tapply(airquality$Temp,
       list(Month = month.abb[airquality$Month], Day = airquality$Day), mean)),
       responseName = "temp")
d$Month <- factor(d$Month, levels = rev(month.abb[5:9]))
ggplot(d[!is.na(d$temp), ], aes(as.integer(as.character(Day)), Month, fill = temp)) +
  geom_tile(color = "white", linewidth = 0.6) +
  scale_fill_gradient(low = seq_low, high = seq_high) +
  labs(title = "Heatmap", subtitle = "New York daily temperature, 1973",
       x = "Day of month", y = NULL, fill = "°F")
```

</td>
</tr>
</table>

<a id="correlation_matrix"></a>

#### Correlation matrix (`correlation_matrix`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/correlation_matrix.png" alt="Correlation matrix" width="400"></td>
<td valign="top">

```r
d <- as.data.frame(as.table(cor(mtcars)), responseName = "r")
ggplot(d, aes(Var1, Var2, fill = r)) +
  geom_tile(color = "white", linewidth = 0.8) +
  geom_text(aes(label = sprintf("%.1f", r), color = abs(r) > 0.65), size = 3) +
  scale_fill_gradient2(low = pal[8], mid = "#efefef", high = blue, limits = c(-1, 1)) +
  scale_color_manual(values = c("FALSE" = "#191919", "TRUE" = "white"), guide = "none") +
  coord_equal() + theme(legend.position = "right") +
  labs(title = "Correlation matrix", x = NULL, y = NULL)
```

</td>
</tr>
</table>

### Change over time

<a id="line"></a>

#### Line chart (`line`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/line.png" alt="Line chart" width="400"></td>
<td valign="top">

```r
ggplot(economics, aes(date, unemploy / 1000)) +
  geom_line(color = blue, linewidth = 0.8) +
  labs(title = "Line chart", subtitle = "US unemployment", x = NULL, y = "Millions of people")
```

</td>
</tr>
</table>

<a id="multi_line"></a>

#### Multiple line chart (`multi_line`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/multi_line.png" alt="Multiple line chart" width="400"></td>
<td valign="top">

```r
ggplot(Orange, aes(age, circumference, color = factor(as.integer(as.character(Tree))))) +
  geom_line(linewidth = 0.8) + geom_point(size = 2.5) +
  scale_color_manual(values = pal) +
  labs(title = "Multiple line chart", subtitle = "Growth of five orange trees",
       x = "Age (days)", y = "Circumference (mm)", color = "Tree")
```

</td>
</tr>
</table>

<a id="area"></a>

#### Area chart (`area`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/area.png" alt="Area chart" width="400"></td>
<td valign="top">

```r
ggplot(economics, aes(date, psavert)) +
  geom_area(fill = blue, alpha = 0.3) + geom_line(color = blue, linewidth = 0.8) +
  labs(title = "Area chart", subtitle = "US personal savings rate", x = NULL, y = "Percent")
```

</td>
</tr>
</table>

<a id="stacked_area"></a>

#### Stacked area chart (`stacked_area`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/stacked_area.png" alt="Stacked area chart" width="400"></td>
<td valign="top">

```r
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
```

</td>
</tr>
</table>

<a id="step"></a>

#### Step chart (`step`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/step.png" alt="Step chart" width="400"></td>
<td valign="top">

```r
ggplot(head(economics, 36), aes(date, uempmed)) +
  geom_step(color = blue, linewidth = 0.8) +
  labs(title = "Step chart", subtitle = "Median weeks unemployed", x = NULL, y = "Weeks")
```

</td>
</tr>
</table>

<a id="ribbon"></a>

#### Ribbon plot (`ribbon`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/ribbon.png" alt="Ribbon plot" width="400"></td>
<td valign="top">

```r
d <- data.frame(year = 1875:1972, level = as.numeric(LakeHuron))
ggplot(d, aes(year)) +
  geom_ribbon(aes(ymin = level - 1, ymax = level + 1), fill = seq_low) +
  geom_line(aes(y = level), color = blue, linewidth = 0.8) +
  labs(title = "Ribbon plot", subtitle = "Lake Huron level, with a band of 1 foot either side",
       x = NULL, y = "Feet")
```

</td>
</tr>
</table>

<a id="path"></a>

#### Path (connected) plot (`path`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/path.png" alt="Path (connected) plot" width="400"></td>
<td valign="top">

```r
ggplot(economics, aes(unemploy / pop, psavert, color = as.numeric(format(date, "%Y")))) +
  geom_path(linewidth = 0.8) +
  scale_color_gradient(low = "#84b9f3", high = seq_high, breaks = c(1970, 1990, 2010)) +
  labs(title = "Path (connected) plot", subtitle = "Two measures traced through time",
       x = "Unemployed share of population", y = "Savings rate (%)", color = "Year")
```

</td>
</tr>
</table>

<a id="gantt"></a>

#### Gantt chart (`gantt`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/gantt.png" alt="Gantt chart" width="400"></td>
<td valign="top">

```r
d <- data.frame(task = c("Plan", "Design", "Build", "Test", "Launch"),
                start = as.Date("2026-01-01") + c(0, 10, 25, 50, 70),
                end   = as.Date("2026-01-01") + c(14, 30, 60, 72, 80))
ggplot(d, aes(x = start, xend = end, y = reorder(task, -as.numeric(start)), yend = task)) +
  geom_segment(linewidth = 8, color = blue) +
  labs(title = "Gantt chart", subtitle = "Simulated data", x = NULL, y = NULL)
```

</td>
</tr>
</table>

### Uncertainty and statistics

<a id="error_bars"></a>

#### Means with error bars (`error_bars`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/error_bars.png" alt="Means with error bars" width="400"></td>
<td valign="top">

```r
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
```

</td>
</tr>
</table>

<a id="forest"></a>

#### Forest (coefficient) plot (`forest`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/forest.png" alt="Forest (coefficient) plot" width="400"></td>
<td valign="top">

```r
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
```

</td>
</tr>
</table>

<a id="kaplan_meier"></a>

#### Kaplan-Meier survival curve (`kaplan_meier`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/kaplan_meier.png" alt="Kaplan-Meier survival curve" width="400"></td>
<td valign="top">

```r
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
```

</td>
</tr>
</table>

<a id="function_curve"></a>

#### Function curve (`function_curve`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/function_curve.png" alt="Function curve" width="400"></td>
<td valign="top">

```r
ggplot(data.frame(x = c(-4, 4)), aes(x)) +
  stat_function(fun = dnorm, geom = "area", xlim = c(-1.96, 1.96), fill = seq_low) +
  stat_function(fun = dnorm, color = blue, linewidth = 0.8) +
  labs(title = "Function curve", subtitle = "Normal density; shaded area = 95%",
       x = "z", y = "Density")
```

</td>
</tr>
</table>

### Maps, surfaces and layouts

<a id="raster"></a>

#### Raster image (`raster`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/raster.png" alt="Raster image" width="400"></td>
<td valign="top">

```r
d <- expand.grid(x = seq_len(nrow(volcano)), y = seq_len(ncol(volcano)))
d$height <- as.vector(volcano)
ggplot(d, aes(x, y, fill = height)) +
  geom_raster() + coord_equal(expand = FALSE) +
  scale_fill_gradient(low = seq_low, high = seq_high) +
  labs(title = "Raster image", subtitle = "Maungawhau volcano", x = NULL, y = NULL,
       fill = "Metres")
```

</td>
</tr>
</table>

<a id="map"></a>

#### Choropleth map (`map`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/map.png" alt="Choropleth map" width="400"></td>
<td valign="top">

```r
arrests <- transform(USArrests, region = tolower(rownames(USArrests)))
states <- map_data("state")
states$murder <- arrests$Murder[match(states$region, arrests$region)]
ggplot(states, aes(long, lat, group = group, fill = murder)) +
  geom_polygon(color = "white", linewidth = 0.3) +
  coord_quickmap() + no_axes +
  scale_fill_gradient(low = seq_low, high = seq_high) +
  labs(title = "Choropleth map", subtitle = "Murder arrests per 100,000, 1973", fill = NULL)
```

</td>
</tr>
</table>

<a id="vector_field"></a>

#### Vector field (`vector_field`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/vector_field.png" alt="Vector field" width="400"></td>
<td valign="top">

```r
d <- expand.grid(x = -5:5, y = -5:5)
ggplot(d, aes(x, y, xend = x - y / 8, yend = y + x / 8)) +
  geom_segment(arrow = arrow(length = unit(0.06, "inches")), color = blue) +
  coord_equal() + labs(title = "Vector field", subtitle = "Rotation around the origin")
```

</td>
</tr>
</table>

<a id="facets"></a>

#### Small multiples (facets) (`facets`)

<table>
<tr><th>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Chart&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</th><th>Code</th></tr>
<tr>
<td valign="top"><img src="plots/facets.png" alt="Small multiples (facets)" width="400"></td>
<td valign="top">

```r
ggplot(mpg, aes(displ, hwy)) +
  geom_point(color = blue, alpha = 0.6) + facet_wrap(~class, nrow = 2) +
  labs(title = "Small multiples (facets)", x = "Engine size (L)", y = "Highway mpg")
```

</td>
</tr>
</table>

## What you need

- R (tested with R 4.5.1 and ggplot2 4.0.0)
- The `ggplot2` package, which the program installs if it's missing

Two charts need an extra package and are skipped without it. They have not been
tested yet. To include them, run this in R:

```r
install.packages(c("hexbin", "maps"))
```

The Kaplan-Meier chart uses the `survival` package, which normally comes with R.

## How to run it

### In RStudio

1. Open `ggplot_gallery.R`.
2. Choose **Session > Set Working Directory > To Source File Location**.
3. Click **Source**.
4. In the Console, type one of these:

```r
charts$boxplot()                      # show one chart
names(charts)                         # list all chart names
save_charts()                         # save every chart
save_charts(c("boxplot", "heatmap"))  # save only some charts
```

### In Terminal

```bash
cd ~/"Documents/Forever LSU/claude/ggplot2-demo"
Rscript ggplot_gallery.R                  # save every chart
Rscript ggplot_gallery.R boxplot heatmap  # save only some charts
```

Images are saved in `plots`, inside the folder you run the program from. Running
it again replaces the earlier images. The PDF is only updated when you save every
chart.

## Chart names

| Group | Names |
|---|---|
| Distributions | `histogram`, `density`, `frequency_polygon`, `dotplot`, `ecdf`, `qq_plot` |
| Across groups | `boxplot`, `violin`, `jitter` |
| Comparing amounts | `bar`, `horizontal_bar`, `grouped_bar`, `stacked_bar`, `percent_stacked_bar`, `lollipop`, `dumbbell`, `diverging_bar`, `pie`, `donut`, `polar_bar`, `waterfall` |
| Relationships | `scatter`, `scatter_with_trend`, `bubble`, `text_labels`, `bin2d`, `hexbin`*, `density_2d`, `filled_contour`, `heatmap`, `correlation_matrix` |
| Over time | `line`, `multi_line`, `area`, `stacked_area`, `step`, `ribbon`, `path`, `gantt` |
| Statistics | `error_bars`, `forest`, `kaplan_meier`, `function_curve` |
| Other | `raster`, `map`*, `vector_field`, `facets` |

\* Needs an extra package (see above).

## Using your own data

Each chart is a short function in `ggplot_gallery.R`. Copy the one you want, then
replace the data and column names. For example, to make a box plot from a CSV file:

```r
library(ggplot2)
my_data <- read.csv("my_file.csv")

ggplot(my_data, aes(group, value)) +
  geom_boxplot() +
  labs(title = "My box plot", x = NULL, y = "Value")
```

Here `group` and `value` are column names; change them to match your file.

## Changing the look

Near the top of `ggplot_gallery.R`:

- `width_in`, `height_in`, `dpi`: image size and sharpness
- `plot_dir`: where images are saved
- `pal`: chart colors
- `theme_set(...)`: fonts, gridlines and legend position

## About the data

The charts use example datasets that come with R and its packages. The waterfall
and Gantt charts use made-up numbers and are labelled "Simulated data".
