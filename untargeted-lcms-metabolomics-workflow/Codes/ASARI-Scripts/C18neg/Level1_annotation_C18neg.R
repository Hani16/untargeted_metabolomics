# Load necessary libraries
library(data.table)
library(dplyr)

# Load the data
feature_table <- read.delim("D:\\AIREADI/Asari/AIREADI_C18neg_3191//export/full_Feature_table.tsv")  # Load TSV file
reference_table <- fread("D:\\HRM_notes\\BCL_internal_library_C18neg_v10-HU_090924.txt")  # Load TXT file

# Define the ppm and time thresholds
ppm_threshold <- 10
time_threshold <- 30

# Calculate the maximum acceptable m/z difference based on ppm
feature_table <- feature_table %>%
  mutate(ppm_diff = mz * (ppm_threshold / 1e6))  # Calculate ppm difference range

# Initialize empty data.table to hold the results
results <- data.table()

# Iterate through each row in the feature table
for (i in 1:nrow(feature_table)) {
  feature_row <- feature_table[i, ]
  
  # Filter matches based on m/z and time difference and within range
  matches <- reference_table[ 
      abs(feature_row$mz - reference_table$mz) <= feature_row$ppm_diff #& 
     #  reference_table$time >= feature_row$rtime_left_base &
     #  reference_table$time <= feature_row$rtime_right_base
  ]
  
  # Further filter based on time difference threshold
  matches <- matches[
    abs(feature_row$rtime - matches$time) <= time_threshold
  ]
  
  if (nrow(matches) > 0) {
    # Calculate the differences with signs
    matches <- matches %>%
      mutate(ppm_difference = (mz - feature_row$mz) / feature_row$mz * 1e6,
             time_difference = time - feature_row$rtime)
    
    # Merge the matching rows with the feature row data
    matches <- cbind(matches,feature_row)
    results <- rbind(matches,results)
  }
}
# df_sum <- results[,12:58] %>%
#   #select(contains(c("008", "014", "140", "146", "272", "278"))) %>%
#   rowwise() %>%
#   mutate(row_sum = sum(c_across(everything()))) %>%
# filter(row_sum > 0)
# 
# # If you want the sum for all columns without the selected ones:
# df_without_selected <- results[,12:58] %>%
#  # select(-contains(c("008", "014", "140", "146", "272", "278"))) %>%
#   rowwise() %>%
#   mutate(row_sum_without_selected = sum(c_across(everything())))%>%
#   filter(row_sum_without_selected > 0)
# # Optional: Select desirable columns if needed
# results <- results %>% select(feature_columns = everything(), 
#                               reference_columns = c('mz', 'time', 'ppm_difference', 'time_difference'))

# Save the results to a new file
#dir.create("D:\\AIREADIvsOTHER\\Asari\\Annotation\\")
fwrite(results, 'D:\\AIREADI\\Asari\\C18neg_annotated_level1_results_10ppm_30s.csv')  # Save as CSV file
