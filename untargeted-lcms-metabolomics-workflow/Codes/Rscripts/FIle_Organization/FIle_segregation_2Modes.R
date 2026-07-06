source_dir <- "D:\\EFIGA_2022//mzml/"

#source_dir <- "path/to/your/folder"

dir.create(file.path(source_dir, "Odd"), showWarnings = FALSE)
dir.create(file.path(source_dir, "Even"), showWarnings = FALSE)

files <- list.files(source_dir, full.names = TRUE)

odd_count <- 0
even_count <- 0
processed <- 0

for (f in files) {
  if (!file.info(f)$isdir) {
    fname <- basename(f)
    
    # Extract the last number before the extension
    num <- as.integer(sub(".*?(\\d+)\\.[^.]+$", "\\1", fname))
    
    if (!is.na(num)) {
      dest_dir <- file.path(source_dir, ifelse(num %% 2 == 0, "Even", "Odd"))
      
      if (file.copy(f, file.path(dest_dir, fname), overwrite = TRUE)) {
        processed <- processed + 1
        
        if (num %% 2 == 0) {
          even_count <- even_count + 1
        } else {
          odd_count <- odd_count + 1
        }
        
        cat(sprintf(
          "Processed %d files (Odd: %d, Even: %d)\r",
          processed, odd_count, even_count
        ))
      }
    }
  }
}

cat("\n\nFinished!\n")
cat(sprintf("Total files copied: %d\n", processed))
cat(sprintf("Odd files: %d\n", odd_count))
cat(sprintf("Even files: %d\n", even_count))