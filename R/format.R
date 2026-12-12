#' @export
format.weeknumber <- function(x, ...) {
  if (vec_size(x) == 0) {
    return(vec_set_names(character(), names(x)))
  }

  yw <- year_week(x)

  year_format <- ifelse(!is.na(yw$year) & yw$year < 0, "%.0f", "%04.0f")
  y <- sprintf(year_format, yw$year)
  ww <- formatC(yw$week, width = 2, format = "d", flag = "0")

  out <- paste0(y, "-W", ww)
  out[!is.finite(vec_data(x))] <- NA
  vec_set_names(out, names(x))
}
