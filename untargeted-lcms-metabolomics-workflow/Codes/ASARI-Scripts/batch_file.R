#################
# Create batch file for processing
#################
# A different file for each mode
# Columns: File name, Sample ID, Batch file
library(readr)
library(tidyverse)
library(janitor)
library(dplyr)
library(stringr)
# Call in the sequence lists for each batch
# batch <- read_csv("D:\\AIREADI/AIREADI-B1.csv") #%>% 
#   #row_to_names(1) %>% 
#   #dplyr::mutate(batch = 1) %>% 
#   #dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch1 <- read_csv("D:\\AIREADI/AIREADI-B1.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 1) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch2 <- read_csv("D:\\AIREADI/AIREADI-B2.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 2) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch3 <- read_csv("D:\\AIREADI/AIREADI-B3.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 3) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch4 <- read_csv("D:\\AIREADI/AIREADI-B4.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 4) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch5 <- read_csv("D:\\AIREADI/AIREADI-B5.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 5) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch6 <- read_csv("D:\\AIREADI/AIREADI-B6.csv") %>% 
  #row_to_names(1) %>% 
  dplyr::mutate(batch = 6) %>% 
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
# batch6_1<- read_csv("D:\\AIREADI\\AIREADI-B6_R.csv") %>% 
#   #row_to_names(1) %>% 
#   dplyr::mutate(batch = 6) %>% 
#   dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch7 <- read_csv("D:\\AIREADI\\AIREADI-B7.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 7) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch8 <- read_csv("D:\\AIREADI\\AIREADI-B8.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 8) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch9 <- read_csv("D:\\AIREADI\\AIREADI-B9.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 9) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch10 <- read_csv("D:\\AIREADI\\AIREADI-B10.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 10) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch11 <- read_csv("D:\\AIREADI\\AIREADI-B11.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 11) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch12 <- read_csv("D:\\AIREADI\\AIREADI-B12.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 12) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch13 <- read_csv("D:\\AIREADI\\AIREADI-B13.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 13) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch14 <- read_csv("D:\\AIREADI\\AIREADI-B14.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 14) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch15 <- read_csv("D:\\AIREADI\\AIREADI-B15.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 15) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch16 <- read_csv("D:\\AIREADI\\AIREADI-B16.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 16) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch17 <- read_csv("D:\\AIREADI\\AIREADI-B17.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 17) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch18 <- read_csv("D:\\AIREADI\\AIREADI-B18.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 18) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch19 <- read_csv("D:\\AIREADI\\AIREADI-B19.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 19) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch20 <- read_csv("D:\\AIREADI\\AIREADI-B20.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 20) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)

batch21 <- read_csv("D:\\AIREADI\\AIREADI-B21.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 21) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch22 <- read_csv("D:\\AIREADI\\AIREADI-B22.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 22) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch23 <- read_csv("D:\\AIREADI\\AIREADI-B23.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 23) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch24 <- read_csv("D:\\AIREADI\\AIREADI-B24.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 24) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch25 <- read_csv("D:\\AIREADI\\AIREADI-B25.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 25) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch26 <- read_csv("D:\\AIREADI\\AIREADI-B26.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 26) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch27 <- read_csv("D:\\AIREADI\\AIREADI-B27.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 27) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch28 <- read_csv("D:\\AIREADI\\AIREADI-B28.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 28) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch29 <- read_csv("D:\\AIREADI\\AIREADI-B29.csv") %>%
  #row_to_names(2) %>%
  dplyr::mutate(batch = 29) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch30 <- read_csv("D:\\AIREADI\\AIREADI-B30.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 30) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch31 <- read_csv("D:\\AIREADI\\AIREADI-B31.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 31) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch32 <- read_csv("D:\\AIREADI\\AIREADI-B32.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 32) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch33 <- read_csv("D:\\AIREADI\\AIREADI-B33.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 33) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch34 <- read_csv("D:\\AIREADI\\AIREADI-B34.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 34) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch35 <- read_csv("D:\\AIREADI\\AIREADI-B35.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 35) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch36 <- read_csv("D:\\AIREADI\\AIREADI-B36.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 36) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch37 <- read_csv("D:\\AIREADI\\AIREADI-B37.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 37) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch38 <- read_csv("D:\\AIREADI\\AIREADI-B38.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 38) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch39 <- read_csv("D:\\AIREADI\\AIREADI-B39.csv") %>%
  #row_to_names(3) %>%
  dplyr::mutate(batch = 39) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)
batch56 <- read_csv("D:\\AIREADI\\AIREADI-B56R.csv") %>%
  #row_to_names(1) %>%
  dplyr::mutate(batch = 56) %>%
  dplyr::select(`File Name`, `Sample ID`, batch,`Instrument Method`)

batch_file_all <- rbind(batch1,batch2,batch3,batch4,batch5,batch6,batch7,batch8,batch9,batch10,batch11,
                        batch12,batch13,batch14,batch15,batch16,batch17,batch18,batch19,batch20,batch21,
                        batch22,batch23,batch24,batch25,batch26,batch27,batch28,batch29,batch30,batch31,
                        batch32,batch33,batch34,batch35,batch36,batch37,batch38,batch39,batch56) 
batch_file_all_samples <- batch_file_all%>% 
 filter(!grepl('ACN', `File Name`))%>%
  filter(!grepl('Blank', `File Name`))%>%
  filter(!grepl('NIST|QC', `Sample ID`))%>%
 filter(grepl('ddMS2', `Instrument Method`))%>%
  #dplyr::mutate(number = unlist(lapply(str_split(`Sample ID`, "_"), function(x) as.numeric(x[2])))) %>%
 # dplyr::mutate(number = str_extract(`Sample ID`, "[^_]+$")) %>%
  #dplyr::mutate(number = str_sub(`Sample ID`, -1)) %>%
 dplyr::mutate(number = unlist((substr(`Sample ID`, nchar(`Sample ID`), nchar(`Sample ID`))))) %>%
 dplyr::mutate(column = case_when(number == 1 ~  "hilicpos",
   number == 2 ~ "c18pos",
  number == 3 ~  "hilicneg",
   number == 4 ~ "c18neg",

  ))

batch_file_all_QC <- batch_file_all%>% 
  filter(!grepl('ACN', `File Name`))%>%
  filter(!grepl('Blank', `File Name`))%>%
  filter(grepl('NIST|QC|Study', `Sample ID`))%>%
  filter(grepl('ddMS2', `Instrument Method`))%>%
  #dplyr::mutate(number = unlist(lapply(str_split(`Sample ID`, "_"), function(x) as.numeric(x[2])))) %>%
  # dplyr::mutate(number = str_extract(`Sample ID`, "[^_]+$")) %>%
  dplyr::mutate(number = str_split_i(`Sample ID`, "_", 1)) %>%
  #dplyr::mutate(number = unlist((substr(`Sample ID`, nchar(`Sample ID`), nchar(`Sample ID`))))) %>%
  dplyr::mutate(column = case_when(number == "HILICpos" ~  "hilicpos",
                                   number == "C18pos" ~ "c18pos",
                                   number == "HILICneg" ~  "hilicneg",
                                   number == "C18neg" ~ "c18neg",
                                   
  ))

batch_file_all_f <- rbind(batch_file_all_samples,batch_file_all_QC)

batch_file_hilpos <- batch_file_all_f %>%
  filter(column == "hilicpos") %>%
  dplyr::select( -number) #%>%
  #rename(Batch = batch)

batch_file_c18neg <- batch_file_all_f %>%
  filter(column == "c18neg") %>%
  dplyr::select( -number) #%>%
  #rename(Batch = batch)

batch_file_hilneg <- batch_file_all_f %>%
  filter(column == "hilicneg") %>%
  dplyr::select( -number)# %>%
# rename(Batch = batch)

batch_file_c18pos <- batch_file_all_f %>%
  filter(column == "c18pos") %>%
  dplyr::select( -number)# %>%
# rename(Batch = batch)

# Write files to disk to call in for downstream analyses
# hilpos.outloc <- "D:\\AIREADI\\Asari\\HILpos\\"
# c18neg.outloc <- "D:\\AIREADI\\Asari\\C18neg\\"
# hilneg.outloc <- "D:\\AIREADI\\Asari\\HILneg\\"
# c18pos.outloc <- "D:\\AIREADI\\Asari\\C18pos\\"
dir.create(hilpos.outloc)
dir.create(c18neg.outloc)
dir.create(hilneg.outloc)
dir.create(c18pos.outloc)
batch_file_all_f %>% write_tsv(., "D:\\AIREADI\\Asari\\mapfile.txt")
batch_file_hilpos %>% write_tsv(., "D:\\AIREADI\\Asari\\HILpos_batch_file.txt")
batch_file_c18neg %>% write_tsv(., "D:\\AIREADI\\Asari\\C18neg_batch_file.txt")
batch_file_hilneg %>% write_tsv(., "D:\\AIREADI\\Asari\\HILneg_batch_file.txt")
batch_file_c18pos %>% write_tsv(., "D:\\AIREADI\\Asari\\C18pos_batch_file.txt")

