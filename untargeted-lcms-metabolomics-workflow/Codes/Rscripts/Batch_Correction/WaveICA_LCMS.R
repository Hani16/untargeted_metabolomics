
library(xcms)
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
#install.packages("patchwork")
library(patchwork)
# 
data = read.delim("D:\\AIREADI/Asari/AIREADI_HILposE5_628221854//export/full_Feature_table.tsv")  # Load TSV file
sample_info_file <- read.delim("D:\\AIREADI/Asari/HILpos_batch_file.txt", header = TRUE, sep = "\t", dec = ".")#("D:\\IndiPharm_Tapestry/\\Asari\\Tapestry_mix_84105033\\export\\full_Feature_table.tsv")  # Load TSV file
#D:\SAMBAI\Asari\\H\SAMBAI_positive_lowless_auc_36162453\export
d1 = data
time_thresh<-NA
void.vol.timethresh = 30
samp.filt.thresh =0.5
feat.filt.thresh = 0.7
num_replicates = 1
#sample_info_file = read.delim(sample_info_file, header = TRUE, sep = "\t", dec = ".")
sample_info_file = unique(filter(sample_info_file, File.Name %in% colnames(data)))
#sample_info_file = subset(sample_info_file, File.Name %in% colnames(data)) 
mapfile = sample_info_file 

# mapfile <- sample_info_file %>% filter(number ==1| 
#                                                     File.Name == "SD_250110_073"|
#                                                     File.Name == "SD_250110_067")#medsum_info_file 
feature_table= data     #feature table with mzs in rows and samples in columns
cols_meta= 11                    #number of columns meta data
corr_modes=c( "WaveICA_2.0")  #Which batch correction modes
#outloc="E:\\SAMBAI\\Asari\\\\H\\H-"                 #output location
#istds=istds,
mapfile=mapfile
#study_id,
#istd_plots= TRUE,
lcms_mode = "HILpos"
log2_transform = FALSE

#Function to perform batch correction using multiple methods
lc_batch_correct<-  function(feature_table= data,     #feature table with mzs in rows and samples in columns
                             cols_meta= cols_meta,                    #number of columns meta data
                             corr_modes=c( "WaveICA_2.0"),  #Which batch correction modes
                             outloc=rcr_outloc,                 #output location
                             #istds=istds,
                             mapfile=mapfile,
                             #study_id,
                             #istd_plots= TRUE,
                             lcms_mode = lcms_mode,
                             log2_transform = FALSE#,
                             #qc_names = qc_names
){
  
  print(paste( "Starting batch correction with ", paste(corr_modes, collapse=", "), sep=""))
  
  bc_res<-c()
    if(corr_modes=="WaveICA_2.0") {
      
      b2_outloc<-paste(outloc,"Batch_Correction/", sep="")
      dir.create(b2_outloc)
      
      print("Starting batch correction with WaveICA")
      
      #Prepare tables for WaveICA1.0
      #Transpose and log2 transform feature intensities
      wi_feature_table<-t(feature_table[,-c(1:cols_meta)]) %>%
        `[<-`(. == 0, value = 1) %>% #Replace zeroes with 1
        log(.,2)
      colnames(wi_feature_table)<-feature_table[,1]
      mapfile$Injection_Order = 1:nrow(mapfile)
      #Run WaveICA1 using batch and sample type variables
      gc_Wave<-WaveICA2.0::WaveICA_2.0(data=wi_feature_table , wf="haar",Injection_Order=mapfile$Injection_Order, K=10, Cutoff=0.1, alpha=0)
      waveICA_res<-as.data.frame(t(gc_Wave$data_wave))
      waveICA_res[waveICA_res < 0]<- 0   
      waveICA_res_e <- (2^waveICA_res)%>% mutate_all((funs((as.numeric(.)))))
      waveICA_res_e[waveICA_res_e <= 1]<- 0   
      # pool_cv_w<- qc_CV(feature_table = waveICA_res,
      #                   mapfile = mapfile,
      #                   #pool1_name = qc_names[1],
      #                   #pool2_name = qc_names[2],
      #                   cols_meta = 0)
      
      #Write Wave ICA corrected table to results
      if(cols_meta == 11){
        wICA_ft_out<-cbind(feature_table[,1:(cols_meta)], waveICA_res_e)      
      } else {
        wICA_ft_out<-cbind(feature_table[,1:(cols_meta)],  waveICA_res_e)
      }
      
      write.table(wICA_ft_out, paste(b2_outloc,lcms_mode, "_LCHRMS", "_Untargeted_WaveICA2.0_BatchCorrected_Feature_Table.tsv", sep=""),
      sep="\t", row.names=FALSE)
      bc_res$wICA<- wICA_ft_out
      
      # batch_eval_plots(feature_table= wICA_ft_out,     #Feature table from data extraction
      #                  mapfile= mapfile,               #Mapfile
      #                  istd_df= istds,                 #Internal standard mzs and rt
      #                  outloc= b2_outloc,                #Where to save pdfs
      #                  corr_mode= "WaveICA2.0",        #Batch correction mode
      #                  istd_plots= istd_plots,
      #                  study_id=study_id,
      #                  cols_meta= cols_meta+2,
      #                  log2_transform = FALSE,
      #                  lc_mode = "LCHRMS"#,
      #                  #qc_names = qc_names
      #
      #)
      
    }   else{
      print("No batch correction method selected. Please select WaveICA")
    }

  
  return(bc_res)
  
} #Function end


lc_batch_correct_data<-  lc_batch_correct(feature_table= data,     #feature table with mzs in rows and samples in columns
                                          cols_meta= 11,                    #number of columns meta data
                                          corr_modes=c( "WaveICA_2.0"),  #Which batch correction modes
                                          outloc="D:\\AIREADI/Asari/",                 #output location
                                          #istds=istds,
                                          mapfile=mapfile,
                                          #study_id,
                                          #istd_plots= TRUE,
                                          lcms_mode = "HILpos",
                                          log2_transform = FALSE#,
                                          #qc_names = qc_names
)
feature_table= data     #feature table with mzs in rows and samples in columns
cols_meta= 11                    #number of columns meta data
corr_modes=c( "WaveICA_2.0")  #Which batch correction modes
outloc="D:\\AIREADI/Asari/"                 #output location
#istds=istds,
mapfile=mapfile
#study_id,
#istd_plots= TRUE,
lcms_mode = "HILpos"
log2_transform = FALSE#,