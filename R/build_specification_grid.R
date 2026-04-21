#' Build grid of specifications
#'
#' @param methods vector of method names to be used to analyse the data. These must each correspond exactly to 
#' to one of the implemented methods in robustHD, which can be accessed via \code{robustHD::available_methods()}
#' @param global.params a named list of vectors of global hyperparameters. The name of each element is a valid global hyperparameter
#' and the element inside is a vector of strings corresponding to valid arguments for that hyperparameter. Information 
#' on the valid global hyperparameters and their arguments can be accessed vis \code{robustHD::available_global_params()}
#' @param preprocessing.params a named list of vectors of preprocessing hyperparameters. The name of each element is a valid preprocessing
#' hyperparameter name and the element inside is a vector of strings corresponding to valid options for that hyperparameter. Information 
#' on the valid preprocessing hyperparameters and their arguments can be accessed vis \code{robustHD::available_preprocessing_params()}
#' @param method.params a named list of method-specific hyperparameters. The name of each top-level element is a valid method name. 
#' Within these elements are valid method-specific argument names. Within these elements are valid options for these arguments. 
#' Information on the methods' arguments their options can be accessed via \code{robustHD::available_method_params(method)}, 
#' where \code{method} is replaced by a valid method. 
#'
#' @returns a tibble with one row per analysis specification. 
#' @export
#'
#' @examples
build_specification_grid <- function(methods,
                                     global_params = list(),
                                     preprocessing_params = list(),
                                     method_params = list()) {
  
}