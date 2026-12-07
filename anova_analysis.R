
df <- read.csv("cleaned (1).csv")
df$Education <- factor(df$Education,
  levels = c("Below College", "College", "Bachelor", "Master", "Doctor"))

aov_model <- aov(MonthlyIncome ~ Education, data = df)
summary(aov_model)

shapiro.test(residuals(aov_model))

library(car)
leveneTest(MonthlyIncome ~ Education, data = df)

TukeyHSD(aov_model)

