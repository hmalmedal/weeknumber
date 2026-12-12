# A Class for Week Numbers

A class for week numbers, according to ISO 8601.

## Documentation

- <https://hmalmedal.github.io/weeknumber/>

## Installation

Install from [GitHub](https://github.com/hmalmedal/weeknumber):

``` r

remotes::install_github("hmalmedal/weeknumber")
```

## Examples

Use
[`as_weeknumber()`](https://hmalmedal.github.io/weeknumber/reference/as_weeknumber.md)
to convert ISO week strings, factors, dates, date-times, or numeric
offsets. Week zero is `2000-W01`, starting on Monday, 3 January 2000.

``` r

library(weeknumber)
as_weeknumber(c(-1:1, 51:52, NA))
#> <weeknumber[6]>
#> [1] 1999-W52 2000-W01 2000-W02 2000-W52 2001-W01 <NA>
as_weeknumber("2000-W01")
#> <weeknumber[1]>
#> [1] 2000-W01
as_weeknumber(as.Date("2000-12-28"))
#> <weeknumber[1]>
#> [1] 2000-W52
```

For numeric offsets,
[`weeknumber()`](https://hmalmedal.github.io/weeknumber/reference/weeknumber.md)
accepts integers and doubles. The low-level constructor
[`new_weeknumber()`](https://hmalmedal.github.io/weeknumber/reference/new_weeknumber.md)
requires doubles.

Use
[`make_weeknumber()`](https://hmalmedal.github.io/weeknumber/reference/make_weeknumber.md)
for separate ISO year and week values. Invalid weeks produce `NA`. For
example, 2020 had 53 ISO weeks and 2019 had 52.

``` r

make_weeknumber(2000:2001, 4:5)
#> <weeknumber[2]>
#> [1] 2000-W04 2001-W05
make_weeknumber(2019:2020, 53)
#> <weeknumber[2]>
#> [1] <NA>     2020-W53
```

The ISO week-year can differ from the calendar year. The first three
days of January 2021 belonged to the last ISO week of 2020. Add a number
to shift a week or subtract two weeks to measure the distance between
them.

``` r

last <- as_weeknumber(as.Date("2021-01-01"))
last
#> <weeknumber[1]>
#> [1] 2020-W53
last + 1
#> <weeknumber[1]>
#> [1] 2021-W01
last - make_weeknumber(2020, 1)
#> [1] 52
```

Fractional offsets represent part of a week. Converting to a date gives
the containing day, while converting to a date-time retains the local
clock time.

``` r

half <- weeknumber(0.5)
as.Date(half)
#> [1] "2000-01-06"
as.POSIXct(half, tz = "UTC")
#> [1] "2000-01-06 12:00:00 UTC"
```

Extract the ISO year and week with
[`year_week()`](https://hmalmedal.github.io/weeknumber/reference/year_week.md).

``` r

x <- as_weeknumber(c(-1:1, 51:52, NA))
year_week(x)
#> $year
#> [1] 1999 2000 2000 2000 2001   NA
#> 
#> $week
#> [1] 52  1  2 52  1 NA
```

### Plotting weeks

Week numbers print as ISO year-week labels in a tibble.

``` r

set.seed(0)
library(tibble)
d <- tibble(
  x = seq(as_weeknumber("2000-W01"), as_weeknumber("2000-W09")),
  y = cumsum(rnorm(length(x)))
)
print(d)
#> # A tibble: 9 × 2
#>          x     y
#>     <week> <dbl>
#> 1 2000-W01 1.26 
#> 2 2000-W02 0.937
#> 3 2000-W03 2.27 
#> 4 2000-W04 3.54 
#> 5 2000-W05 3.95 
#> 6 2000-W06 2.41 
#> 7 2000-W07 1.49 
#> 8 2000-W08 1.19 
#> 9 2000-W09 1.18
```

After attaching `weeknumber`, ggplot2 selects the week scale
automatically.

``` r

library(ggplot2)
p <- ggplot(d, aes(x, y)) +
  geom_line()
print(p)
```

![](reference/figures/README-plot-1.png)

Use `n.breaks` to request an approximate number of ticks. For exact tick
locations and text, supply `breaks` and `labels` together.

``` r

p + scale_x_weeknumber(n.breaks = 3)
p + scale_x_weeknumber(
  breaks = make_weeknumber(2000, c(1, 5, 9)),
  labels = c("Start", "Middle", "End")
)
```
