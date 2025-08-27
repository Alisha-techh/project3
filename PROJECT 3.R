# Install needed packages if not already installed
install.packages(c("dplyr", "ggplot2", "readr"))

library(dplyr)
library(ggplot2)
library(readr)

# 1. Load Titanic CSV dataset
# Replace path with your actual CSV file path
titanic <- read_csv("titanic.csv")

# Check structure
str(titanic)

# 2. Handle missing values

# Fill missing Age with median Age
titanic$Age[is.na(titanic$Age)] <- median(titanic$Age, na.rm = TRUE)

# Drop rows with missing Embarked (usually few)
titanic <- titanic %>% filter(!is.na(Embarked))

# Convert Embarked to factor (optional)
titanic$Embarked <- as.factor(titanic$Embarked)

# 3. Convert categorical columns to numeric/factors

# Convert Sex to factor
titanic$Sex <- factor(titanic$Sex)

# Convert Pclass to factor with labels
titanic$Pclass <- factor(titanic$Pclass,
                         levels = c(1, 2, 3),
                         labels = c("1st Class", "2nd Class", "3rd Class"))

# Convert Survived to factor with labels
titanic$Survived <- factor(titanic$Survived,
                           levels = c(0,1),
                           labels = c("No", "Yes"))

# 4. Plot survival rate by gender

ggplot(titanic, aes(x = Sex, fill = Survived)) +
  geom_bar(position = "fill") +
  ylab("Proportion") +
  ggtitle("Survival Rate by Gender") +
  scale_fill_manual(values = c("red", "green")) +
  theme_minimal()

# 5. Plot survival rate by passenger class

ggplot(titanic, aes(x = Pclass, fill = Survived)) +
  geom_bar(position = "fill") +
  ylab("Proportion") +
  ggtitle("Survival Rate by Passenger Class") +
  scale_fill_manual(values = c("red", "green")) +
  theme_minimal()

# 6. Plot survival rate by gender and class

ggplot(titanic, aes(x = Sex, fill = Survived)) +
  geom_bar(position = "fill") +
  facet_wrap(~ Pclass) +
  ylab("Proportion") +
  ggtitle("Survival Rate by Gender and Passenger Class") +
  scale_fill_manual(values = c("red", "green")) +
  theme_minimal()
