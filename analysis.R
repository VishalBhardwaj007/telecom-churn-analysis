data <- read.csv("C:/Users/visha/Downloads/final_data.csv")
str(data)
library(ggplot2)
ggplot(data, aes(x = tenure, fill = Churn)) +
  geom_histogram(binwidth = 5) +
  labs(title = "Customer Tenure vs Churn")
ggplot(data, aes(x = MonthlyCharges, fill = Churn)) +
  geom_density(alpha = 0.5) +
  labs(title = "Monthly Charges vs Churn")
ggplot(data, aes(x = Contract, fill = Churn)) +
  geom_bar(position = "fill") +
  labs(title = "Contract Type vs Churn", y = "Proportion")
data$Churn <- trimws(data$Churn)
data$Churn <- as.factor(data$Churn)
levels(data$Churn)
data$Churn_binary <- ifelse(data$Churn == "Yes", 1, 0)
model <- glm(Churn_binary ~ tenure + MonthlyCharges + Contract,
             data = data,
             family = "binomial")

summary(model)
data$prob <- predict(model, type = "response")
data$pred <- ifelse(data$prob > 0.5, 1, 0)

table(data$pred, data$Churn_binary)