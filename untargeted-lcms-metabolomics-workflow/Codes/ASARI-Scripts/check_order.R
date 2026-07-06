########
# Check if apLCMS sample name order matches that in the batch file
########
library(tidyverse)
# Call in apLCMS file
aplcms <- read_tsv("D:\\09092021_EFIGA\\raw_files\\C18neg\\apLCMSv6.3.3_untargeted\\apLCMSuntargetedv6.4.1_min.run3min.pres0.8min.exp29mztol2.5e-06alignmztol1e-05alignchr30recover.mz1e-05recover.chr45.txt")

# Call in batch file
batch <- read_tsv("D:\\CSF_controls_04202021\\raw_files\\C18neg\\C18neg_batch_file.txt")

ap.names <-  names(aplcms) %>% 
  as.data.frame() %>% 
  rename(name = 1) %>% 
  mutate(gsub(".mzXML", "", names(aplcms))) %>% 
  rename(`File Name` = 2)


batch %>% 
  merge(ap.names, ., by = "File Name" ) %>% 
  dplyr:: rename(File.Name = name) %>% 
  dplyr::select(File.Name, `Sample ID`, Batch) %>% 
  write_tsv(., "D:\\CSF_controls_04202021\\raw_files\\C18neg\\C18neg_batch_file_checked.txt")

