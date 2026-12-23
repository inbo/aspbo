#' Check if a URL exists and is reachable
#'
#' Performs an HTTP GET request using `httr2` to verify whether a URL returns a
#' successful or redirect response (HTTP status code less than 400). Uses a
#' browser-like User-Agent and a 10-second timeout, returning `FALSE` if the
#' request fails or times out.
#'
#' @param url Character string. The URL to check.
#'
#' @return Logical scalar (`TRUE` if the URL returns an HTTP status code below
#'   400, `FALSE` otherwise or if an error occurs).
#'
#' @export
#'
#' @examples
#' \dontrun{
#' url_exists("https://faunabeheer.inbo.be/app/01_faunabeheer/?specie=Wild%20zwijn&gbifkey=7705930")
#' }
url_exists <- function(url) {
  tryCatch({
    resp <- httr2::request(url) |>
      httr2::req_user_agent("Mozilla/5.0") |>
      httr2::req_timeout(10) |>
      httr2::req_error(is_error = \(resp) FALSE) |> # don't throw an R error on 404/500
      httr2::req_perform()
    
    httr2::resp_status(resp) < 400
  }, error = function(e) FALSE)
}