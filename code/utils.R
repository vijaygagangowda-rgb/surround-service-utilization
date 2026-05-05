# ============================================================
# SURROUND Service Utilization Analysis
# Helper Functions
# ============================================================

as_clean_chr <- function(x) {
  trimws(as.character(x))
}

as_clean_factor_chr <- function(x) {
  if (inherits(x, "haven_labelled") || inherits(x, "labelled")) {
    x <- haven::as_factor(x, levels = "default")
  }
  as_clean_chr(x)
}

contact_to01 <- function(x) {
  xx <- tolower(as_clean_factor_chr(x))
  dplyr::case_when(
    xx %in% c("yes", "y", "true", "t", "1") ~ 1,
    xx %in% c("no", "n", "false", "f", "0", "2") ~ 0,
    xx %in% c("maybe", "unsure", "unknown") ~ 0,
    TRUE ~ NA_real_
  )
}

cont_to01 <- function(x) {
  xx <- tolower(as_clean_factor_chr(x))
  dplyr::case_when(
    xx %in% c("yes", "y", "true", "t", "1") ~ 1,
    xx %in% c("no", "n", "false", "f", "0", "2") ~ 0,
    xx %in% c("maybe", "unsure", "unknown") ~ 0,
    TRUE ~ NA_real_
  )
}

to_num_safe <- function(x) {
  suppressWarnings(as.numeric(as_clean_chr(x)))
}

find_exact_var <- function(tp, svc, suffix, all_names) {
  pat1 <- paste0("^", tp, svc, suffix, "$")
  hit1 <- grep(pat1, all_names, ignore.case = TRUE, value = TRUE)
  if (length(hit1) > 0) return(hit1[1])
  pat2 <- paste0("^", tp, "_?", svc, "_?", suffix, "$")
  hit2 <- grep(pat2, all_names, ignore.case = TRUE, value = TRUE)
  if (length(hit2) > 0) return(hit2[1])
  return(NA_character_)
}

find_days_var <- function(tp, svc, all_names) {
  pat1 <- paste0("^", tp, svc, ".*days")
  hit1 <- grep(pat1, all_names, ignore.case = TRUE, value = TRUE)
  if (length(hit1) > 0) return(hit1[1])
  pat2 <- paste0("^", tp, "_?", svc, ".*days")
  hit2 <- grep(pat2, all_names, ignore.case = TRUE, value = TRUE)
  if (length(hit2) > 0) return(hit2[1])
  return(NA_character_)
}
