# ktag

## Getting Started

### Setup environment

The package detects the targeted storage mode based on environment
variables:

#### File

- `R_KTAG_PATH` : path where the *ktag.csv* file will be stored.

#### PostgreSQL Cloud (Supabase)

- `R_KTAG_URL` : the URL of the API
  (“https://\<project_ref\>.supabase.co/rest/v1/”)
- `R_KTAG_KEY` : the API key
- `R_KTAG_TABLE` : the name of the target table

### Tag components

Add the `ktag` class to specific inputs you want to track (see
[supported](https://thekangaroofactory.github.io/ktag/articles/articles/supported-components.md)
components).

> **Tip**
>
> A helper function is available to add the CSS class:
>
> ``` r
>
> ktag::with_tag(
>   actionButton(inputId = "my_btn", label = "click"))
> ```

Note: this CSS class is not defined anywhere so it won’t apply any
style.  
It will just serve as a JQuery selector.

### Init recording

On the **server** side of the Shiny app, call the
[`record()`](https://thekangaroofactory.github.io/ktag/reference/record.md)
function:

``` r

# -- monitor the app in a single call
ktag::record()
```

There is no need to insert the JavaScript code on UI side – It’s all
wrapped into the
[`record()`](https://thekangaroofactory.github.io/ktag/reference/record.md)
function:

- insert the JavaScript on client side
- log session start
- register session end callback
- create the event listener.

FYI – the event listener is plugged on an input named `ktag_event` that
should not be used anywhere else inside the app to ensure uniqueness.

## Disable recording

It is possible to disable writing the output file by setting the
environment variable: `R_KTAG_STATE=OFF`  
(most probably in development environment).
