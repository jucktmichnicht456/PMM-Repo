# ==============================================================================
# Aufgabe KM7-02 - Der Chi-Quadrat-Test
# Skript: analyse.R
# ==============================================================================

library(tidyverse)
# ------------------------------------------------------------------------------
# 0. Daten einlesen & Kreuztabelle erstellen
# ------------------------------------------------------------------------------
# Dein Windows-Pfad (mit / formatiert, damit R ihn lesen kann):
csv_pfad <- "C:/Users/n_sey/OneDrive/Dokumente/Furkan Schule/PMM Graf/GRG-PMM/assets/betriebsdaten.csv"

daten <- read_csv(csv_pfad) |>
  mutate(iok = if_else(
    is.na(masse_mm), NA_character_,
    if_else(abs(masse_mm - 10) > 0.15, "ausserhalb", "in_Toleranz")
  ))

tab <- table(daten$maschine, daten$iok)
tab


cat("--- Beobachtete Kreuztabelle ---\n")
print(tab)
cat("\nRandsummen:\n")
print(addmargins(tab))


# ------------------------------------------------------------------------------
# 1. Erwartete Häufigkeiten (H0)
# ------------------------------------------------------------------------------
# Formel: (Zeilensumme * Spaltensumme) / Gesamtsumme
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)

cat("\n--- Erwartete Häufigkeiten unter H0 ---\n")
print(round(erwartet, 2))


# ------------------------------------------------------------------------------
# 2. Teststatistik von Hand vs. R
# ------------------------------------------------------------------------------
# Formel je Zelle: (beobachtet - erwartet)^2 / erwartet
beitraege <- (tab - erwartet)^2 / erwartet

cat("\n--- Beiträge zur Chi-Quadrat-Statistik je Zelle ---\n")
print(round(beitraege, 4))

cat("\nSumme aller Beiträge (X^2):", round(sum(beitraege), 3), "\n")


# ------------------------------------------------------------------------------
# 3. Unabhängigkeitstest (Chi-Quadrat vs. Fisher)
# ------------------------------------------------------------------------------
cat("\n--- Pearson's Chi-Quadrat-Test ---\n")
chi_res <- chisq.test(tab)
print(chi_res)

cat("\n--- Fisher's Exact Test ---\n")
fisher_res <- fisher.test(tab)
print(fisher_res)


# ------------------------------------------------------------------------------
# 4. Anpassungstests gegen 10 % Sollquote (Aufgabe 4)
# ------------------------------------------------------------------------------
quoten <- daten |>
  filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(
    n = n(),
    aus = sum(iok == "ausserhalb"),
    .groups = "drop"
  ) |>
  mutate(in_toleranz = n - aus)

cat("\n--- Aggregierte Maschinendaten ---\n")
print(quoten)

cat("\n--- Anpassungstests je Maschine gegen 10 % Soll-Ausschuss ---\n")
lapply(split(quoten, quoten$maschine), function(q) {
  cat("\nErgebnis für Maschine:", q$maschine, "\n")
  chisq.test(c(in_Toleranz = q$in_toleranz, ausserhalb = q$aus), p = c(0.9, 0.1))
})

