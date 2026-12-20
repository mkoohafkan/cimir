# cimir: Interface to CIMIS

This package provides an R interface to the [California Irrigation
Management Information System](https://cimis.water.ca.gov) (CIMIS) [Web
API](https://et.water.ca.gov). In order to use this package, you will
need to [create a CIMIS
account](https://cimis.water.ca.gov/Auth/Register.aspx) and request a
web services AppKey.

## Package options

cimir uses the following
[`options()`](https://rdrr.io/r/base/options.html) to configure
behavior:

- `cimir.appkey`: The CIMIS AppKey to use for queries.

- `cimir.timeout`: The maximum time to wait for a response from the
  CIMIS Web API.

Alternatively, the CIMIS App Key can be saved to an environment variable
`CIMIS_APPKEY`.

## See also

Useful links:

- <https://github.com/mkoohafkan/cimir>

- Report bugs at <https://github.com/mkoohafkan/cimir/issues>

## Author

**Maintainer**: Michael Koohafkan <michael.koohafkan@gmail.com>

Authors:

- Michael Koohafkan <michael.koohafkan@gmail.com>

Other contributors:

- Cal Buelo <cbuelo10@gmail.com> \[contributor\]

- Andy Lyons \[contributor\]
