
# library(xcms)
# library(apLCMS)
#library(MsExperiment)
library(BiocParallel)
library(dplyr)
library(RColorBrewer)
library(readxl)
library(ggplot2)
library(gridExtra)
#library(xMSanalyzer)
library(writexl)
library(RAMClustR)
library(Spectra)
#library(MsBackendMsp)
library(msentropy)
library(data.table)
library(WaveICA2.0)
library(tibble)
library(limma) 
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
library(sva)
#install.packages("patchwork")
library(patchwork)

data = read.delim("D:\\AIREADI/Asari/AIREADI_HILnegE5_62902958//export/full_Feature_table.tsv")  # Load TSV file
sample_info_file <- read.delim("D:\\AIREADI/Asari/HILneg_batch_file.txt", header = TRUE, sep = "\t", dec = ".")#("D:\\IndiPharm_Tapestry/\\Asari\\Tapestry_mix_84105033\\export\\full_Feature_table.tsv")  # Load TSV file
#sample_info_file <- "D:\\IndiPharm_Tapestry\\Asari\\mix\\mix_batch_file.txt"
#D:\Terry_Lab\Asari\raw_files\mix\Terry_Lab_mix_lowless_auc_36162453\export
cols_to_remove <-c() #c("SD_250205_265", "SD_250205_267", "SD_250205_269")
sample_info_file = unique(filter(sample_info_file, File.Name %in% colnames(data)))
data <- data[, !(colnames(data) %in% cols_to_remove)]
d1= data
time_thresh<-NA
void.vol.timethresh = 30
samp.filt.thresh =0.5
feat.filt.thresh = 0.7
num_replicates = 1
# sample_info_file = read.delim(sample_info_file, header = TRUE, sep = "\t", dec = ".")
# sample_info_file <- sample_info_file #%>% filter(!(File.Name == "SD_250205_265" | File.Name == "SD_250205_267" |File.Name == "SD_250205_269" ))
mapfile = sample_info_file
#colnames(data[6:21]) <- mapfile$FileName
mapfile <- mapfile#medsum_info_file 
feature_table= data     #feature table with mzs in rows and samples in columns
cols_meta= 11                   #number of columns meta data
corr_modes=c( "MetabCombat")  #Which batch correction modes
#outloc="D:\\Thaker_Lab_2024\\Asari\\Thaker_Lab_2024_mix_lowless_auc_218153235\\mix-"                 #output location
#istds=istds,
mapfile=mapfile
#study_id,
#istd_plots= TRUE,
lcms_mode = "HILneg"
log2_transform = FALSE

# Use all cores minus one
num_cores <- 16
bp <- SnowParam(workers=num_cores)

#Function to perform batch correction using multiple methods
lc_batch_correct<-  function(feature_table= data,     #feature table with mzs in rows and samples in columns
                             cols_meta= cols_meta,                    #number of columns meta data
                             corr_modes=c( "MetabCombat"),  #Which batch correction modes
                             outloc=rcr_outloc,                 #output location
                             #istds=istds,
                             mapfile=mapfile,
                             #study_id,
                             #istd_plots= TRUE,
                             #lc_mode = lc_mode,
                             log2_transform = FALSE#,
                             #qc_names = qc_names
){
  
  print(paste( "Starting batch correction with ", paste(corr_modes, collapse=", "), sep=""))
  
  bc_res<-c()
    if(corr_modes=="ComBat") {
      
      b1_outloc<-paste(outloc,"Batch_Correction/", sep="")
      dir.create(b1_outloc)
      
      
      print("Starting batch correction with ComBat")

      #Prepare tables for combat
      combat_dat<-feature_table[,-(1:cols_meta)] #Select intensities only
      combat_dat[is.na(combat_dat)]<- 0
      combat_dat[] <- lapply(combat_dat, function(x) as.numeric(as.character(x)))
      combat_dat <- combat_dat[, order(names(combat_dat))]
      # Sort rows in ascending order based on the 'ID' column using dplyr
      mapfile <- mapfile %>%
        arrange(File.Name)
      #Run ComBat from SVA
      mc_res <- sva::ComBat(dat=combat_dat, batch=mapfile[,c(3)],mod = NULL,
                                          par.prior = F, mean.only = F, ref.batch = NULL,
                            BPPARAM = bp,
                                           prior.plots =F)
      
      #Select intensities only; #Replace NAs and <0 values with zero
      mc_int<-mc_res
      
      #Replace NAs and <0 values with zero
      mc_int <- replace(as.matrix(mc_int),
                        which(is.na(mc_int) == TRUE), 0)
      mc_int <- replace(as.matrix(mc_int),
                        which((mc_int)< 0), 0)
      #If adjusting spectra table from RamClustR, use special table formatting
      if(cols_meta == 11){
        mc_ft_out<-cbind(as.data.frame(feature_table[,1:(cols_meta)]),  mc_int)
      } else {
        mc_ft_out<-cbind(as.data.frame(feature_table[,1:(cols_meta-2)]),   mc_int)
        
      }
      
      bc_res$ComBat<- mc_ft_out
      
      write.table(mc_ft_out, paste(b1_outloc,lcms_mode, "_LCHRMS_Untargeted_NoM-ComBat_BatchCorrected_Feature_Table.tsv", sep=""),
                  sep="\t", row.names=FALSE)
      
    }   else{
      print("No batch correction method selected. Please select ComBat")
    }

  
  return(bc_res)
  
} #Function end


lc_batch_correct_data<-  lc_batch_correct(feature_table= data,     #feature table with mzs in rows and samples in columns
                                          cols_meta=11,                    #number of columns meta data
                                          corr_modes=c( "ComBat"),  #Which batch correction modes
                                          outloc="D:\\AIREADI/Asari/",                 #output location
                                          #istds=istds,
                                          mapfile=mapfile,
                                          #study_id,
                                          #istd_plots= TRUE,
                                          #lc_mode = "mix",
                                          log2_transform = FALSE#,
                                          #qc_names = qc_names
)
feature_table= data     #feature table with mzs in rows and samples in columns
cols_meta= 11                   #number of columns meta data
corr_modes=c( "ComBat")  #Which batch correction modes
outloc="D:\\AIREADI/Asari/"                #output location
#istds=istds,
mapfile=mapfile
#study_id,
#istd_plots= TRUE,
lc_mode = "HILneg"
log2_transform = FALSE#,


  