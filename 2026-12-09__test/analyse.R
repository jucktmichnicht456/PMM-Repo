# Praxistest 2026-12-09 — Bäckerei & Studierende (Nachbearbeitung)
library(tidyverse)

# 1. Einlesen: Semikolon als Trennzeichen und Dezimalkomma -> read_csv2()
daten <- read_csv2("daten/teiglinge.csv")
daten

# 2. Spalte is_ok: Sollgewicht 80 g, Toleranz +/- 1,5 g; fehlende Gewichte bleiben NA
daten <- daten |>
  mutate(is_ok = if_else(is.na(gewicht_g), NA,
                if_else(abs(gewicht_g - 80) > 1.5,
                        "ausserhalb", "in_Toleranz")))

# 3. Kreuztabelle Linie x is_ok und Chi-Quadrat-Test
tab <- table(daten$linie, daten$is_ok)
tab
chisq.test(tab)
