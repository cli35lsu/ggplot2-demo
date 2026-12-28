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
