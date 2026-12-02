

#' Log User Actions
#'
#' @param ... parameters to log (see details)
#' @param path where to store the log file
#'
#' @details
#' The function understands the following parameters in ...
#' - who: who is performing the action, session$token could be a pick
#' - when: usually a timestamp, Sys.time() if omitted
#' - where: from where the action is performed. When omitted, it will extract the namespace from what
#' - what: the name of the action. Usually the id of the input, including its namespace
#' - how: additional info to log, like the value of an input for example
#'
#' When an html component has no id, the function will raise a warning in the console
#' and ignore the call.
#'
#' At least what should be provided. If the ktag CSS class was applied on an object, it will
#' be the name-spaced inputId.
#' Where is meant to be extracted from what. This is particularly useful when working with
#' Shiny modules.
#'
#' @export
#'
#' @importFrom utils head
#' @importFrom utils tail
#'
#' @examples
#' \dontrun{
#' ktag(who = session$token, what = "namespace-action")
#' }

ktag <- function(..., path = Sys.getenv("R_KTAG_PATH")){

  # -- check env
  if(path == "" && Sys.getenv("R_KTAG_URL") == "")
    stop("provide path or set one of R_KTAG_PATH or R_KTAG_URL.")
  if(path != "" && Sys.getenv("R_KTAG_URL") != "")
    warning("Both R_KTAG_PATH and R_KTAG_URL are set, save will go to file.")

  if(Sys.getenv("R_KTAG_STATE") == "OFF")
    return()

  # -- args
  arg_list <- list(...)

  if(!length(arg_list)){
    warning("At least what should be passed to ... argument - call is ignored.")
    return()}

  if(identical(arg_list$what, "") || is.null(arg_list$what)){
    warning("What is either NULL or empty. Check for missing id on a component with class ktag - event is ignored.")
    return()}

  # -- prepare values
  if(!"who" %in% names(arg_list))
    arg_list$who <- ifelse(shiny::isRunning(), shiny::getDefaultReactiveDomain()$token, "unknown")
  if(!"when" %in% names(arg_list))
    arg_list$when <- round(as.numeric(Sys.time()) * 1000, digits = 0)
  if(!"where" %in% names(arg_list))
    arg_list$where <- paste(utils::head(unlist(strsplit(arg_list$what, split = "-")), -1L), collapse = "-")
  arg_list$what <- utils::tail(unlist(strsplit(arg_list$what, split = "-")), 1L)
  if(!"how" %in% names(arg_list) || is.null(arg_list$how))
    arg_list$how <- NA
  arg_list <- as.data.frame(arg_list[c('who', 'when', 'where', 'what', 'how')])

  # -- save
  if(path != ""){

    # ////////////////////////////////////////////////////////////////////////////
    # File

    # Sys.setenv("R_KTAG_PATH" = "./foo")

    f_exists <- file.exists(file.path(path, "ktag.csv"))
    iker::save_data(arg_list, connector = list(path = path, file = "ktag.csv"), append = f_exists)

  } else {

    # ////
    # Supabase

    # Sys.setenv("R_KTAG_URL" = "https://<project_ref>.supabase.co/rest/v1/")
    # Sys.setenv("R_KTAG_KEY" = "<api_key>")
    # Sys.setenv("R_KTAG_TABLE" = "xxx")

    iker::save_data(connector = list(api = "supabase",
                                     url = Sys.getenv("R_KTAG_URL"),
                                     api_key = Sys.getenv("R_KTAG_KEY"),
                                     table = Sys.getenv("R_KTAG_TABLE")),
                    data = arg_list)

  }

}
