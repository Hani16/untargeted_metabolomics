# Load libraries
library(gplots)
library(RColorBrewer)
library(factoextra)
library(dplyr)
library(gridExtra)
library(tidyverse)
library(FactoMineR)
library(data.table)
library(ggplot2)
library(grid)

# --- 1. Data Loading --- 
#data_path <- "D:\\AIREADI/Asari/MedianSum1e5/C18neg_Feature_Table_1e6.tsv"
data_path <- "D:\\AIREADI/Asari/Batch_Correction/C18neg_LCHRMS_Untargeted_WaveICA2.0_BatchCorrected_Feature_Table.tsv"
sample_info_path <- "D:\\AIREADI/Asari/C18neg_batch_file.txt"
dir.create("D:\\AIREADI/Asari/WAVEICA_Reports-ONLY_Samples/")
data <- fread(data_path)
sample_info <- data.frame(fread(sample_info_path)) 
sample_info = unique(filter(sample_info, File.Name %in% colnames(data)))
missing_filenames =c()#c("SD_251117_163")
sample_info <- sample_info# %>%filter(Batch!=1)# & Batch !=3 & Batch!=8)#filter(str_detect(Batch, "Fresh"))#%>% filter(Batch==1 |Batch==22 |Batch==30)# | Batch==21 |Batch==22 )
sample_info$Batch = sample_info$batch
#sample_info <-sample_info %>% filter(grepl("ONLY", Sample.ID))
sample_info <-sample_info %>% filter(!grepl("QC|NIST|RM|Study", Sample.ID))%>%filter(!File.Name %in% missing_filenames)
rownames(sample_info) <- sample_info$File.Name
remove_samples <- c()


# 
# # --- 1️⃣ Remove from data dataframe (columns) ---
# data<- data %>% select(-all_of(remove_samples)) 

# --- 2️⃣ Remove from mapfile dataframe (rows in File.Name column) ---
sample_info<- sample_info[!(sample_info$File.Name %in% remove_samples), ]

# --- 2. Data Preprocessing ---
d1 <- data[, 12:(ncol(data))] %>% mutate_all(as.numeric)
#d1 <- data[, 12:ncol(data)] %>% mutate_all(as.numeric)


# Merge feature data with sample info
merged <- merge(t(d1), sample_info[1:2], by='row.names', all=F) %>% na.omit()
t_merged <- data.frame(t(merged))
colnames(t_merged) <- merged$File.Name

# Convert to numeric
d1_int <- t_merged %>% mutate_all(as.numeric)
d1_int <- d1_int[-1,]


#cutoff
d1_int$detection_counts =rowSums(d1_int > 0, na.rm = TRUE)
d1_int  = d1_int[d1_int$detection_counts>=(ncol(d1_int)-1)*0.15,] #70%
#d1_int  = d1_int[d1_int$detection_counts>=(ncol(d1_int)-1)*0.5,] #50%

d1_int <- d1_int %>% dplyr::select(-detection_counts)
# --- 3. Correlation Heatmap ---
cor_mat <- cor(d1_int, method="pearson", use="pairwise.complete.obs")
mean_corr <- round(mean(cor_mat), 5)
min_corr <- round(min(cor_mat), 5)
max_corr <- round(max(cor_mat), 5)
cor_mainlab <- paste("Pairwise Pearson correlation \n within ONLY Samples \n mean:", mean_corr,
                     "; range:", min_corr, "to", max_corr)

heatmap_colors <- colorRampPalette(brewer.pal(10, "RdBu"))(256)
cor_mat[lower.tri(cor_mat)] <- NA

write.table(cor_mat,"D:\\AIREADI//Asari/WAVEICA_Reports-ONLY_Samples/C18neg_ONLY_Samples_Correlation_Table.tsv", sep = "\t", dec = ".")
# Plot heatmap
#heatmap.2(cor_mat, Rowv=FALSE, Colv=FALSE, col=heatmap_colors, scale="none",
 #         key=TRUE, symkey=FALSE, density.info="none", trace="none",
  #        cexRow=0.8, cexCol=0.8, main=cor_mainlab, cex.main=0.8)

# --- 4. PCA Analysis ---
pca_data <- data.frame(t(d1_int))

min(colSums(pca_data))
max(colSums(pca_data))
#pca_data <- pca_data[, 2:(nrow(data)+1)]
pca_data <- pca_data[, colSums(pca_data) > 0]

#rmv outlier
pca_data$sum_sample_int <- rowSums(pca_data)
# pca_rm <- pca_data %>% filter(sum_sample_int > 4e+11)
#pca_data = pca_data%>% filter(sum_sample_int < 1e+11)
#pca_data = pca_data%>% filter(sum_sample_int > 1e+05)
pca_data <- pca_data %>% dplyr::select(-sum_sample_int)
#w
sample_info<- sample_info[(sample_info$File.Name %in% rownames(pca_data)), ]

# TIC = rowSums(pca_data)
# Min = min(TIC)
# Max = max(TIC)
# Cv= sd(TIC)/mean(TIC)*100
# summary(TIC)

pca_res <- prcomp(pca_data, center=TRUE)


#sample_info$Batch = sample_info$Batch
# --- 5. Plotting and Summaries ---
#Define Batch colors
# sample_info <- sample_info %>% dplyr::mutate(
#   Type = str_sub(`Sample.ID`, 1, 3)
# )
# type_levels <- unique(sample_info$Type)
# num_type <- length(type_levels)
# type_colors <- if (num_type <= 8) {
#   brewer.pal(8, "Dark2")[1:num_type]
# } else {
#   rep(brewer.pal(8, "Dark2"), length.out=num_type)
# }


Batch_levels <- unique(sample_info$Batch)
num_Batches <- length(Batch_levels)
Batch_colors <- if (num_Batches <= 8) {
  brewer.pal(8, "Dark2")[1:num_Batches]
} else {
  rep(brewer.pal(8, "Dark2"), length.out=num_Batches)
}

# Data frame with PCA results and sample info
pca_df <- data.frame(pca_res$x, sample_info)

pca_df$sum_sample_int <- rowSums(pca_data)
max(pca_df$sum_sample_int)
pca_df$Batch <- as.factor(sort(sample_info$Batch, decreasing = F))
#pca_df$Batch <- as.factor(sort(sample_info$Batch, decreasing = TRUE))
#pca_rm <- pca_df %>% filter(sum_sample_int > 2e+1)
#pca_df$type <- as.factor(sample_info$Type)
#pca_df = pca_df%>% filter(sum_sample_int < 3.75e+18)

#write.table(pca_df$sum_sample_int,file="D:\\AIREADI\\Asari\\WAVEICA_Reports-ONLYamples\\ONLY_TIC_C18neg-ONLY.tsv", sep = "\t", row.names = T, quote = FALSE)
# Initialize plot list
plots <- list()
# Plot 1: Header text
plots[[1]] <- ggplot() + theme_void() +
  geom_text(aes(0,0,label='ONLY-plots: \n C18neg-ONLY'), size=5)

# Plot 2: Scree plot
plots[[2]] <- fviz_eig(pca_res)

# Plot 3: Sum intensity per sample
plots[[3]] <- ggplot(pca_df, aes(y=sum_sample_int, x=1:nrow(pca_df), fill=as.factor(Batch))) +
  geom_bar(stat="identity", color="black", size=1) +
  scale_fill_manual(values=Batch_colors) +
  labs(x="Sample number", y="Sum Intensity", fill="Type") +
  ggtitle("Sum intensity for C18neg ONLY Samples") +
  theme_bw() +
  theme(plot.title=element_text(hjust=0.5, size=9, face="bold"))



# Plot 4: PCA with ellipses
plots[[4]] <- fviz_pca_ind(pca_res,
                           col.ind=as.factor(sample_info$Batch),
                           addEllipses=TRUE,
                           ellipse.type='confidence',
                           legend.title="Sample_Batch",
                           palette = Batch_colors,
                           # palette=c(
                           #   "#E41A1C", "#377EB8", "#4DAF4A", "#FF7F00", "#984EA3",
                           #   "#F781BF", "#A65628", "#999999", "#D62728", "#FF7F00",
                           #   "#FEE08B", "#66C2A5", "#FC8D62", "#8DA0CB", "#E78AC3",
                           #   "#A6D854", "#FFD92F", "#E5C494", "#B3B3B3", "#8B1A1A"
                           # ),
                           ggtheme=theme_light(),
                           labelsize=0,
                           title="PCA - ONLY C18neg")

# plots[[5]] <- fviz_pca_ind(pca_res,
#                            col.ind=as.factor(sample_info$Type),
#                            addEllipses=TRUE,
#                            ellipse.type='confidence',
#                            legend.title="Sample_Type",
#                            palette = type_colors,
#                            # palette=c(
#                            #   "#E41A1C", "#377EB8", "#4DAF4A", "#FF7F00", "#984EA3",
#                            #   "#F781BF", "#A65628", "#999999", "#D62728", "#FF7F00",
#                            #   "#FEE08B", "#66C2A5", "#FC8D62", "#8DA0CB", "#E78AC3",
#                            #   "#A6D854", "#FFD92F", "#E5C494", "#B3B3B3", "#8B1A1A"
#                            # ),
#                            ggtheme=theme_light(),
#                            labelsize=0,
#                            title="PCA - ONLY C18neg")

# 
# # Plot 5: PC1 scores by Batch
plots[[5]] <- ggplot((pca_df),aes(x=Batch, y=PC1, color=Batch)) +
  geom_jitter(position=position_dodge(0.8)) +
  scale_color_manual(values =(Batch_colors)) +
  labs(x="Batch Number", y= "PC1") +
  guides(fill=guide_legend(title="Batch Number")) +
  ggtitle("PC1 Scores") +
  theme_bw()+
  theme(plot.title = element_text(hjust = 0.5,size=7,face="bold"))

# Plot 6: PC2 scores by Batch
plots[[6]] <- ggplot(pca_df, aes(x=Batch, y=PC2, color=Batch)) +
  geom_jitter(position=position_dodge(0.8)) +
  scale_color_manual(values=Batch_colors) +
  labs(x="Batch Number", y="PC2") +
  guides(fill=guide_legend(title="Batch Number")) +
  ggtitle("PC2 Scores") +
  theme_bw() +
  theme(plot.title=element_text(hjust=0.5, size=7, face="bold"))

print(plots[[3]])
print(plots[[4]])
print(plots[[5]])
# print(plots[[6]])
# Arrange Samples plots into a grid
library(gridExtra)
plot_grid <- marrangeGrob(grobs=plots, nrow=3, ncol=2)

missing_filenames <- setdiff(sample_info$File.Name, rownames(pca_data))

# Save Samples plots to PDF
pdf_path <- "D:\\AIREADI\\Asari/WAVEICA_Reports-ONLY_Samples\\ONLY-C18neg_WAVEICA_AIREADI_Report.pdf"#-ONLY_Report.pdf"#
pdf(pdf_path, width=10, height=10)
grid.draw(plot_grid)

#Add heatmap of correlations on a new page
grid.newpage()
suppressWarnings(
  heatmap.2(cor_mat, Rowv=FALSE, Colv=FALSE, col=heatmap_colors, scale="none",
            key=TRUE, symkey=FALSE, density.info="none", trace="none",
            cexRow=0.6, cexCol=0.6, main=cor_mainlab, cex.main=0.6)
)
dev.off()

 

# Save specific samples e.g. RMs Samples
#write.table(t(pca_data),"D:\\AIREADI/Asari/check_70_main.tsv", sep = "\t", row.names = FALSE, quote = FALSE)

#Heatmaps with log2 transformation and 1/2 minimum missing vale imputation
# data_70_rev <-data.frame(t(apply(t(pca_data), 1, function(x) 
#   replace(x, x == 0,as.numeric(min(x[x > 0]))/2))))
# data_70_rev_log10 <-data_70_rev%>% mutate_all((funs(log10(as.numeric(.)))))
# data_70_rev_log2 <-data_70_rev%>% mutate_all((funs(log2(as.numeric(.)))))
# results <- prcomp(t(data_70_rev_log2), scale = TRUE)
# variance = results$sdev^2 / sum(results$sdev^2)
# names = (rownames(data_70_rev_log2))
# group = sample_info$Sample.ID
# 
# fviz_eig(results, addlabels = TRUE, ggtheme = theme_light(),)
# 
# fviz_pca_ind(results,
#              col.ind = as.factor(group), # color by groups
#              palette = c("red" ,"blue" , "orange","gold"),
#              label = "none",
#              addEllipses = TRUE, # Concentration ellipses
#              #addEllipses = TRUE, # Conentration ellipses
#              ellipse.type = "confidence",
#              legend.title = "Groups",
#              ggtheme = theme_light(),
#              repel = TRUE,
#              title ="PCA - Groups"
# )
# 
# heatmap_data <- data.frame(t(data_70_rev_log2))
# colnames(heatmap_data) <- colnames(data_70_rev_log2)
# name  = colnames(heatmap_data)
# 
# 
# is.na(heatmap_data) <- sapply(heatmap_data, is.infinite)
# 
# heatmap_data[is.na(heatmap_data)] <- 0
# 
# 
# ha = HeatmapAnnotation(
#   Group =sample_info$Sample.ID,
#   
#   col = list(Group = c("RM8231_01_01"= "red","RM8231_03_01"= "blue")
#   ), na_col = "black",
#   annotation_name_side = "left"
# )
# 
# # # Combine the heatmap and the annotation
# Heatmap(as.matrix(t(heatmap_data)), name = "Expression",
#         clustering_distance_rows = "pearson",
#         clustering_method_rows  = "complete", 
#         top_annotation = ha, width = 1000, height = 3500, show_row_names = FALSE,
#         #column_order = (order(group)),
#         column_names_gp = gpar(fontsize = 8), row_names_gp = gpar(fontsize = 5), 
#         use_raster = FALSE,
#         raster_by_magick = requireNamespace("magick", quietly = TRUE),
#         #show_column_names = FALSE
# )
# Heatmap(as.matrix(t(heatmap_data)), name = "Expression",
#         clustering_distance_rows = "pearson",
#         clustering_method_rows  = "complete", 
#         top_annotation = ha, width = 1000, height = 3500,show_row_names = FALSE,
#         column_order = order(group),
#         column_names_gp = gpar(fontsize = 8), row_names_gp = gpar(fontsize = 5), 
#         use_raster = FALSE,
#         raster_by_magick = requireNamespace("magick", quietly = TRUE),
#         #show_column_names = FALSE
# )
