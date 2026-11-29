#' @export
chooseOpsMethod.weeknumber <- function(x, y, mx, my, cl, reverse) {
  # Let vctrs use the common calendar type when base finds two Ops methods.
  inherits(y, c("Date", "POSIXt", "difftime"))
}

#' @export
vec_math.weeknumber <- function(.fn, .x, ...) {
  if (.fn %in% c("is.finite", "is.infinite", "is.nan")) {
    return(vec_math_base(.fn, .x, ...))
  }

  if (.fn %in% c("mean", "min", "max", "range", "cummin", "cummax",
                 "floor", "ceiling", "round", "trunc", "signif")) {
    return(new_weeknumber(vec_math_base(.fn, .x, ...)))
  }

  stop(sprintf("'%s' is not defined for weeknumber vectors", .fn), call. = FALSE)
}

#' @name internal
#' @method vec_arith weeknumber
#' @export
#' @export vec_arith.weeknumber
vec_arith.weeknumber <- function(op, x, y, ...) {
  UseMethod("vec_arith.weeknumber", y)
}

#' @method vec_arith.weeknumber default
#' @export
vec_arith.weeknumber.default <- function(op, x, y, ...) {
  stop_incompatible_op(op, x, y)
}

#' @method vec_arith.weeknumber weeknumber
#' @export
vec_arith.weeknumber.weeknumber <- function(op, x, y, ...) {
  switch(
    op,
    "-" = vec_arith_base(op, x, y),
    stop_incompatible_op(op, x, y)
  )
}

#' @method vec_arith.weeknumber numeric
#' @export
vec_arith.weeknumber.numeric <- function(op, x, y, ...) {
  switch(
    op,
    "+" = ,
    "-" = new_weeknumber(vec_arith_base(op, x, y)),
    stop_incompatible_op(op, x, y)
  )
}

#' @method vec_arith.numeric weeknumber
#' @export
vec_arith.numeric.weeknumber <- function(op, x, y, ...) {
  switch(
    op,
    "+" = new_weeknumber(vec_arith_base(op, x, y)),
    stop_incompatible_op(op, x, y)
  )
}

#' @method vec_arith.weeknumber MISSING
#' @export
vec_arith.weeknumber.MISSING <- function(op, x, y, ...) {
  switch(
    op,
    "+" = x,
    stop_incompatible_op(op, x, y)
  )
}
