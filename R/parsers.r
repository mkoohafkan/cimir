provider.meta.names = c("Name", "Type", "Owner")
record.meta.names = c("Date", "Julian", "Hour", "Station",
  "Standard", "ZipCodes", "Coordinate", "Address", "Scope")


#' Parse Station Record
#'
#' Parse a JSON record for a single station into a tibble.
#'
#' @param record A JSON list structure.
#' @return A `tibble` object.
#'
#' @importFrom dplyr as_tibble
#' @importFrom purrr modify_at
#' @importFrom stringr str_c
#' @keywords internal
parse_station_record = function(record) {
  as_tibble(modify_at(record, "ZipCodes", function(x)
      str_c(unlist(x), collapse = ", ")))
}


#' Parse Station Record Set
#'
#' Parse a JSON record set for stations into a tibble.
#'
#' @param set A JSON list structure.
#' @return A `tibble` object.
#'
#' @importFrom dplyr as_tibble bind_rows mutate across ends_with all_of
#' @importFrom purrr map
#' @keywords internal
parse_station_record_set = function(set) {
  parsed_records = map(set[["Stations"]], parse_station_record)
  records = bind_rows(parsed_records)

  mutate(records,
    across(ends_with("Date"), function(x) as.Date(x, "%m/%d/%Y")),
    across(all_of(c("IsActive", "IsEtoStation")), as.logical)
  )
}


#' Parse ZipCode Record
#'
#' Parse a JSON record for a single zipcode into a tibble.
#'
#' @param record A JSON list structure.
#' @return A `tibble` object.
#'
#' @importFrom dplyr as_tibble
#' @keywords internal
parse_zipcode_record = function(record) {
  as_tibble(record)
}


#' Parse ZipCode Record Set
#'
#' Parse a JSON record set for zipcodes into a tibble.
#'
#' @param set A JSON list structure.
#' @return A `tibble` object.
#'
#' @importFrom dplyr as_tibble bind_rows mutate across ends_with all_of
#' @importFrom purrr map
#' @keywords internal
parse_zipcode_record_set = function(set) {
  parsed_records = map(set[["ZipCodes"]], parse_zipcode_record)
  records = bind_rows(parsed_records)

  mutate(records,
    across(ends_with("Date"), function(x) as.Date(x, "%m/%d/%Y")),
    across(all_of(c("IsActive")), as.logical)
  )
}


#' Parse Record
#'
#' Parse a JSON record containing one or more data items into a tibble.
#'
#' @param record A JSON list structure.
#' @return A `tibble` object.
#'
#' @importFrom dplyr as_tibble bind_rows bind_cols intersect setdiff
#' @importFrom purrr map
#' @keywords internal
parse_record = function(record) {
  meta.available = intersect(names(record), record.meta.names)
  data.available = setdiff(names(record), meta.available)

  meta.record = as_tibble(record[meta.available])
  items = map(record[data.available], as_tibble)
  bind_cols(meta.record, bind_rows(items, .id = "DataItem"))
}


#' Parse Record Set
#'
#' Parse a JSON record set into a tibble.
#'
#' @param set A JSON list structure.
#' @return A tibble `object`.
#'
#' @importFrom dplyr as_tibble bind_rows bind_cols
#'   mutate across all_of
#' @importFrom purrr map
#' @keywords internal
parse_record_set = function(set) {

  parsed_records = map(set[[c("Data", "Providers")]],
    function(provider) {
      meta.available = intersect(names(provider), provider.meta.names)
      data.available = intersect(names(provider), "Records")

      provider.meta = as_tibble(provider[meta.available])

      bind_cols(
        provider.meta,
        bind_rows(map(provider[[data.available]], parse_record))
      )
    })

  records = bind_rows(parsed_records)

  mutate(records, 
    across(all_of("Date"), as.Date),
    across(all_of("Julian"), as.integer),
    across(all_of("Value"), as.numeric)
  )
}
