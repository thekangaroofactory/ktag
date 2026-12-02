

#' Insert JavaScript
#'
#' @description
#' Insert the required JavaScript code from Server side.
#'
#' @param session the session object of the Shiny server function.
#'
#' @details
#' This function is internal.
#'
#' @keywords internal
#'
#' @examples
#' \dontrun{
#' insert_js()
#' }

insert_js <- function(session = shiny::getDefaultReactiveDomain()){

  ktools::with_js(package = "ktag",
                  src = "assets/js",
                  script = "ktag.js",
                  session = session)

}
