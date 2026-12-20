# cimir coverage - 88.80%

| File | Lines | Covered | Coverage |
| --- | ---: | ---: | ---: |
| [R/authenticate.r](#rauthenticater) | 11 | 4 | 36.36% |
| [R/package.r](#rpackager) | 14 | 8 | 57.14% |
| [R/parsers.r](#rparsersr) | 31 | 31 | 100.00% |
| [R/query.r](#rqueryr) | 87 | 74 | 85.06% |
| [R/specs.r](#rspecsr) | 5 | 5 | 100.00% |
| [R/util.r](#rutilr) | 60 | 58 | 96.67% |
| [R/wrappers.r](#rwrappersr) | 42 | 42 | 100.00% |
| Total | 250 | 222 | 88.80% |

## R/authenticate.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | `.key_store <- function() {` |
| **2** | **!** | **`.appkey <- NULL`** |
| 3 |  |  |
| **4** | **!** | **`list(`** |
| **5** | **!** | **`get = function() .appkey,`** |
| **6** | **!** | **`set = function(value) .appkey <<- value`** |
| 7 |  | `)` |
| 8 |  | `}` |
| 9 |  | `.store <- .key_store()` |
| 10 |  |  |
| 11 |  |  |
| 12 |  | *`#' Specify CIMIS API key`* |
| 13 |  | *`#'`* |
| 14 |  | *`#' Enter your CIMIS AppKey for web API data access.`* |
| 15 |  | *`#'`* |
| 16 |  | *`#' @param key A CIMIS AppKey.`* |
| 17 |  | *`#'`* |
| 18 |  | *`#' @examples`* |
| 19 |  | *`#' \dontrun{`* |
| 20 |  | *`#' set_key("YOUR-APP-KEY")`* |
| 21 |  | *`#' is_key_set()`* |
| 22 |  | *`#' remove_key()`* |
| 23 |  | *`#' }`* |
| 24 |  | *`#'`* |
| 25 |  | *`#' @export`* |
| 26 |  | `set_key = function(key = NULL) {` |
| 27 | 2x | `if (is.null(key) \|\| !nzchar(key)) {` |
| **28** | **!** | **`stop("argument \"key\" is NULL or empty string")`** |
| 29 |  | `}` |
| 30 | 2x | `.store$set(key)` |
| 31 | 2x | `invisible(TRUE)` |
| 32 |  | `}` |
| 33 |  |  |
| 34 |  | *`#' @rdname set_key`* |
| 35 |  | *`#'`* |
| 36 |  | *`#' @export`* |
| 37 |  | `remove_key = function() {` |
| **38** | **!** | **`.store$set(NULL)`** |
| **39** | **!** | **`invisible(TRUE)`** |
| 40 |  | `}` |
| 41 |  |  |
| 42 |  | *`#' @rdname set_key`* |
| 43 |  | *`#'`* |
| 44 |  | *`#' @export`* |
| 45 |  | `is_key_set = function() {` |
| 46 | 38x | `!is.null(.store$get())` |
| 47 |  | `}` |

## R/package.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | *`#' cimir: Interface to CIMIS`* |
| 2 |  | *`#'`* |
| 3 |  | *`#' This package provides an R interface to the `* |
| 4 |  | *`#' [California Irrigation Management Information System](https://cimis.water.ca.gov)`* |
| 5 |  | *`#' (CIMIS) [Web API](https://et.water.ca.gov). In order to use `* |
| 6 |  | *`#' this package, you will need to `* |
| 7 |  | *`#' [create a CIMIS account](https://cimis.water.ca.gov/Auth/Register.aspx) `* |
| 8 |  | *`#' and request a web services AppKey. `* |
| 9 |  | *`#'`* |
| 10 |  | *`#' @section Package options:`* |
| 11 |  | *`#'`* |
| 12 |  | *`#' cimir uses the following [options()] to configure behavior:`* |
| 13 |  | *`#'`* |
| 14 |  | *`#' \itemize{`* |
| 15 |  | *``#'   \item `cimir.appkey`: The CIMIS AppKey to use for queries.``* |
| 16 |  | *``#'   \item `cimir.timeout`: The maximum time to wait for a response ``* |
| 17 |  | *`#'     from the CIMIS Web API.`* |
| 18 |  | *`#' }`* |
| 19 |  | *`#' Alternatively, the CIMIS App Key can be saved to an environment`* |
| 20 |  | *``#' variable `CIMIS_APPKEY`.``* |
| 21 |  | *`#'`* |
| 22 |  | *`#' @docType package`* |
| 23 |  | *`#' @name cimir`* |
| 24 |  | `"_PACKAGE"` |
| 25 |  |  |
| 26 |  |  |
| 27 |  | *`#' A tibble of data items and their names, classes, and providers.`* |
| 28 |  | *`#' @name dataitems`* |
| 29 |  | *`#' @docType data`* |
| 30 |  | *`#' @noRd`* |
| 31 |  | *`#' @keywords internal`* |
| 32 |  | `NULL` |
| 33 |  |  |
| 34 |  |  |
| 35 |  | `.onAttach = function(libname, pkgname) {` |
| 36 |  | *`# check for existing AppKey`* |
| 37 | 2x | `if (!is.null(options()[["cimir.appkey"]]) &&` |
| 38 | 2x | `nchar(options()[["cimir.appkey"]]) > 0L) {` |
| **39** | **!** | **`set_key(options()[["cimir.appkey"]])`** |
| **40** | **!** | **`packageStartupMessage("Using existing App Key from ",`** |
| **41** | **!** | **`'option "cimir.appkey".')`** |
| 42 | 2x | `} else if (nchar(Sys.getenv("CIMIS_APPKEY")) > 0L) {` |
| 43 | 2x | `set_key(Sys.getenv("CIMIS_APPKEY"))` |
| 44 | 2x | `packageStartupMessage("Using existing App Key from ",` |
| 45 | 2x | `'"CIMIS_APPKEY" environment variable.')` |
| 46 |  | `} else {` |
| **47** | **!** | **`remove_key()`** |
| **48** | **!** | **`packageStartupMessage('Set your CIMIS App Key with "set_key()".')`** |
| 49 |  | `}` |
| 50 | 2x | `if (is.null(options()[["cimir.timeout"]])) {` |
| 51 | 2x | `options(cimir.timeout = 30)` |
| 52 |  | `}` |
| 53 |  | `}` |
| 54 |  |  |
| 55 |  | `.onDetach = function(libname) {` |
| 56 |  | *`#delete authentication information`* |
| **57** | **!** | **`remove_key()`** |
| 58 |  | `}` |

## R/parsers.r


No missed lines.


## R/query.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | `base.url = "https://et.water.ca.gov"` |
| 2 |  | `wsn.part = "StationWeb"` |
| 3 |  |  |
| 4 |  | `info.station.part = "StationWeb/GetStationByStationNumber"` |
| 5 |  |  |
| 6 |  | `data.station.part = "StationWeb/GetDataByStationNumber"` |
| 7 |  | `data.zipcode.station.part = "StationWeb/GetDataByStationZipCodes"` |
| 8 |  | `data.zipcode.spatial.part = "SpatialWeb/GetDataBySpatialZipCodes"` |
| 9 |  | `data.coordinates.spatial.part = "SpatialWeb/GetDataBySpatialCoordinates"` |
| 10 |  | `data.address.spatial.part = "SpatialWeb/GetDataByAddresses"` |
| 11 |  |  |
| 12 |  | `data.geo.part = "GeoStationWeb/GetDataByGeoStationZipCodes"` |
| 13 |  |  |
| 14 |  | `info.zipcode.station.part = "StationWeb/GetStationZipCodeInfoByZipCode"` |
| 15 |  | `info.zipcode.spatial.part = "SpatialWeb/GetSpatialZipCodeInfoByZipCode"` |
| 16 |  |  |
| 17 |  | `all.stations.part = "StationWeb/GetAllStations"` |
| 18 |  | `all.zipcodes.station.part = "StationWeb/GetAllStationsZipCodes"` |
| 19 |  | `all.zipcodes.spatial.part = "SpatialWeb/GetAllSpatialZipCodes"` |
| 20 |  |  |
| 21 |  |  |
| 22 |  | *`#' Query CIMIS Data`* |
| 23 |  | *`#'`* |
| 24 |  | *`#' Query CIMIS data using the Web API.`* |
| 25 |  | *`#'`* |
| 26 |  | *`#' @param endpoint The REST endpoint to use for the query.`* |
| 27 |  | *`#' @param targets A vector of targets.`* |
| 28 |  | *`#' @param items a vector of data elements to retrieve.`* |
| 29 |  | *``#'   See `data_items()` for a complete list``* |
| 30 |  | *`#'   of possible data element values.`* |
| 31 |  | *`#' @param start.date Specifies the start date. The data format is`* |
| 32 |  | *``#'   `"yyyy-mm-dd"`.``* |
| 33 |  | *`#' @param end.date Specifies the end date. The data format is`* |
| 34 |  | *``#'   `"yyyy-mm-dd"`.``* |
| 35 |  | *``#' @param measure.unit The unit of measure may be either `"E"` for``* |
| 36 |  | *``#'   English units or `"M"` for metric units. The value of this``* |
| 37 |  | *`#'   parameter will affect data values in the response. For`* |
| 38 |  | *`#'   example, designating English units will result in temperature`* |
| 39 |  | *`#'   values being returned in Fahrenheit rather than Celsius.`* |
| 40 |  | *`#' @param prefer choose preferred data provider to satisfy the`* |
| 41 |  | *`#'   request ("WSN" or "SCS").`* |
| 42 |  | *``#' @return A `tibble` object.``* |
| 43 |  | *`#'`* |
| 44 |  | *`#' @importFrom stringr str_c str_to_upper str_subset`* |
| 45 |  | *`#' @importFrom purrr map imap keep`* |
| 46 |  | *`#' @importFrom curl curl_escape`* |
| 47 |  | *`#' @keywords internal`* |
| 48 |  | `cimis_data = function(endpoint, targets, start.date, end.date, items,` |
| 49 |  | `prefer = c("WSN", "SCS"), measure.unit = c("E", "M")) {` |
| 50 |  |  |
| 51 | 7x | `prefer = match.arg(prefer, c("WSN", "SCS"), FALSE)` |
| 52 |  |  |
| 53 | 7x | `measure.unit = match.arg(str_to_upper(measure.unit),` |
| 54 | 7x | `c("E", "M"), FALSE)` |
| 55 |  |  |
| 56 | 7x | `start.date = format(as.Date(start.date), format = "%Y-%m-%d")` |
| 57 | 7x | `end.date = format(as.Date(end.date), format = "%Y-%m-%d")` |
| 58 |  |  |
| 59 |  | *`# split hourly and daily items`* |
| 60 | 7x | `all.items = keep(list(` |
| 61 | 7x | `"false" = str_c(str_subset(items, "day"), collapse = ","),` |
| 62 | 7x | `"true" = str_c(str_subset(items, "hly"), collapse = ",")` |
| 63 | 7x | `), nzchar)` |
| 64 |  |  |
| 65 |  |  |
| 66 |  | *`# format targets and parameters by endpoint`* |
| 67 | 7x | `if (identical(endpoint, data.station.part)) {` |
| 68 | 2x | `station.targets = str_c(targets, collapse = ",")` |
| 69 |  |  |
| 70 | 2x | `param.list = list(` |
| 71 | 2x | `stationNbrs = station.targets,` |
| 72 | 2x | `startDate = start.date,` |
| 73 | 2x | `endDate = end.date,` |
| 74 | 2x | `unitOfMeasure = measure.unit` |
| 75 |  | `)` |
| 76 |  |  |
| 77 | 5x | `} else if (endpoint %in% c(data.zipcode.station.part, data.zipcode.spatial.part)) {` |
| 78 | 2x | `zipcode.targets = str_c(targets, collapse = ",")` |
| 79 |  |  |
| 80 | 2x | `param.list = list(` |
| 81 | 2x | `ZipCodes = zipcode.targets,` |
| 82 | 2x | `startDate = start.date,` |
| 83 | 2x | `endDate = end.date,` |
| 84 | 2x | `unitOfMeasure = measure.unit` |
| 85 |  | `)` |
| 86 |  |  |
| 87 | 3x | `} else if (identical(endpoint, data.address.spatial.part)) {` |
| 88 |  |  |
| 89 | 2x | `address.names = curl_escape(names(targets))` |
| 90 | 2x | `address.strings = curl_escape(unname(targets))` |
| 91 | 2x | `if (length(address.names) != length(address.strings)) {` |
| 92 | 1x | `address.names = rep("", length(address.strings))` |
| 93 |  | `}` |
| 94 |  |  |
| 95 | 2x | `address.targets = str_c(` |
| 96 | 2x | `sprintf("addr-name=%s,addr=%s", address.names, address.strings),` |
| 97 | 2x | `collapse = ";"` |
| 98 |  | `)` |
| 99 |  |  |
| 100 | 2x | `param.list = list(` |
| 101 | 2x | `addresses = address.targets,` |
| 102 | 2x | `startDate = start.date,` |
| 103 | 2x | `endDate = end.date,` |
| 104 | 2x | `unitOfMeasure = measure.unit` |
| 105 |  | `)` |
| 106 |  |  |
| 107 | 1x | `} else if (identical(endpoint, data.coordinates.spatial.part)) {` |
| 108 | 1x | `coordinate.targets = str_c(` |
| 109 | 1x | `sprintf("lat=%f,lng=%f", targets[, 1], targets[, 2]),` |
| 110 | 1x | `collapse = ";"` |
| 111 |  | `)` |
| 112 |  |  |
| 113 | 1x | `param.list = list(` |
| 114 | 1x | `coordinates = coordinate.targets,` |
| 115 | 1x | `startDate = start.date,` |
| 116 | 1x | `endDate = end.date,` |
| 117 | 1x | `unitOfMeasure = measure.unit` |
| 118 |  | `)` |
| 119 |  |  |
| 120 |  | `} else {` |
| **121** | **!** | **`stop("Endpoint ", shQuote(endpoint), " not recognized.")`** |
| 122 |  | `}` |
| 123 |  |  |
| 124 | 7x | `url = imap(all.items,` |
| 125 | 7x | `function(these.items, is.hourly) {` |
| 126 | 8x | `extra.params = list(dataItems = these.items, isHourly = is.hourly)` |
| 127 | 8x | `build_url(base.url, endpoint,` |
| 128 | 8x | `params = c(param.list, extra.params))` |
| 129 |  | `}` |
| 130 |  | `)` |
| 131 | 7x | `result = map(unname(url), basic_query)` |
| 132 | 7x | `bind_rows(map(result, parse_record_set))` |
| 133 |  | `}` |
| 134 |  |  |
| 135 |  |  |
| 136 |  | *`#' Basic Query`* |
| 137 |  | *`#'`* |
| 138 |  | *`#' Helper function for CIMIS query handling.`* |
| 139 |  | *`#'`* |
| 140 |  | *`#' @param url The query URL.`* |
| 141 |  | *`#' @return The parsed JSON string, as a list.`* |
| 142 |  | *`#'`* |
| 143 |  | *`#' @importFrom curl curl_fetch_memory parse_headers`* |
| 144 |  | *`#' @importFrom jsonlite fromJSON`* |
| 145 |  | *`#' @importFrom stringr str_replace_all`* |
| 146 |  | *`#' @keywords internal`* |
| 147 |  | `basic_query = function(url) {` |
| 148 | 19x | `if (!is_key_set())` |
| **149** | **!** | **`stop("No API key available. Specify key with \"set_key()\".")`** |
| 150 | 19x | `result = curl_fetch_memory(url, handle = cimir_handle())` |
| 151 | 19x | `if (result$status_code != 200L)` |
| **152** | **!** | **`stop("CIMIS query failed with status ",`** |
| **153** | **!** | **`parse_headers(result$headers)[1], "\n",`** |
| **154** | **!** | **`parse(text = rawToChar(result$content)), "\n",`** |
| **155** | **!** | **`"URL request: ", result$url,`** |
| **156** | **!** | **`call. = FALSE)`** |
| 157 | 19x | `value = rawToChar(result$content)` |
| 158 | 19x | `Encoding(value) = "UTF-8"` |
| 159 |  | *`# check if request was rejected`* |
| 160 | 19x | `if (str_detect(value, "Request Rejected")) {` |
| **161** | **!** | **`stop("The CIMIS API returned an error. ",`** |
| **162** | **!** | **`"Check that your API key is correct.",`** |
| **163** | **!** | **`"\n", "CIMIS error message:", "\n",`** |
| **164** | **!** | **`value, call. = FALSE)`** |
| 165 |  | `}` |
| 166 | 19x | `fromJSON(` |
| 167 | 19x | `str_replace_all(value, c(":null" = ":[null]",` |
| 168 |  | `":\\[\\]" = ":\\[\\[\\]\\]")),` |
| 169 | 19x | `simplifyDataFrame = FALSE)` |
| 170 |  | *`# can also replace [] with [[]] or [null]`* |
| 171 |  | `}` |
| 172 |  |  |
| 173 |  |  |
| 174 |  | *`#' cimir curl handle`* |
| 175 |  | *`#'`* |
| 176 |  | *`#' Get the handle for curl URL handling in cimir.`* |
| 177 |  | *`#'`* |
| 178 |  | *`#' @importFrom curl new_handle handle_setopt handle_setheaders`* |
| 179 |  | *`#' @keywords internal`* |
| 180 |  | `cimir_handle = function() {` |
| 181 | 19x | `h = new_handle()` |
| 182 | 19x | `handle_setopt(h, connecttimeout = getOption("cimir.timeout"))` |
| 183 | 19x | `if (!is_key_set())` |
| **184** | **!** | **`stop("No API key available. Specify key with \"set_key()\".",`** |
| **185** | **!** | **`call. = FALSE)`** |
| 186 | 19x | `handle_setheaders(h,` |
| 187 | 19x | `Accept = "application/json",` |
| 188 | 19x | `"Ocp-Apim-Subscription-Key" = .store$get()` |
| 189 |  | `)` |
| 190 | 19x | `h` |
| 191 |  | `}` |
| 192 |  |  |
| 193 |  |  |
| 194 |  | *`#' Build URL`* |
| 195 |  | *`#'`* |
| 196 |  | *`#' Build a URL from parts and parameters.`* |
| 197 |  | *`#'`* |
| 198 |  | *`#' @param ... URL parts.`* |
| 199 |  | *`#' @param params A named list of parameters.`* |
| 200 |  | *`#' @importFrom curl new_handle handle_setopt handle_setheaders`* |
| 201 |  | *`#' @keywords internal`* |
| 202 |  | `build_url = function(..., params = NULL) {` |
| 203 | 20x | `url = file.path(..., fsep = "/")` |
| 204 |  |  |
| 205 | 20x | `if (!is.null(params)) {` |
| 206 | 16x | `param.string = paste(names(params), unname(params),` |
| 207 | 16x | `sep = "=", collapse = "&")` |
| 208 | 16x | `paste(url, param.string, sep = "?")` |
| 209 |  | `} else {` |
| 210 | 4x | `url` |
| 211 |  | `}` |
| 212 |  | `}` |

## R/specs.r


No missed lines.


## R/util.r

| Line | Coverage | Source |
| ---: | :--- | :--- |
| 1 |  | `cimis.tz = "Etc/GMT+8"` |
| 2 |  |  |
| 3 |  | `empty.station = tibble(` |
| 4 |  | `StationNbr = character(0),` |
| 5 |  | `Name = character(0),` |
| 6 |  | `City = character(0),` |
| 7 |  | `RegionalOffice = character(0),` |
| 8 |  | `County = character(0),` |
| 9 |  | `ConnectDate = as.Date(character(0)),` |
| 10 |  | `DisconnectDate = as.Date(character(0)),` |
| 11 |  | `IsActive = logical(0),` |
| 12 |  | `IsEtoStation = logical(0),` |
| 13 |  | `Elevation = character(0),` |
| 14 |  | `GroundCover = character(0),` |
| 15 |  | `HmsLatitude = character(0),` |
| 16 |  | `HmsLongitude = character(0),` |
| 17 |  | `ZipCodes = character(0),` |
| 18 |  | `SitingDesc = character(0)` |
| 19 |  | `)` |
| 20 |  |  |
| 21 |  | `empty.record = tibble(` |
| 22 |  | `Date = as.Date(character(0)),` |
| 23 |  | `Hour = character(0),` |
| 24 |  | `Julian = integer(0),` |
| 25 |  | `Station = character(0),` |
| 26 |  | `Standard = character(0),` |
| 27 |  | `ZipCodes = character(0),` |
| 28 |  | `Scope = character(0),` |
| 29 |  | `Item = character(0),` |
| 30 |  | `Value = character(0),` |
| 31 |  | `Qc = character(0),` |
| 32 |  | `Unit = character(0)` |
| 33 |  | `)` |
| 34 |  |  |
| 35 |  |  |
| 36 |  | *`#' To Datetime`* |
| 37 |  | *`#'`* |
| 38 |  | *`#' Collapse The Date and Hour columns to a single DateTime Column.`* |
| 39 |  | *`#'`* |
| 40 |  | *`#' @param d A data frame of CIMIS data results.`* |
| 41 |  | *``#' @return The data frame, with a new `"Datetime"` column replacing``* |
| 42 |  | *``#'   the `"Date"` and `"Hour"` columns.``* |
| 43 |  | *`#'`* |
| 44 |  | *`#' @details According to the`* |
| 45 |  | *`#'   [CIMIS Report FAQs](https://cimis.water.ca.gov/Default.aspx),`* |
| 46 |  | *`#'   all CIMIS data is based on Pacific Standard Time (PST).`* |
| 47 |  | *`#'`* |
| 48 |  | *`#' @examples`* |
| 49 |  | *`#' if(is_key_set()) {`* |
| 50 |  | *`#'   d = cimis_data_by_station(station.number = 170, start.date = Sys.Date() - 4,`* |
| 51 |  | *`#'     end.date = Sys.Date() - 1, items = "hly-air-tmp")`* |
| 52 |  | *`#'   cimis_to_datetime(d)`* |
| 53 |  | *`#' }`* |
| 54 |  | *`#' @importFrom dplyr select mutate if_else rename`* |
| 55 |  | *`#' @importFrom stringr str_c`* |
| 56 |  | *`#' @export`* |
| 57 |  | `cimis_to_datetime = function(d) {` |
| 58 | 3x | `if (!("Hour" %in% names(d)))` |
| 59 | 1x | `d = mutate(d, Hour = "0000")` |
| 60 |  |  |
| 61 | 3x | `rename(` |
| 62 | 3x | `select(` |
| 63 | 3x | `mutate(d,` |
| 64 | 3x | `Hour = if_else(is.na(.data$Hour), "0000", .data$Hour),` |
| 65 | 3x | `Date = as.POSIXct(str_c(.data$Date, " ", .data$Hour),` |
| 66 | 3x | `format = "%Y-%m-%d %H%M", tz = cimis.tz)),` |
| 67 | 3x | `-"Hour"` |
| 68 |  | `),` |
| 69 | 3x | `Datetime = "Date"` |
| 70 |  | `)` |
| 71 |  | `}` |
| 72 |  |  |
| 73 |  |  |
| 74 |  | *`#' Split CIMIS Query`* |
| 75 |  | *`#'`* |
| 76 |  | *`#' Split a large CIMIS query into multiple smaller queries based on a`* |
| 77 |  | *`#' time interval.`* |
| 78 |  | *`#'`* |
| 79 |  | *`#' @inheritParams cimis_data`* |
| 80 |  | *`#' @param max.records The maximum number of records returned by a`* |
| 81 |  | *`#'   query. The default value is the the maximum data limit allowed by`* |
| 82 |  | *`#'   the CIMIS Web API (1,750 records).`* |
| 83 |  | *`#' @return A data frame with columns "targets", "start.date",`* |
| 84 |  | *`#'   "end.date", and "items".`* |
| 85 |  | *`#'`* |
| 86 |  | *``#' @details Queries are not split by `targets` or `items`, i.e. each``* |
| 87 |  | *`#'   resulting query will include all targets and items.`* |
| 88 |  | *`#'`* |
| 89 |  | *`#' @examples`* |
| 90 |  | *`#' cimis_split_query(170, "2000-01-01", "2010-12-31", "day-air-tmp-avg")`* |
| 91 |  | *`#' cimis_split_query(c(149, 170), "2018-01-01", "2018-12-31",`* |
| 92 |  | *`#'   c("day-air-tmp-avg", "hly-air-tmp", "hly-rel-hum"))`* |
| 93 |  | *`#'`* |
| 94 |  | *`#' @importFrom dplyr tibble n mutate bind_rows`* |
| 95 |  | *`#' @importFrom rlang .data`* |
| 96 |  | *`#' @export`* |
| 97 |  | `cimis_split_query = function(targets, start.date, end.date, items,` |
| 98 |  | `max.records = 1750L) {` |
| 99 | 1x | `hourly.items = intersect(items, cimis_items("Hourly")[["Data Item"]])` |
| 100 | 1x | `daily.items = intersect(items, cimis_items("Daily")[["Data Item"]])` |
| 101 | 1x | `if (length(hourly.items) > 0L) {` |
| 102 | 1x | `hourly.ranges = mutate(date_seq(start.date, end.date, max.records,` |
| 103 | 1x | `24 * length(targets) * length(hourly.items)),` |
| 104 | 1x | `items = rep(list(hourly.items), n()))` |
| 105 |  | `} else {` |
| **106** | **!** | **`hourly.ranges = NULL`** |
| 107 |  | `}` |
| 108 | 1x | `if (length(daily.items) > 0L) {` |
| 109 | 1x | `daily.ranges = mutate(date_seq(start.date, end.date, max.records,` |
| 110 | 1x | `length(targets) * length(daily.items)),` |
| 111 | 1x | `items = rep(list(daily.items), n()))` |
| 112 |  | `} else {` |
| **113** | **!** | **`daily.ranges = NULL`** |
| 114 |  | `}` |
| 115 | 1x | `mutate(bind_rows(daily.ranges, hourly.ranges),` |
| 116 | 1x | `targets = rep(list(targets), n()))` |
| 117 |  | `}` |
| 118 |  |  |
| 119 |  | *`#' @importFrom dplyr tibble`* |
| 120 |  | *`#' @importFrom utils head tail`* |
| 121 |  | *`#' @keywords internal`* |
| 122 |  | `date_seq = function(start.date, end.date, max.length, multiplier) {` |
| 123 | 4x | `start.date = as.Date(start.date)` |
| 124 | 4x | `end.date = as.Date(end.date)` |
| 125 | 4x | `num.records = as.integer(end.date - start.date) * multiplier` |
| 126 | 4x | `if (num.records < max.length) {` |
| 127 | 2x | `tibble(start.date = start.date, end.date = end.date)` |
| 128 |  | `} else {` |
| 129 | 2x | `num.queries = as.integer(ceiling(num.records / max.length))` |
| 130 | 2x | `seq.start = seq(start.date, end.date, length.out = num.queries + 1L)` |
| 131 | 2x | `starts = head(seq.start, -1L)` |
| 132 | 2x | `ends = c(head(tail(seq.start, -1L), -1L) - 1L, tail(seq.start, 1L))` |
| 133 | 2x | `tibble(start.date = starts, end.date = ends)` |
| 134 |  | `}` |
| 135 |  | `}` |
| 136 |  |  |
| 137 |  |  |
| 138 |  | *`#' Compass Direction To Degrees`* |
| 139 |  | *`#'`* |
| 140 |  | *`#' Convert the Compass direction labels to degrees.`* |
| 141 |  | *`#'`* |
| 142 |  | *`#' @param x A vector of compass directions, i.e. the data item labels`* |
| 143 |  | *`#'  "DayWindNnw", "DayWindSse", etc. Recognized directions are`* |
| 144 |  | *`#'   North-northeast (NNE), East-northeast (ENE), East-southeast (ESE),`* |
| 145 |  | *`#'   South-southeast (SSE), South-southwest (SSW), West-southwest (WSW),`* |
| 146 |  | *`#'   West-northwest (WNW), and North-northwest (NNW).`* |
| 147 |  | *`#'`* |
| 148 |  | *`#' @return A numeric vector of degrees corresponding to the middle`* |
| 149 |  | *`#'   azimuth of the corresponding compass direction.`* |
| 150 |  | *`#'`* |
| 151 |  | *`#' @examples`* |
| 152 |  | *`#' cimis_compass_to_degrees("day-wind-nne")`* |
| 153 |  | *`#' cimis_compass_to_degrees(c("SSE", "SSW", "wsw", "Wnw", "nnw"))`* |
| 154 |  | *`#'`* |
| 155 |  | *`#' @seealso [cimis_degrees_to_compass()]`* |
| 156 |  | *`#'`* |
| 157 |  | *`#' @importFrom dplyr case_when`* |
| 158 |  | *`#' @importFrom stringr str_to_upper str_detect`* |
| 159 |  | *`#' @export`* |
| 160 |  | `cimis_compass_to_degrees = function(x) {` |
| 161 | 3x | `x = str_to_upper(x)` |
| 162 | 3x | `res = case_when(` |
| 163 | 3x | `str_detect(x, "NNE$") ~ 22.5,` |
| 164 | 3x | `str_detect(x, "ENE$") ~ 67.5,` |
| 165 | 3x | `str_detect(x, "ESE$") ~ 112.5,` |
| 166 | 3x | `str_detect(x, "SSE$") ~ 157.5,` |
| 167 | 3x | `str_detect(x, "SSW$") ~ 202.5,` |
| 168 | 3x | `str_detect(x, "WSW$") ~ 247.5,` |
| 169 | 3x | `str_detect(x, "WNW$") ~ 292.5,` |
| 170 | 3x | `str_detect(x, "NNW$") ~ 337.5,` |
| 171 | 3x | `TRUE ~ NA_real_` |
| 172 |  | `)` |
| 173 | 3x | `if (any(is.na(res)))` |
| 174 | 1x | `stop("Unrecognized values in arugment \"x\".")` |
| 175 | 2x | `res` |
| 176 |  | `}` |
| 177 |  |  |
| 178 |  | *`#' Degrees to Compass Direction`* |
| 179 |  | *`#'`* |
| 180 |  | *`#' Convert decimal degrees to Compass direction.`* |
| 181 |  | *`#'`* |
| 182 |  | *`#' @param x A vector of directions in decimal degrees.`* |
| 183 |  | *`#' @return A factor vector of compass directions.`* |
| 184 |  | *`#'`* |
| 185 |  | *`#' @details Degrees are labeled with their corresponding`* |
| 186 |  | *`#'   Primary InterCardinal compass direction, following the`* |
| 187 |  | *`#'   convention of the CIMIS daily wind data items.`* |
| 188 |  | *`#'`* |
| 189 |  | *`#' @examples`* |
| 190 |  | *`#' cimis_degrees_to_compass(c(30, 83, 120, 140, 190, 240, 300, 330))`* |
| 191 |  | *`#' cimis_degrees_to_compass(cimis_compass_to_degrees(c("NNE", "ENE",`* |
| 192 |  | *`#'   "ESE", "SSE", "SSW", "WSW", "WNW", "NNW")))`* |
| 193 |  | *`#'`* |
| 194 |  | *`#' @seealso [cimis_compass_to_degrees()]`* |
| 195 |  | *`#' @export`* |
| 196 |  | `cimis_degrees_to_compass = function(x) {` |
| 197 | 2x | `breaks = c(0, 45, 90, 135, 180, 225, 270, 315, 360)` |
| 198 | 2x | `labels = c("NNE", "ENE", "ESE", "SSE", "SSW", "WSW", "WNW", "NNW")` |
| 199 | 2x | `cut(x, breaks, labels, include.lowest = TRUE)` |
| 200 |  | `}` |
| 201 |  |  |
| 202 |  |  |
| 203 |  | *`#' Format CIMIS Station Location`* |
| 204 |  | *`#'`* |
| 205 |  | *`#' Format the latitude and longitude of station in`* |
| 206 |  | *`#'   Decimal Degrees (DD) or Hour Minutes Seconds (HMS).`* |
| 207 |  | *`#'`* |
| 208 |  | *`#' @inheritParams cimis_to_datetime`* |
| 209 |  | *``#' @param format The format to use, either Decimal Degrees (`"DD"`)``* |
| 210 |  | *``#'   or Hour Minutes Seconds (`"HMS"`).``* |
| 211 |  | *`#'`* |
| 212 |  | *``#' @return The data frame, with a new `"Latitude"` and `"Longitude"```* |
| 213 |  | *``#'   columns replacing the `"HmsLatitude"` and `"HmsLongitude"```* |
| 214 |  | *`#'   columns.`* |
| 215 |  | *`#'`* |
| 216 |  | *`#' @examples`* |
| 217 |  | *`#' if(is_key_set()) {`* |
| 218 |  | *`#'   d = cimis_station(170)`* |
| 219 |  | *`#'   cimis_format_location(d, "DD")`* |
| 220 |  | *`#'   cimis_format_location(d, "HMS")`* |
| 221 |  | *`#' }`* |
| 222 |  | *`#'`* |
| 223 |  | *`#' @importFrom dplyr mutate_at rename`* |
| 224 |  | *`#' @importFrom stringr str_split str_replace str_to_upper`* |
| 225 |  | *`#' @export`* |
| 226 |  | `cimis_format_location = function(d, format = c("DD", "HMS")) {` |
| 227 | 4x | `format = match.arg(str_to_upper(format), c("DD", "HMS"))` |
| 228 | 3x | `if (format == "HMS") {` |
| 229 | 1x | `fun = function(x)` |
| 230 | 1x | `str_replace(str_split(x, " / ", simplify = TRUE)[, 1], "^-", "")` |
| 231 |  | `} else {` |
| 232 | 2x | `fun = function(x)` |
| 233 | 2x | `as.numeric(str_split(x, " / ", simplify = TRUE)[, 2])` |
| 234 |  | `}` |
| 235 | 3x | `rename(` |
| 236 | 3x | `mutate_at(d, c("HmsLatitude", "HmsLongitude"), fun),` |
| 237 | 3x | `Latitude = "HmsLatitude", Longitude = "HmsLongitude"` |
| 238 |  | `)` |
| 239 |  | `}` |

## R/wrappers.r


No missed lines.

