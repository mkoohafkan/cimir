.key_store <- function() {
  .appkey <- NULL

  list(
    get = function() .appkey,
    set = function(value) .appkey <<- value
  )
}
.store <- .key_store()

set_last_plot <- function(value) .store$set(value)


last_plot <- function() .store$get()


#' Specify CIMIS API key
#'
#' Enter your CIMIS AppKey for web API data access.
#'
#' @param key A CIMIS AppKey.
#'
#' @examples
#' \dontrun{
#' set_key("YOUR-APP-KEY")
#' is_key_set()
#' remove_key()
#' }
#'
#' @export
set_key = function(key = NULL) {
  if (is.null(key) || !nzchar(key)) {
    stop("argument \"key\" is NULL or empty string")
  }
  .store$set(key)
  invisible(TRUE)
}

#' @rdname set_key
#'
#' @export
remove_key = function() {
  .store$set(NULL)
  invisible(TRUE)
}

#' @rdname set_key
#'
#' @export
is_key_set = function() {
  !is.null(.store$get())
}
