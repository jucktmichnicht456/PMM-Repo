# Aufgabe SA-01: Daten visualisieren mit ggplot2
library(tidyverse)
library(palmerpenguins)

# 1. Setup + erstes Ritual
glimpse(penguins)

# 2. Die Grammatik uebertragen
ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossengroesse (mm)", y = "Koerpermasse (g)")

# 4. Eigene Frage: Zusammenhang Schnabellaenge vs. Schnabeltiefe
ggplot(penguins,
       aes(x = bill_length_mm, y = bill_depth_mm, color = species)) +
  geom_point(na.rm = TRUE) +
  geom_smooth(method = "lm", se = FALSE, na.rm = TRUE) +
  labs(
    title = "Zusammenhang zwischen Schnabellaenge und Schnabeltiefe",
    x = "Schnabellaenge (mm)",
    y = "Schnabeltiefe (mm)",
    color = "Art"
  )
