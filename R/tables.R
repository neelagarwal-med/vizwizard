#' Create a Summary Statistics Table
#'
#' @param data A dataframe
#' @param group_var A categorical variable to group by (unquoted)
#' @param sum_var A numeric variable to summarize (unquoted)
#' @return A gt table object
#' @export

pub_summary_table <- function(data, group_var, sum_var) {

  data %>%
    # Remove NAs specifically for the columns we care about
    drop_na({{ group_var }}, {{ sum_var }}) %>%
    group_by({{ group_var }}) %>%
    summarize(
      Mean = mean({{ sum_var }}),
      SD = sd({{ sum_var }}),
      N = n()
    ) %>%
    # Pass the summarized data into gt()
    gt() %>%
    tab_header(
      title = md("**Summary Statistics**")
    ) %>%
    fmt_number(
      columns = c(Mean, SD),
      decimals = 2
    ) %>%
    # Apply a built-in clean theme
    opt_stylize(style = 1, color = "blue")
}
