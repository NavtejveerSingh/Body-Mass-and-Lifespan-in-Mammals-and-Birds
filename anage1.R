library(DBI)
library(RSQLite)

# Reading the tab-delimited file.( NA = BLANK CELLS )
anage <- read.delim("anage_data.txt", na.strings = "")

# Creating SQLite database file and storing the table in it
con <- dbConnect(SQLite(), "anage.sqlite")
dbWriteTable(con, "species", anage, overwrite = TRUE)

# Check that the table is there and count its rows
dbGetQuery(con, "SELECT COUNT(*) AS n FROM species")

#checking column names
colnames(anage)

# SQL QUERY
mammal_bird <- dbGetQuery(con, '
  SELECT "Class", "Genus", "Species", "Specimen.origin", "Data.quality",
         "Maximum.longevity..yrs." AS lifespan_yrs,
         "Body.mass..g." AS body_mass_g
  FROM species
  WHERE "Maximum.longevity..yrs." IS NOT NULL
    AND "Body.mass..g." IS NOT NULL
    AND "Class" IN (\'Mammalia\', \'Aves\')
')

nrow(mammal_bird)
head(mammal_bird)

# log10
mammal_bird$log_lifespan <- log10(mammal_bird$lifespan_yrs)
mammal_bird$log_mass <- log10(mammal_bird$body_mass_g)

# Summary of both new columns
summary(mammal_bird[, c("log_lifespan", "log_mass")])

# Back-transform log values to years and grams by raising 10 to that power
10^quantile(mammal_bird$log_lifespan, c(0, 0.25, 0.5, 0.75, 1))
10^quantile(mammal_bird$log_mass, c(0, 0.25, 0.5, 0.75, 1))

# Geometric mean, converted back
10^mean(mammal_bird$log_lifespan)
10^mean(mammal_bird$log_mass)

#plotting
library(ggplot2)

ggplot(mammal_bird, aes(log_mass, log_lifespan, colour = Class)) +
  geom_point(alpha = 0.6, size = 2) +
  labs(x = "log10(body mass, g)", y = "log10(maximum lifespan, years)")

#regression analysis
model <- lm(log_lifespan ~ log_mass, data = mammal_bird)
summary(model)

#adding captivity and class to model -- comparing the models
model2 <- lm(log_lifespan ~ log_mass + Class + Specimen.origin, data = mammal_bird)
summary(model2)

#ANOVA 
anova(model, model2)

#does the mass effect differ between mammals and birds?
model3 <- lm(log_lifespan ~ log_mass * Class + Specimen.origin, data = mammal_bird)
anova(model2, model3)


par(mfrow = c(1, 2))   # two plots side by side
plot(model2, which = 1:2)

#publication worthy plot
ggplot(mammal_bird, aes(log_mass, log_lifespan, colour = Class)) +
  geom_point(alpha = 0.5, size = 2) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(x = "log10(body mass, g)",
       y = "log10(maximum lifespan, years)",
       colour = "Class") +
  theme_minimal()

ggsave("figures/mass_vs_lifespan.png", width = 7, height = 5)
