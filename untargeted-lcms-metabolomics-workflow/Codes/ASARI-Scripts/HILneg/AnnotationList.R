library(apLCMS)
library(RColorBrewer)
library(xMSanalyzer)
library(xMSannotator)
library(httr)
library(gplots)
library(gplots)
library(RColorBrewer)
library(factoextra)
library(dplyr)
library(tidyverse)

data(keggCompMZ)

data <- data.frame(read.delim("D:\\AIREADI/Asari/Batch_Correction/HILneg_LCHRMS_Untargeted_WaveICA2.0_BatchCorrected_Feature_Table.tsv"))
#sample_info_file <- "D:\\D:\\Thaker_Lab_2024\\Asari\\HILneg\\Annotations_xms_asari\\xMSanalyzer_2.0.7.999_asari_v2\\Stage3b\\HILneg\\HILneg_batch_file.txt" 
#sample_info_file = read.delim(sample_info_file, header = TRUE, sep = "\\t", dec = ".")

data = data[,c(2:ncol(data),1)]
data <- data %>% dplyr::rename(time = rtime)
time_thresh<-NA
void.vol.timethresh = 30
samp.filt.thresh =0.3
feat.filt.thresh = 0.5
num_replicates = 1
metlin.res={}
kegg.res={}
adduct.list=c("M-H")
charge_type = "neg"
outloc="D:\\AIREADI/Asari//Annotation1e5/"
#getwd()
#setwd(outloc)
if(is.na(adduct.list)==FALSE){
  cat("\\n")
  print("*********Stage 5: Mapping m/z values to known metabolites*********")
  cat("\\n")
  annot.res<-KEGG.Annotation(dataA=data,max.mz.diff=15,num_nodes=16,queryadductlist=adduct.list,
                             gradienttype="Acetonitrile",mode=charge_type,outloc=outloc)
  # Merge using dplyr
  annot.res <- data.frame(annot.res) %>% dplyr::rename(mz_temp_unique = mz,  # Use a unique temporary name
                                                       mz = mz.1) %>%        # Then rename mz.1 to mz
    dplyr::rename(mz_matched = mz_temp_unique)
  annot.res <- inner_join(annot.res, data, by = c("mz", "time"))
  annot.res <- annot.res %>%
    dplyr::rename(AnnotationID = KEGGID)
  #fname<-paste(outloc,"/DBmatches_KEGG.txt",sep="")
  
  #write.table(annot.res,file=fname,sep="\t",row.names=FALSE)
  
  annot.res_1<-HMDB.Annotation(dataA=data,max.mz.diff=15,num_nodes=16,queryadductlist=adduct.list,
                             gradienttype="Acetonitrile",mode=charge_type,outloc=outloc)
  annot.res_1 <- data.frame(annot.res_1) %>% dplyr::rename(mz_temp_unique = mz,  # Use a unique temporary name
                                                       mz = mz.1) %>%        # Then rename mz.1 to mz
    dplyr::rename(mz_matched = mz_temp_unique)
  annot.res_1 <- inner_join(annot.res_1, data, by = c("mz", "time"))
  annot.res_1 <- annot.res_1 %>%
    dplyr::rename(AnnotationID = HMDBID)
  #fname<-paste(outloc,"/DBmatches_HMDB.txt",sep="")
  

  #write.table(annot.res,file=fname,sep="\t",row.names=FALSE)
  
  annot.res_2<-LipidMaps.Annotation(dataA=data,max.mz.diff=15,num_nodes=16,queryadductlist=adduct.list,
                                  gradienttype="Acetonitrile",mode=charge_type,outloc=outloc)
  annot.res_2 <- data.frame(annot.res_2) %>% dplyr::rename(mz_temp_unique = mz,  # Use a unique temporary name
                                                       mz = mz.1) %>%        # Then rename mz.1 to mz
    dplyr::rename(mz_matched = mz_temp_unique)
  annot.res_2 <- inner_join(annot.res_2, data, by = c("mz", "time"))
  annot.res_2 <- annot.res_2 %>%
    dplyr::rename(AnnotationID = LM_ID)
  
  annot.res_all <- rbind(annot.res,annot.res_1,annot.res_2)
  
 # annot.res_all$detect_samples <- apply(annot.res_all[grep("^SD|^CP|^IR|^U|^X", colnames(annot.res_all))], 1, function(r) sum(r != 0))
  result <- annot.res_all %>%
    group_by(Name,mz,time) %>%
    #slice_max(order_by = c(detect_samples), n = 1, with_ties = F) %>%
    slice_max(order_by = (AnnotationID), n = 1, with_ties = FALSE) %>%
    #filter(detect_samples>0) %>%
    filter(MatchCategory !="Multiple") %>%
    #filter(Name !="-")%>%
    ungroup()
  
  
  fname<-paste(outloc,"/DBmatches_HMDB_KEGG_LipidMaps_HILnegE5.tsv",sep="")
  write.table(result,file=fname,, sep = "\t", row.names = FALSE, quote = FALSE)
  # annot.res <- ChemSpider.annotation(dataA=data, max.mz.diff = 15, 
  #                                   queryadductlist = adduct.list, xMSannotator.outloc="D:\\Thaker_2024\\Asari\\HILneg\\Annotations_xms_asari\\", 
  #                                   numnodes = 16, 
  #                                   datasources = c(
  #                                     #"KEGG","Human Metabolome Database","LipidMAPS", 
  #                                       "MassBank", "PubChem", "BioCyc", 
  #                                       "SMPDB Small Molecule Pathway Database",
  #                                       "EPA DSSTox", "EPA Toxcast", #"Pesticide Common Names", 
  #                                       "ChEMBL", "ChEBI","NIST"), 
  #                                   tokenstr = NA, maxhits = 30)
  # fname<-paste("D:\\Thaker_Lab_2024\\Asari\\HILneg\\Annotations_xms_asari\\","/DBmatches_ChemSpider.txt",sep="")

}


