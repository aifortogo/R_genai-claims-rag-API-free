


# check for installed packages and install them if they are not installed
# install <- function(packages){
#   new.packages <- packages[!(packages %in% installed.packages()[, "Package"])]
#   if (length(new.packages))
#     install.packages(new.packages, dependencies = TRUE)
#   sapply(packages, require, character.only = TRUE)
# }
# 
# 
# 
# 
# update.packages(ask = FALSE, repos = 'https://cran.rstudio.org')
# install.packages('knitr', repos = c('https://xran.yihui.name', 'https://cran.rstudio.org'))

# install.packages("DataExplorer-develop", lib='C:/Library',repos = NULL)


rm(list = ls())
library("viridisLite")
#library("viridis")
library('versions')
library("data.table")
library("stringr")
library("ggplot2")
library("rmarkdown")
library("pander")
library("knitr")
library("caret") 
library("tidyr")
library("gridExtra")
library("grid")
require("VIF")
require("cvTools")
require("marmap")
library("htmltools")
library("vembedr")

#install.packages("xfun", type = "binary")
 

# 
# htmlFileName <- "genai-claims-rag-API-free_usecase_fr.html"
# rmarkdown::render('E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/genai-claims-rag.Rmd',  
#                   encoding = 'UTF-8',
#                   output_file=htmlFileName,
#                   output_dir="E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/Data_Out/")




htmlFileName <- "genai-claims-rag-API-free_usecase_en.html"
 rmarkdown::render('E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/genai-claims-rag_en.Rmd',  
                   encoding = 'UTF-8',
                   output_file=htmlFileName,
                   output_dir="E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/Data_Out/")



# 
# 
# htmlFileName <- "genai-claims-rag-API-free_usecase_en_gemini.html"
# rmarkdown::render('E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/genai-claims-rag_en_gemini.Rmd',  
#                   encoding = 'UTF-8',
#                   output_file=htmlFileName,
#                   output_dir="E:/data/Projects/Gen_AI_business_case_with_RAG/Triage_et_extraction_de_sinistre/genai-claims-rag/R_genai-claims-rag-API-free/Data_Out/")
