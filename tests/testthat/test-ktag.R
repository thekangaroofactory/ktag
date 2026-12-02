

test_that("ktag works", {

  # -- negative tests
  Sys.unsetenv("R_KTAG_PATH")
  Sys.unsetenv("R_KTAG_URL")
  expect_error(ktag(), "provide path or set one of R_KTAG_PATH or R_KTAG_URL.")

  # -- set variable
  Sys.setenv("R_KTAG_PATH" = test_data_path)
  expect_warning(ktag(), "At least what should be passed to ... argument - call is ignored.")
  expect_warning(ktag(what = ""), "What is either NULL or empty. Check for missing id on a component with class ktag - event is ignored.")
  expect_warning(ktag(what = NULL), "What is either NULL or empty. Check for missing id on a component with class ktag - event is ignored.")

  # -- basics
  ktag(who = "unkwn", what = "my_btn")
  expect_true(file.exists(file.path(test_data_path, "ktag.csv")))

})

# -- clean
cleanup()
