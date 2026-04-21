available_global_params <- function() {
  reg <- get_registry()$global
  
  tibble::tibble(
    param = names(reg),
    default = purrr::map_chr(reg, "default"),
    description = purrr::map_chr(reg, "description")
  )
}