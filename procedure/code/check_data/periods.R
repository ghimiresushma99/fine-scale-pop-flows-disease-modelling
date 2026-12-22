# periods.R — one place for all period definitions (MITMA v1: 14 Feb 2020 – 9 May 2021)
# Sourced by 08_downscale_sections_periods.qmd, 09_run_all.R, 10_downscale_within.qmd, 11_periods_plot.qmd.
# Change dates HERE only. Check them against 11_periods_plot.qmd (mobility + cases) before running.
#
# Days left out: Catalan / national holidays, Easter weeks, Christmas, Diada (11 Sep), La Mercè (24 Sep, Barcelona).

days_in <- function(from, to, type, drop = character()) {
  d  <- seq(as.Date(from), as.Date(to), by = "day")
  we <- format(d, "%u") %in% c("6", "7")
  d  <- if (type == "weekend") d[we] else d[!we]
  d[!d %in% as.Date(drop)]
}

period_defs <- list(
  #        from          to            days left out                                     label
  P0  = list("2020-02-14", "2020-03-12", character(),                                   "Before COVID"),
  P1  = list("2020-03-23", "2020-04-30", c("2020-04-09", "2020-04-10", "2020-04-11",
                                           "2020-04-12", "2020-04-13"),                  "Lockdown"),
  P2  = list("2020-05-04", "2020-05-24", character(),                                   "De-escalation"),
  P2b = list("2020-09-14", "2020-10-09", c("2020-09-24"),                               "New normal (autumn)"),
  P3  = list("2020-10-19", "2020-11-20", character(),                                   "Second wave: bars/restaurants closed"),
  P4  = list("2021-01-11", "2021-02-12", character(),                                   "Third wave (Jan–Feb 2021)"),   # <- check policy dates
  P5  = list("2021-03-15", "2021-05-07", c("2021-03-29", "2021-03-30", "2021-03-31",
                                           "2021-04-01", "2021-04-02", "2021-04-03",
                                           "2021-04-04", "2021-04-05"),                  "Spring 2021, until end of state of alarm")
)

all_periods <- names(period_defs)

get_days <- function(period, day_type) {
  p <- period_defs[[period]]
  if (is.null(p)) stop("Unknown period: ", period)
  days_in(p[[1]], p[[2]], day_type, drop = p[[3]])
}

period_label <- function(period) period_defs[[period]][[4]]