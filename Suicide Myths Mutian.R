## Suicide Myths ##

## Authors: 
## A, Mason & M, Tait

##Setup === install packages first
install.packages("car")
install.packages("gt")
library(tidyverse)
library(car)
library(gt)

## Data Wrangle ===
## Read in data
# data <- read.csv("C:/Users/amason/OneDrive - The University of Waikato/Academic - Waikato/Research/4. On-Going/Suicide Myths/Data/Master Tidy/Suicide_Myths_Students_20240618.csv")

sp <- Microsoft365R::sharepoint_site("https://waikatouniversitynz.sharepoint.com/teams/team-mason-research-group/")
drive <- sp$get_drive("Projects")

foo <- drive$get_item("Suicide Prevention Myths & Actions/Otago 22 Study/Data/Master Tidy/Suicide_Myths_Students_20240618.csv")
temp_path_csv <- tempfile(fileext = ".csv")
foo$download(dest = temp_path_csv)
data <- readr::read_csv(temp_path_csv)

