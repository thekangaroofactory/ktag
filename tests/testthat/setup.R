
# test data folder
test_data_path <- file.path(testthat::test_path(), "testdata")
dir.create(test_data_path, showWarnings = FALSE)


cleanup <- function(){

  unlink(test_data_path, recursive = TRUE)
  Sys.unsetenv("R_KTAG_PATH")

}
