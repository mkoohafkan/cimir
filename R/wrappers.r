#' Query CIMIS Station Metadata
#'
#' Query CIMIS station metadata.
#'
#' @param station The station ID. If missing, metadata for all stations
#'   is returned.
#' @return A `tibble` object.
#'
#' @examples
#' if(is_key_set()) {
#'   cimis_station()
#'   cimis_zipcode()
#'   cimis_spatial_zipcode()
#' }
#' @importFrom purrr map
#' @importFrom dplyr as_tibble bind_rows
#' @export
cimis_station = function(station) {
  if (missing(station)) {
    url = build_url(base.url, all.stations.part)
  } else {
    url = map(station, function(s) {
      build_url(base.url, info.station.part,
        params = list(stationNbr = s))
    })
  }
  result = map(url, basic_query)
  bind_rows(map(result, parse_station_record_set))
}


#' @rdname cimis_station
#'
#' @param zipcode The (spatial) zip code. If missing, metadata for all
#'   stations is returned.
#'
#' @importFrom purrr map
#' @importFrom dplyr as_tibble bind_rows
#' @export
cimis_spatial_zipcode = function(zipcode) {
  if (missing(zipcode)) {
    url = build_url(base.url, all.zipcodes.spatial.part)
  } else {
    url = map(zipcode, function(z) {
      build_url(base.url, info.zipcode.spatial.part,
        params = list(zipCode = z))
    })
  }
  result = map(url, basic_query)
  bind_rows(map(result, parse_zipcode_record_set))
}


#' @rdname cimis_station
#'
#' @importFrom purrr map
#' @importFrom dplyr as_tibble
#' @export
cimis_zipcode = function(zipcode) {
  if (missing(zipcode)) {
    url = build_url(base.url, all.zipcodes.station.part)
  } else {
    url = map(zipcode, function(z) {
      build_url(base.url, info.zipcode.station.part,
        params = list(zipCode = z))
    })
  }
  result = map(url, basic_query)
  bind_rows(map(result, parse_zipcode_record_set))
}


#' Get CIMIS Data
#'
#' Download CIMIS data by station, zipcode, address, or coordinates.
#'
#' @param station.number A vector of station numbers.
#' @inheritParams cimis_data
#' @return A `tibble` object.
#'
#' @examples
#' if(is_key_set()) {
#'   cimis_data_by_station(station.number = 170, start.date = Sys.Date() - 4,
#'     end.date = Sys.Date() - 1)
#' }
#'
#' @export
cimis_data_by_station = function(station.number, start.date, end.date,
  items, measure.unit = c("E", "M")) {

  if (missing(items)) {
    items = default.daily.items
  }

  cimis_data(data.station.part, station.number,
    start.date, end.date, items, measure.unit = measure.unit)

}


#' @rdname cimis_data_by_station
#'
#' @param zipcode A vector of zipcodes.
#' @param type The data type to retrieve: station records ("station")
#'   or spatial estimates ("spatial").
#'
#' @export
cimis_data_by_zipcode = function(zipcode, start.date, end.date, items,
  measure.unit = c("E", "M"), type = c("station", "spatial")) {

  type = match.arg(type, c("station", "spatial"))

  if (missing(items)) {
    items = switch(type,
      station = default.daily.items,
      spatial = default.spatial.items
    )
  }

  endpoint = switch(type,
    "station" = data.zipcode.station.part,
    "spatial" = data.zipcode.spatial.part
  )

  cimis_data(endpoint, zipcode,
    start.date, end.date, items, measure.unit = measure.unit)

}


#' @rdname cimis_data_by_station
#'
#' @param coords A two-column matrix of latitudes and longitudes.
#'
#' @export
cimis_data_by_coordinates = function(coords, start.date, end.date, items,
  measure.unit = c("E", "M")) {

  if (missing(items)) {
    items = default.spatial.items
  }

  cimis_data(data.coordinates.spatial.part, coords,
    start.date, end.date, items, measure.unit = measure.unit)

}


#' @rdname cimis_data_by_station
#'
#' @param address A named vector or list of addresses.
#'
#' @export
cimis_data_by_address = function(address, start.date, end.date, items,
  measure.unit = c("E", "M")) {

  stop("Not implemented.")

  if (missing(items)) {
    items = default.spatial.items
  }

  cimis_data(data.address.spatial.part, address,
    start.date, end.date, items, measure.unit = measure.unit)

}