
#' Add Class
#'
#' @description
#' Helper function to insert the ktag CSS class.
#'
#' @param expr a html expression.
#'
#' @returns a html tag.
#' @export
#'
#' @examples
#' with_tag(shiny::actionButton(inputId = "test", label = "click"))

with_tag <- function(expr) {

  call <- rlang::quo_squash(rlang::enquo(expr))
  call[["class"]] <- "ktag"
  rlang::eval_tidy(call)

}
