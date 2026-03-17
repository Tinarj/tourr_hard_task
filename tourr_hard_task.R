# GSoC 2026 tourr hard task
# Daily 2025 index returns with skinny guided tour

library(tourr)
library(cassowaryr)
library(yahoofinancer)

skinny <- function() {
  function(mat) {
    cassowaryr::sc_skinny(mat[, 1], mat[, 2])
  }
}


get_index_df <- function(symbol, name) {
  x <- Index$new(symbol)$get_history(
    start = "2025-01-01",
    end = "2025-12-31",
    interval = "1d"
  )

  df <- data.frame(
    date = as.Date(x$date),
    close = as.numeric(x$close)
  )

  df <- na.omit(df)
  colnames(df)[2] <- name
  df
}


us_df      <- get_index_df("^GSPC", "US")
china_df   <- get_index_df("000001.SS", "China")
japan_df   <- get_index_df("^N225", "Japan")
uk_df      <- get_index_df("^FTSE", "UK")
germany_df <- get_index_df("^GDAXI", "Germany")


# merge on common dates
market_data <- list(
  us_df,
  china_df,
  japan_df,
  uk_df,
  germany_df
)

price_data <- market_data |>
  reduce(inner_join, by = "date") |>
  arrange(date)


# returns
return_data <- price_data |>
  mutate(
    across(
      -date,
      ~ .x / lag(.x) - 1
    )
  ) |>
  slice(-1)


tour_data <- return_data |> select(-1) |> rescale()



# save the guided tour history
tour_hist <- save_history(
  tour_data,
  tour_path = guided_tour(
    skinny()
  )
)

# animate the saved tour
animate_xy(
  tour_data,
  planned_tour(tour_hist),
  col = hcl.colors(nrow(tour_data), "viridis"),
  max_frames = 250
)


# save the animation as a gif
render_gif(
  data = tour_data,
  tour_path = planned_tour(tour_hist),
  display = display_xy(
    col = hcl.colors(nrow(tour_data), "viridis")
  ),
  gif_file = "skinny_tour.gif",
  apf = 1 / 45,
  frames = 250
)
