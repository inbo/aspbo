#' Check that expected taxa are present in a dataset
#'
#' Runs a `testthat` unit test verifying that all specified GBIF `nubKey`s
#' appear in `data$nubKey`. If any keys are missing, their scientific names are
#' retrieved from GBIF via `rgbif::name_usage()` and included in the failure
#' message.
#'
#' @param expected_taxa A numeric or integer vector of GBIF `nubKey`s expected
#'   to be present in `data`.
#' @param data A data frame containing a `nubKey` column. Defaults to
#'   `merged_info_mpd`.
#'
#' @return Invisibly returns the result of `testthat::test_that()`.
#'
#' @importFrom purrr map_chr
#' @importFrom rgbif name_usage
#' @importFrom testthat expect_true test_that
#'
#' @examples
#' \dontrun{
#' check_expected_taxa(c(2376461))
#' check_expected_taxa(c(2376461, 5219404), data = my_taxa_df)
#' }

check_expected_taxa <- function(expected_taxa, data = merged_info_mpd) {
  missing_taxa <- setdiff(expected_taxa, data$nubKey)
  
  testthat::test_that("All expected taxa are present in the final dataset", {
    missing_msg <- if (length(missing_taxa) > 0) {
      missing_labels <- purrr::map_chr(missing_taxa, function(tk) {
        info <- rgbif::name_usage(key = tk)$data
        
        if (!is.null(info) && "scientificName" %in% names(info)) {
          paste0(tk, " (", info$scientificName, ")")
        } else {
          paste0(tk, " (scientificName not found)")
        }
      })
      
      paste("Missing taxa:", paste(missing_labels, collapse = ", "))
    } else {
      NULL
    }
    
    testthat::expect_true(
      length(missing_taxa) == 0,
      info = missing_msg
    )
  })
}