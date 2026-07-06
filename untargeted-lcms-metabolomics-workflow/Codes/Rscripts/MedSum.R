library(dplyr)
library(data.table)
library("stringr") 
a = read.delim("D:\\YanLab_June2026//FeatureList.txt")  # Load TSV file
sample_info_path <- "D:\\YanLab_June2026/Yan_batch_file.txt"
mapfile <- data.frame(fread(sample_info_path)) 
#mapfile <- mapfile %>% filter(!(File.Name == "SD_250205_265" | File.Name == "SD_250205_267" |File.Name == "SD_250205_269" ))

a_1 = (a[,13:(ncol(a))])
#a_1 = (a[,18:(ncol(a))])
#mapfile$File.Name <- gsub("-", ".", mapfile$File.Name)
a_1 <- a_1[, colnames(a_1) %in% mapfile$File.Name]
a_1 <- a_1 #%>% select(-one_of("SD_250205_265", "SD_250205_267"))
a_1 = a_1[, order(names(a_1))]
b = as.data.table(t(a_1))
# Convert all columns to numeric
# b_dt <- #b[, lapply(.SD, function(x) as.numeric(as.character(x)))]
#   setDT(b)[, lapply(.SD, as.numeric), .SDcols = names(b)]

# Create a grouping variable for every two rows
setDT(b)[, group := (seq_len(.N) - 1) %/% 3]

# Calculate median per group for each column
Avgs <- b[, lapply(.SD, function(x) median(x, na.rm=TRUE)), by=group]
#Avgs <- (sapply((b), function(i) tapply(i, (seq_along(i) - 1) %/% 2, mean)))
Avgs[, group := NULL]
avg  <- data.frame(Avgs)

# n.colmeans = function(df, n = 10){
#   aggregate(x = df,
#             by = list(gl(ceiling(nrow(df)/n), n)[1:nrow(df)]),
#             FUN = mean)
# }
# 
# c = n.colmeans(b, 3)
mapfile$Sample.ID_1 <- str_sub(mapfile$File.Name, start = -1)
mapfile_1 <- mapfile %>% filter(Sample.ID_1 == 1) 
col  = unique(sort(mapfile_1$File.Name))
#col = col[col !="SD_240522_009"]
#filtered_col <- col[!grepl("\\.1", col)]
rownames(avg)= col
#main = cbind(a[,c(1:11,(ncol(a)):ncol(a))],t(avg))
main = cbind(a[,c(1:12)],t(avg))
#dir.create("D:\\YanLab_June2026//")
write.table(main,"D:\\YanLab_June2026/MEDSUM_Feature_Table_1e5.tsv", sep = "\t", row.names = FALSE, quote = FALSE)

#write.table(mapfile_1,"D:\\YanLab_June2026/Asari/Medsum_HILpos_batch_file.txt", sep = "\t", row.names = FALSE, quote = FALSE)
