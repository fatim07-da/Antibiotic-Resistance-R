# Working directory
getwd()

# 1. Load raw data
isolates <- read.csv("data/Combined_2019_2022_Data_de_id.csv")

# 2. Dimensions of the data
dim(isolates) # 1114 observations (rows) and 94 columns

# 3. Firstvalu es
head(isolates)
names(isolates) # it gives us the name of each column

# 4. Extract the ampicillin results as a vector
ampicillin <- isolates$ampicillin_result.y

# 5. First 10 values
head(ampicillin, 10) # 0  1 NA  0  0  0  0  0  1  0
    # 0=No resistance; 1=Resistance; NA=missing
    
# 6. Number of values
length(ampicillin) # 1114

# 7. Count each value including missing ones 
table(ampicillin, useNA="ifany")
    # ampicillin
    # 0    1   <NA> 
    # 536  449  129

# 8. Count resistant isolates
sum(ampicillin) # NA
n_resistant <- sum(ampicillin, na.rm=TRUE) # 449, NA are removed

# 9. Count tested isolates
n_tested <- sum(!is.na(ampicillin)) # true for each non missing value: 985 tested isolates

# 10. Resistance rate 
resistance_rate <- (n_resistant/n_tested)*100 
    # 45.58% of resistance to ampicillin
