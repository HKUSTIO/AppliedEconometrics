
# initialize --------------------------------------------------------------

library(foreach)
library(magrittr)



# read data ---------------------------------------------------------------
df <- 
  list.files(
    path = "grading",
    pattern = "Grades",
    full.names = TRUE
  ) %>%
  readr::read_csv()


# transform data ----------------------------------------------------------
df <-
  df %>%
  dplyr::filter(
    !is.na(Student),
    Student != "Points Possible",
    !grepl("Test", Student)
  ) 


## calculate assignment score ---------------------------------------------

items <-
  df %>%
  dplyr::select(
    -dplyr::contains("Presentation"),
    -dplyr::contains("Participation")
  ) %>%
  colnames() 
items <-
  items[grepl("[0-9]", items)]

  
df_assignment <-
  df %>%
  dplyr::select(
    Student,
    ID,
    items
  ) %>%
  dplyr::mutate(
    dplyr::across(
      .cols = -c(Student, ID),
      .fns = as.numeric
    )
  ) %>%
  tidyr::pivot_longer(
    cols = -c(Student, ID)
  )

df_assignment <-
  df_assignment %>%
  dplyr::arrange(Student, ID, -value) %>%
  dplyr::group_by(Student, ID) %>%
  dplyr::mutate(i = 1:length(value)) %>%
  dplyr::filter(i <= 7) %>%
  dplyr::summarise(value = sum(value, na.rm = TRUE)) %>%
  dplyr::ungroup() %>%
  dplyr::rename(Assignment = value)


## calculate total score --------------------------------------------------

df_total <-
  df %>%
  dplyr::left_join(
    df_assignment,
    by = c("Student", "ID")
  ) %>%
  dplyr::select(
    Student,
    ID,
    Assignment,
    Presentation = `Presentation (178049)`,
    Participation = `Participation (184032)`
  ) %>%
  dplyr::mutate(
    dplyr::across(
      .cols = c(Presentation, Participation),
      .fns = as.numeric
    )
  ) %>%
  dplyr::mutate(
    Score = Assignment + Presentation + Participation
  ) %>%
  dplyr::mutate(
    Grade = dplyr::case_when(
      Score >= 98 ~ "A+",
      Score < 98 & Score >= 96 ~ "A",
      Score < 96 & Score >= 90 ~ "A-",
      Score < 90 & Score >= 80 ~ "B+",
      Score < 80 & Score >= 75 ~ "B",
      Score < 75 & Score >= 70 ~ "B-",
      Score < 70 & Score >= 50 ~ "C",
      TRUE ~ "F"
      )
  )

# save --------------------------------------------------------------------
readr::write_csv(
  df_total,
  file = "grading/econ6120t_grading_2021.csv"
)

