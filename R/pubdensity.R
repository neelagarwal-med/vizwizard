#' Create a Publication-Ready Density Plot with a Mean Line
#'
#' @param data A dataframe
#' @param numeric_var The numeric variable to plot (unquoted)
#' @return A ggplot object
#' @export
#'
  pub_density <- function(data, numeric_var) {

  # Step 1: Calculate the mean of the variable the user provides
  # We use drop_na() so the mean calculation doesn't fail if there are blanks!
  mean_val <- data %>%
    drop_na({{ numeric_var }}) %>%
    summarize(avg = mean({{ numeric_var }})) %>%
    pull(avg) # 'pull' extracts just the number out of the dataframe

  # Step 2: Build the plot
 ggplot(data, aes(x = {{ numeric_var }})) +
    # Layer 1: The density curve
    geom_density(fill = "lightblue", alpha = 0.6, color = "darkblue") +
    # Layer 2: The vertical line for the mean
    geom_vline(xintercept = mean_val, color = "red", linetype = "dashed", size = 1) +
    # Layer 3: Clean up the theme
    theme_minimal(base_size = 14) +
    labs(subtitle = paste("The red dashed line represents the mean:", round(mean_val, 2)))
}
