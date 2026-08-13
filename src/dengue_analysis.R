# Run this script from the repository root.
# Install dependencies first with: Rscript setup/install_packages.R

denguedata=read.csv("data/dengue_survey_data.csv", header=TRUE,sep=",",
                    na.strings = c("", " ", "NA"))
denguedata
dim(denguedata)

is.na(denguedata)
colSums(is.na(denguedata))
which(is.na(denguedata$Area))
which(is.na(denguedata$HouseType))

clean_data = denguedata[!is.na(denguedata$Area) &
                          !is.na(denguedata$HouseType), ]

clean_data


library(VIM)

aggr(denguedata, col=c('blue','red'), numbers=TRUE, sortVars=TRUE)



x = clean_data$Age

Q1 = quantile(x, 0.25, na.rm = TRUE)
Q3 = quantile(x, 0.75, na.rm = TRUE)
IQR_value = IQR(x, na.rm = TRUE)

lower_bound = Q1 - 1.5 * IQR_value
upper_bound = Q3 + 1.5 * IQR_value

outliers_age = x[x < lower_bound | x > upper_bound]
outliers_age


clean_data$Age_out <- ifelse(clean_data$Age < lower_bound |
                               clean_data$Age > upper_bound,
                             NA,
                             clean_data$Age)

mean_age <- mean(clean_data$Age_out, na.rm = TRUE)

clean_data$Age_Mean <- ifelse(is.na(clean_data$Age_out),
                         mean_age,
                         clean_data$Age_out)
clean_data


median_age <- median(clean_data$Age_out, na.rm = TRUE)

clean_data$Age_median <- ifelse(is.na(clean_data$Age_out),
                                median_age,
                                clean_data$Age_out)
clean_data


Mode <- function(x) {
  ux <- unique(x)
  ux[which.max(tabulate(match(x, ux)))]
}

mode_age <- Mode(clean_data$Age_out)

clean_data$Age_mode <- ifelse(is.na(clean_data$Age_out),
                              mode_age,
                              clean_data$Age_out)
clean_data



clean_data$AreaTypeinumeric=factor(clean_data$AreaType,
                                   
                                   levels=c("Developed","Undeveloped"),labels=c(1,2))
clean_data


library(dplyr)


x<-clean_data$Age_Mean
clean_data$x_norm <- (x - min(x)) / (max(x) - min(x))       
clean_data

 
sum(duplicated(clean_data))
clean_data1 <- distinct(clean_data)
sum(duplicated(clean_data1))


filter_Age <- filter(clean_data1,
                       Age >= 20 & Age <= 50)
filter_Age

filter_area <- filter(clean_data1, AreaType == "Developed")
filter_area


valid_gender <- c("Male", "Female")
invalid_rows_original <- denguedata[!(denguedata$Gender %in% valid_gender), ]
invalid_rows_original
sum(!(denguedata$Gender %in% valid_gender))

clean_data1$Gender_fixed <- ifelse(
  grepl("^m", clean_data1$Gender, ignore.case = TRUE), "Male",
  "Female"
)
clean_data1


table(clean_data1$Outcome)

majority_data <- clean_data1 %>% filter(Outcome == 1) 
minority_data <- clean_data1 %>% filter(Outcome == 0)

minority_up <- minority_data %>% sample_n(nrow(majority_data), replace = TRUE)

balanced_data <- rbind(majority_data, minority_up)

balanced_data

table(balanced_data$Outcome)



dataset <- clean_data1   
set.seed(123)
n <- nrow(dataset)

train_index <- sample(1:n, size = 0.7 * n)


train_data <- dataset[train_index, ]
test_data  <- dataset[-train_index, ]

nrow(train_data)
nrow(test_data)



vars = c("Age_Mean","NS1","IgG","IgM","Outcome")
summary(clean_data1[vars])

clean_data1 %>% 
  group_by(Outcome) %>% 
  summarise(
    Mean_Age = mean(Age_median, na.rm = TRUE ),
    Median_Age = median(Age_median, na.rm = TRUE),
    SD_Age = sd(Age_median, na.rm = TRUE),
    IQR_Age = IQR(Age_median, na.rm = TRUE),
    
    Mean_NS1 = mean(NS1, na.rm = TRUE),
    Median_NS1 = median(NS1, na.rm = TRUE),
    SD_NS1 = sd(NS1, na.rm = TRUE),
    IQR_NS1 = IQR(NS1, na.rm = TRUE),
    
    Mean_IgM = mean(IgM, na.rm = TRUE),
    Median_IgM = median(IgM, na.rm = TRUE),
    SD_IgM = sd(IgM, na.rm = TRUE),
    IQR_IgM = IQR(IgM, na.rm = TRUE),
    
    Mean_IgG = mean(IgG, na.rm = TRUE),
    Median_IgG = median(IgG, na.rm = TRUE),
    SD_IgG = sd(IgG, na.rm = TRUE),
    IQR_IgG = IQR(IgG, na.rm = TRUE))


clean_data1 %>%
  group_by(AreaType) %>%
  summarise(Mean_Age = ceiling(mean(Age_median, na.rm = TRUE)))


clean_data1 %>%
  group_by(AreaType) %>%
  summarise(
    SD_NS1  = sd(NS1, na.rm = TRUE),
    VAR_NS1 = var(NS1, na.rm = TRUE),
    IQR_NS1 = IQR(NS1, na.rm = TRUE),
    RANGE_NS1 = max(NS1, na.rm = TRUE) - min(NS1, na.rm = TRUE)
  )
