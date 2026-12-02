# Add Class

Helper function to insert the ktag CSS class.

## Usage

``` r
with_tag(expr)
```

## Arguments

- expr:

  a html expression.

## Value

a html tag.

## Examples

``` r
with_tag(shiny::actionButton(inputId = "test", label = "click"))
#> <button class="btn btn-default action-button ktag" id="test" type="button"><span class="action-label">click</span></button>
```
