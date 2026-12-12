# Coerce to week number class

Coerce an object to a `weeknumber` vector.

## Usage

``` r
as_weeknumber(x)
```

## Arguments

- x:

  An object.

## Value

A `weeknumber` vector.

## Details

Convert numbers, ISO week strings like `"2000-W01"`, factors, and
date-time objects to `weeknumber` values. Strings must contain an
integer year, `W` (optionally preceded by `-`), and a one- or two-digit
week. Invalid strings produce `NA`. Date-time inputs use their local
date. Casting to `Date` returns the calendar day containing the offset.
Casting a whole week number to a date-time gives Monday at midnight in
the target timezone. Fractional offsets give the corresponding local day
and time. A skipped local time becomes `NA`, and a repeated local time
uses its earlier occurrence.

## Examples

``` r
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
