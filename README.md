# GSoC 2026 test results for the `tourr` project

These are my results for the **Easy**, **Medium**, and **Hard** tasks for the GSoC 2026 [tourr: new PP indices based on scagnostics](https://github.com/rstats-gsoc/gsoc2026/wiki/tourr%3A-new-PP-indices-based-on-scagnostics) project.

- [Easy + Medium tasks](https://github.com/ggobi/tourr/pull/142)
- [Hard task](https://github.com/Tinarj/tourr_hard_task)

## Summary

For the Easy and Medium tasks, a new projection pursuit index, `skinny()`, was added based on the skinny scagnostic index from the `cassowaryr` package, and a vignette illustrating the use of this index with the jellyfish optimiser was written.

For the Hard task, daily 2025 index data were downloaded using the `yahoofinancer` R package, daily returns were computed, and a guided tour was generated using the `skinny()` index.

The goal of the Hard task was to explore whether some major market indices behaved similarly over the year and whether the skinny index could find elongated or narrow projection patterns in the return data.

### Data source

Daily market data were downloaded from Yahoo Finance using the `yahoofinancer` R package.

The following benchmark indices were used:

- **US:** `^GSPC`
- **China:** `000001.SS`
- **Japan:** `^N225`
- **UK:** `^FTSE`
- **Germany:** `^GDAXI`

### Data preparation

For each index:

- daily 2025 history was downloaded
- the `date` and `close` columns were kept
- missing values were removed

After that:

- all indices were joined by their common trading dates
- daily returns were calculated
- the return data were rescaled for use in the guided tour
- the guided tour history was saved using `save_history()`
- an animated GIF was rendered using `render_gif()`

## Tourr result

The animation below shows the guided tour generated using the `skinny()` index.

![](skinny_tour.gif)

## Code

The full R script is available [here](tourr_hard_task.R).


## Interpretation

The `skinny()` index favors projections in which the point cloud appears thin and elongated.

In this guided tour, the US and UK appear on the left in a similar direction, suggesting relatively similar behavior in this projection. China and Japan also appear relatively close to each other, while Germany appears more separated at the top. Overall, the selected indices seem to share some common behavior, but the skinny pattern is not strong enough here to conclude that all countries behaved the same or formed a clearly elongated structure.
