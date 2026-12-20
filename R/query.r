base.url = "https://et.water.ca.gov"
wsn.part = "StationWeb"

info.station.part = "StationWeb/GetStationByStationNumber"

data.station.part = "StationWeb/GetDataByStationNumber"
data.zipcode.station.part = "StationWeb/GetDataByStationZipCodes"
data.zipcode.spatial.part = "SpatialWeb/GetDataBySpatialZipCodes"
data.coordinates.spatial.part = "SpatialWeb/GetDataBySpatialCoordinates"
data.address.spatial.part = "SpatialWeb/GetDataByAddresses"

data.geo.part = "GeoStationWeb/GetDataByGeoStationZipCodes"

info.zipcode.station.part = "StationWeb/GetStationZipCodeInfoByZipCode"
info.zipcode.spatial.part = "SpatialWeb/GetSpatialZipCodeInfoByZipCode"

all.stations.part = "StationWeb/GetAllStations"
all.zipcodes.station.part = "StationWeb/GetAllStationsZipCodes"
all.zipcodes.spatial.part = "SpatialWeb/GetAllSpatialZipCodes"


#' Query CIMIS Data
#'
#' Query CIMIS data using the Web API.
#'
#' @param endpoint The REST endpoint to use for the query.
#' @param targets A vector of targets.
#' @param items a vector of data elements to retrieve.
#'   See `data_items()` for a complete list
#'   of possible data element values.
#' @param start.date Specifies the start date. The data format is
#'   `"yyyy-mm-dd"`.
#' @param end.date Specifies the end date. The data format is
#'   `"yyyy-mm-dd"`.
#' @param measure.unit The unit of measure may be either `"E"` for
#'   English units or `"M"` for metric units. The value of this
#'   parameter will affect data values in the response. For
#'   example, designating English units will result in temperature
#'   values being returned in Fahrenheit rather than Celsius.
#' @param prefer choose preferred data provider to satisfy the
#'   request ("WSN" or "SCS").
#' @return A `tibble` object.
#'
#' @importFrom stringr str_c str_to_upper str_subset
#' @importFrom purrr map imap keep
#' @importFrom curl curl_escape
#' @keywords internal
cimis_data = function(endpoint, targets, start.date, end.date, items,
  prefer = c("WSN", "SCS"), measure.unit = c("E", "M")) {

  prefer = match.arg(prefer, c("WSN", "SCS"), FALSE)

  measure.unit = match.arg(str_to_upper(measure.unit),
    c("E", "M"), FALSE)

  start.date = format(as.Date(start.date), format = "%Y-%m-%d")
  end.date = format(as.Date(end.date), format = "%Y-%m-%d")

  # split hourly and daily items
  all.items = keep(list(
    "false" = str_c(str_subset(items, "day"), collapse = ","),
    "true" = str_c(str_subset(items, "hly"), collapse = ",")
  ), nzchar)


  # format targets and parameters by endpoint
  if (identical(endpoint, data.station.part)) {
    station.targets = str_c(targets, collapse = ",")

    param.list = list(
      stationNbrs = station.targets,
      startDate = start.date,
      endDate = end.date,
      unitOfMeasure = measure.unit
    )

  } else if (endpoint %in% c(data.zipcode.station.part, data.zipcode.spatial.part)) {
    zipcode.targets = str_c(targets, collapse = ",")

    param.list = list(
      ZipCodes = zipcode.targets,
      startDate = start.date,
      endDate = end.date,
      unitOfMeasure = measure.unit
    )

  } else if (identical(endpoint, data.address.spatial.part)) {

    address.names = curl_escape(names(targets))
    address.strings = curl_escape(unname(targets))
    if (length(address.names) != length(address.strings)) {
      address.names = rep("", length(address.strings))
    }

    address.targets = str_c(
      sprintf("addr-name=%s,addr=%s", address.names, address.strings),
      collapse = ";"
    )

    param.list = list(
      addresses = address.targets,
      startDate = start.date,
      endDate = end.date,
      unitOfMeasure = measure.unit
    )

  } else if (identical(endpoint, data.coordinates.spatial.part)) {
    coordinate.targets = str_c(
      sprintf("lat=%f,lng=%f", targets[, 1], targets[, 2]),
      collapse = ";"
    )

    param.list = list(
      coordinates = coordinate.targets,
      startDate = start.date,
      endDate = end.date,
      unitOfMeasure = measure.unit
    )

  } else {
    stop("Endpoint ", shQuote(endpoint), " not recognized.")
  }

  url = imap(all.items,
    function(these.items, is.hourly) {
      extra.params = list(dataItems = these.items, isHourly = is.hourly)
      build_url(base.url, endpoint,
        params = c(param.list, extra.params))
    }
  )
  result = map(unname(url), basic_query)
  bind_rows(map(result, parse_record_set))
}


#' Basic Query
#'
#' Helper function for CIMIS query handling.
#'
#' @param url The query URL.
#' @return The parsed JSON string, as a list.
#'
#' @importFrom curl curl_fetch_memory parse_headers
#' @importFrom jsonlite fromJSON
#' @importFrom stringr str_replace_all
#' @keywords internal
basic_query = function(url) {
  if (!is_key_set())
    stop("No API key available. Specify key with \"set_key()\".")
  result = curl_fetch_memory(url, handle = cimir_handle())
  if (result$status_code != 200L)
    stop("CIMIS query failed with status ",
      parse_headers(result$headers)[1], "\n",
      parse(text = rawToChar(result$content)), "\n",
      "URL request: ", result$url,
      call. = FALSE)
  value = rawToChar(result$content)
  Encoding(value) = "UTF-8"
  # check if request was rejected
  if (str_detect(value, "Request Rejected")) {
    stop("The CIMIS API returned an error. ",
      "Check that your API key is correct.",
      "\n", "CIMIS error message:", "\n",
      value, call. = FALSE)
  }
  fromJSON(
    str_replace_all(value, c(":null" = ":[null]",
      ":\\[\\]" = ":\\[\\[\\]\\]")),
    simplifyDataFrame = FALSE)
  # can also replace [] with [[]] or [null]
}


#' cimir curl handle
#'
#' Get the handle for curl URL handling in cimir.
#'
#' @importFrom curl new_handle handle_setopt handle_setheaders
#' @keywords internal
cimir_handle = function() {
  h = new_handle()
  handle_setopt(h, connecttimeout = getOption("cimir.timeout"))
  if (!is_key_set())
    stop("No API key available. Specify key with \"set_key()\".",
      call. = FALSE)
  handle_setheaders(h,
    Accept = "application/json",
    "Ocp-Apim-Subscription-Key" = .store$get()
  )
  h
}


#' Build URL
#'
#' Build a URL from parts and parameters.
#'
#' @param ... URL parts.
#' @param params A named list of parameters.
#' @importFrom curl new_handle handle_setopt handle_setheaders
#' @keywords internal
build_url = function(..., params = NULL) {
  url = file.path(..., fsep = "/")

  if (!is.null(params)) {
    param.string = paste(names(params), unname(params),
      sep = "=", collapse = "&")
    paste(url, param.string, sep = "?")
  } else {
    url
  }
}
