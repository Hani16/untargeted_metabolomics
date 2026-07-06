source_dir <- "D:\\AIREADI/mzml/"

folders <- c(
  "hilic_pos", "c18_pos",
 "hilic_neg", "c18_neg"
)

# Create destination folders
invisible(sapply(folders, function(x)
  dir.create(file.path(source_dir, x), showWarnings = FALSE)
))

# Get files
files <- sort(list.files(source_dir, full.names = TRUE))

for (i in seq_along(files)) {
  
  dest_folder <- folders[((i - 1) %% length(folders)) + 1]
  
  file.copy(
    files[i],
    file.path(source_dir, dest_folder, basename(files[i])),
    overwrite = TRUE
  )
  
  cat(sprintf(
    "[%d/%d] %s -> %s\n",
    i, length(files), basename(files[i]), dest_folder
  ))
}

cat("\nDone!\n")