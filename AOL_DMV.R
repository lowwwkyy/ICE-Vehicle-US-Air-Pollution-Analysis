# okky sudibyo rades adalah seorang pria sigma
# mrcel april giovano

# IMPORTS
library(ggplot2)

# SET WORKING DIRECTORY
setwd("C:/Okky/BINUSIAN/Semester 4/Data Mining/AOL/")
df <- read.csv("global_energy_consumption.csv")
View(df)

# GENERAL CHARACTERISTIC
head(df)

str(df)

summary(df)

sum(duplicated(df))

sum(is.na(df))  # Total number of missing values in the entire dataframe

colnames(df)

ggplot(df, aes(x = Year, y = `Total.Energy.Consumption..TWh.`)) +
  geom_bar(stat = "summary", fun = "sum", fill = "blue", alpha = 0.7) +
  theme_minimal() +
  labs(title = "Total Energy Consumption per Year", x = "Year", y = "Total Energy Consumption (TWh)")

ggplot(df, aes(x=Year, y=`Total.Energy.Consumption..TWh.`)) + 
  geom_line(color="blue") +
  geom_point(color="red") +
  ggtitle("Energy Price Index Over the Years") +
  xlab("Year") +
  ylab("Energy Price Index (USD/kWh)") +
  theme_minimal()

#Warning messages:
# 1: In geom_line(color = "blue") :
#  All aesthetics have length 1, but the data has 10000 rows.
#ℹ Please consider using annotate() or provide this layer with data containing a single
#row.
#2: In geom_point(color = "red") :
#  All aesthetics have length 1, but the data has 10000 rows.
#ℹ Please consider using annotate() or provide this layer with data containing a single
# row.