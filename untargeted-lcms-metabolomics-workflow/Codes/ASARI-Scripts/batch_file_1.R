#################
# Create batch file for processing
#################
# A different file for each mode
# Columns: File name, Sample ID, Batch file

library(tidyverse)
library(janitor)
library(dplyr)

# Call in the sequence lists for each batch
batch1 <- read_csv("D:\\Norman_Lab\\mzml\\Batch-1.csv") %>% 
 # row_to_names(1) %>% 
  mutate(batch = 1) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch)



batch_file_p1 <- rbind(batch1) %>%
  mutate(
    # Conditionally extract number based on whether 'File Name' starts with "SD"
    number = case_when(
      str_starts(`File Name`, "SD") ~ sapply(str_split(`File Name`, "_"), function(x) as.numeric(x[3])),
      TRUE ~ sapply(str_split(`File Name`, "_"), function(x) as.numeric(x[2]))
    ),
    # Create a column based on the 'number' being odd or even
    column = case_when(
      number %% 2 == 1 ~ "hilic",
      number %% 2 == 0 ~ "c18"
    )
  )

# 
# batch_file_p2 <- rbind(batch1) %>%
#   mutate(number = unlist(lapply(str_split(`File Name`, "_"), function(x) as.numeric(x[4])))) %>%
#   mutate(column = case_when(number%%2 == 1 ~  "hilic",
#                             number%%2 == 0 ~ "c18"))

batch_file_all <- batch_file_p1#full_join(batch_file_p1,batch_file_p2) %>% filter(!is.na(number))

batch_file_hilpos <- batch_file_all %>% 
  filter(column == "hilic") %>% 
  dplyr::select(-column, -number) %>% 
  rename(Batch = batch)

batch_file_c18neg <- batch_file_all %>% 
  filter(column == "c18") %>% 
  dplyr::select(-column, -number) %>% 
  rename(Batch = batch)

# Write files to disk to call in for downstream analyses
batch_file_all %>% write_tsv(., "D:\\Norman_Lab\\Asari\\raw_files\\sample_list.txt")
batch_file_hilpos %>% write_tsv(., "D:\\Norman_Lab\\Asari\\raw_files\\HILpos\\HILpos_batch_file.txt")
batch_file_c18neg %>% write_tsv(., "D:\\Norman_Lab\\Asari\\raw_files\\C18neg\\C18neg_batch_file.txt")

