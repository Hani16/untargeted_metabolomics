##############
# SORT CONVERTED FILES TO CORRESPONDING HILICPOS AND C18NEG FOLDERS
##############

library(tidyverse)
library(filesstrings)
#library(rlist)

#setwd("D:\\Tissue_Samples_MethodSetup_Jan2023\\raw_files")

# Create new folders to hold the files
#dir.create("HILpos")
#dir.create("C18neg")

# Call in files from cmd conversion folder and save in appropriate location
files <- list.files(path = c("D:\\AIREADI/mzml/"), 
                    pattern = "\\.mzML") 

# Call in sequence file
sequence <- read_tsv("D:\\AIREADI/Asari/mapfile.txt") #%>% 
sequence <- sequence %>% # dplyr::select(`File Name`, `Sample ID`, Batch, number) %>% 
  dplyr::rename(File.Name = `File Name`, Sample.ID = `Sample ID`) %>%
dplyr::filter(batch<12) %>%# & batch<12)
  dplyr::filter(grepl('Study', `Sample.ID`))

#sequence$File.Name <- gsub("__", "_", sequence$File.Name)

files.segregate <- data.frame(files = files, number = c(1:length(files))) %>% 
  # dplyr::mutate(column = case_when(number%%2 == 1 ~  "hilic",
  #                           number%%2 == 0 ~ "c18")) %>%
  dplyr::mutate(File.Name = gsub(pattern = ".mzML", "", .$files))
# 
# c18neg_1 <-data.frame(files = c18neg, number = c(1:length(c18neg))) %>% 
#   dplyr::mutate(File.Name = gsub(pattern = ".mzML", "", .$files))
# df_with_double_underscore <- files.segregate[grepl("__", files.segregate$files), ]

# not_in_df2 <- setdiff(batch_file_c18neg_1$File.Name, c18neg_1$File.Name)
# print(not_in_df2)
# # Merging files"
files.seq <- merge(files.segregate, sequence, by = "File.Name")

sample.info <- str_split(files.seq$Sample.ID, "_")


hilicpos <- files.seq %>%
  filter(column == "hilicpos") %>%
  dplyr::select(files, batch)

c18neg <- files.seq %>%
  filter(column == "c18neg") %>%
  dplyr::select(files, batch)
c18neg <-unique(c18neg)

hilicneg <- files.seq %>%
  filter(column == "hilicneg") %>%
  dplyr::select(files, batch)

c18pos <- files.seq %>%
  filter(column == "c18pos") %>%
  dplyr::select(files, batch)
c18pos <-unique(c18pos)

#hil_1 <- hilicpos 
# %>%
#   filter(batch == 1)
# hil_2 <- hilicpos %>%
#   filter(batch == 2)
# # hil_3 <- hilicpos %>%
# #   filter(batch == 3)
# # hil_4 <- hilicpos %>%
# #   filter(batch == 4)
# 
#c18_1 <- c18neg 
# %>%
#   filter(batch == 1)
# c18_2 <- c18neg %>%
#   filter(batch == 2)
# c18_2 <- unique(c18_2)
# # c18_3 <- c18neg %>%
# #   filter(batch == 3)
# # c18_4 <- c18neg %>%
# #   filter(batch == 4)


hilpos.outloc <- "D:\\AIREADI\\Asari\\HILpos\\"
dir.create(hilpos.outloc)

file.copy(paste0("D:\\AIREADI/mzml/",hilicpos$files),
          hilpos.outloc, overwrite=T)


c18neg.outloc <- "D:\\AIREADI\\Asari\\C18neg\\"
dir.create(c18neg.outloc)

file.copy(paste0("D:\\AIREADI\\mzml\\",c18neg$files),
          c18neg.outloc, overwrite=T)

hilneg.outloc <- "D:\\AIREADI\\Asari\\HILneg\\"
dir.create(hilneg.outloc)

file.copy(paste0("D:\\AIREADI/mzml/",hilicneg$files),
          hilneg.outloc, overwrite=T)


c18pos.outloc <- "D:\\AIREADI\\Asari\\C18pos\\"
dir.create(c18pos.outloc)

file.copy(paste0("D:\\AIREADI\\mzml\\",c18pos$files),
          c18pos.outloc, overwrite=T)

