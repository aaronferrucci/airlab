library(lubridate)
library(ggplot2)

data <- read.csv("data.csv")
data$datetime <- as.POSIXct(data$time, origin = "1970-01-01", tz = "America/Los_Angeles")

ggplot(data, aes(x = datetime, y = co2)) +
  geom_line() +
  labs(title = "Air Quality", x = "date/time", y = "CO2 (ppm)") +
  scale_x_datetime(date_breaks = "1 hour", date_labels = "%m/%d %H:%M") + 
  theme(axis.text.x = element_text(angle = 45, hjust = 1))
