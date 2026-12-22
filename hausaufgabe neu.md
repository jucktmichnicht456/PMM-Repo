# Aufgabe KM7-02 — Der Chi-Quadrat-Test

Name: _____________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** Navarro, [Statistik für Human- und Sozialwissenschaftler](https://learningstatisticswithr.com/book/)
(Pflicht) — **Kap. 12, Chi-Quadrat-Tests**. Aufgaben 4 und 6 beziehen sich
auf das Kapitel. Voraussetzung ist
[Lektion KM5-02](../KM5-02-binomialverteilung-und-annahmeschwelle/lesson.html)
(Binomialverteilung) — der Anpassungstest ist ihre Anwendung.

> **Setup-Ritual:** RStudio-Projekt `pmm-km7-02`, Skript `analyse.R`.
> **Daten:** `assets/betriebsdaten.csv` — Sollmaß 10,00 mm, Toleranz
> ± 0,15 mm. Gültige Messungen: 116 (vier fehlen und werden NA).

---

## 0. Der Datensatz

```r
library(tidyverse)
daten <- read_csv(".../assets/betriebsdaten.csv") |>
  mutate(iok = if_else(is.na(masse_mm), NA,
              if_else(abs(masse_mm - 10) > 0.15,
                      "ausserhalb", "in_Toleranz")))
tab <- table(daten$maschine, daten$iok)
tab
```

```
          ausserhalb  in_Toleranz
M1                0           37
M2                0           39
M3                6           34
Sum               6          110
```

---

## 1. Vorhersagen (ohne R — erst hinschreiben!)

**a)** Wie viele gültige Messungen hat die Tabelle insgesamt?
116 Warum nicht 120? Weil vier Messungen fehlen und NA werden

**b)** Wie viele Ausschusteile wären bei **Unabhängigkeit** (H0) in Zeile
M1 zu erwarten? Rechne die Formel von Hand:

$$\text{erwartet}_{ij} = \frac{\text{Zeilensumme}_i \cdot \text{Spaltensumme}_j}{\text{Gesamtsumme}}$$

37*6/116


Erwartet M1 außen: 1.91

**c)** Wie viele der sechs Zellen liegen erwartungsgemäß unter 5? Die Regel
verlangt: mindestens 80 % müssen &ge; 5 sein. Ist sie hier erfüllt?
Nein, nicht erfüllt. Welches Testverfahren folgt daraus? Exakter Test nach Fisher

---

## 2. Die Teststatistik von Hand

**a)** Berechne den Beitrag jeder der drei Zellen in der Spalte
„außerhalb":

$$\frac{(\text{beobachtet} - \text{erwartet})^2}{\text{erwartet}}$$

| Zelle | beobachtet | erwartet | Beitrag |
|-------|-----------|----------|---------|
| M1 außerhalb | | | | 1.91 | 1.91
| M2 außerhalb | | | | 2.02 | 2.02
| M3 außerhalb | | | | 2.07 | 7.46

**b)** Berechne dieselbe Tabelle mit R und vergleiche Zelle für Zelle.
Wo weicht deine Handrechnung am stärksten ab, und warum?

```r
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
round((tab - erwartet)^2 / erwartet, 4)
```

Summe der Beiträge: 12.01415 &nbsp; `chisq.test(tab)$statistic`: 12.02182 

**c)** Welche Zelle trägt den größten Beitrag bei? Ist das die Zelle mit
der größten relativen Abweichung, oder die mit dem kleinsten Nenner?
Begründe. M3 außerhalb, sie hat die größte relative Abweichung (fast dreimal so viele Fehler wie erwartet: 6 statt 2,07). Da dieser große Abstand im Zähler quadriert wird (rund 15,44), überwiegt das den leicht kleineren Nenner der anderen Zellen deutlich.

---

## 3. Der Unabhängigkeitstest

```r
chisq.test(tab)
fisher.test(tab)
```

- X&sup2;: 12.022 &nbsp; df: 2
- p-Wert (Chi): 0.002451858 &nbsp; p-Wert (Fisher): 0.003176655
- Warum weichen die beiden leicht ab? 
Der Chi-Test ist eine mathematische Näherung , die bei kleinen Zellwerten (< 5) ungenau wird, der Fisher-Test rechnet exakt.

**a)** Wie berechnet man die df? Zeige die Formel und die Zahlen:

df = ( 3 − 1) · ( 2 − 1) = 2

**b)** R gibt eine Warnung aus. Schreib sie wörtlich auf:

Warning message: In chisq.test(tab) : Chi-squared approximation may be incorrect

**c)** Übersetze den Chi-p-Wert in einen deutschen Satz, in dem die Zahl
0,0025 vorkommt. Dann sag, was daraus folgt (H0 verwerfen oder
behalten). 
Ohne echten Zusammenhang wäre ein solches Ergebnis nur in 0,0025 (0,25 %) der Fälle rein zufällig zu beobachten; da p < 0,05, wird H0 verworfen. 

---

## 4. Der Anpassungstest

Der Kunde gibt eine Sollquote von **10 % Ausschuss** vor.

**a)** Rechne die Anpassungstests für alle drei Maschinen:

```r
quoten <- daten |> filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(n = n(), aus = sum(iok == "ausserhalb"),
            .groups = "drop") |>
  mutate(in_toleranz = n - aus)

# Anpassungstest je Maschine gegen 10 % Ausschuss
lapply(split(quoten, quoten$maschine), function(q) {
  suppressWarnings(
    chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1)))
})
```

| Maschine | beobachtet | erwartet | X&sup2; | p-Wert |
|----------|-----------|----------|--------|--------|
| M1 | 37 / 0 | 37 / 3,7 |          4.1111 | 0.0426
| M2 | 39 / 0 | 39 / 3,9 |          4.3333 | 0.03737
| M3 | 34 / 6 | 36 / 4,0 |          1.1111 | 0.2918 

> Warum `suppressWarnings()`? Der Test warnt auch hier vor der
> Näherung — in Aufgabe 5 siehtst du, ob die Warnung berechtigt ist.

**b)** Welche Maschine fällt statistisch auf? In <strong>welche
Richtung</strong> weicht sie ab — und wie erkennst du das, wenn der Test
nur einen p-Wert liefert? 
M1 und M2 fallen auf, weil ihr p-Wert unter 0,05 liegt. Sie weichen positiv ab – sie haben 0 Fehler statt der erwarteten ~4 Teile. 
Der p-Wert zeigt nur, dass etwas abweicht, aber nicht die Richtung; ob das gut oder schlecht ist, sieht man erst, wenn man beobachtet mit erwartet vergleicht.

**c)** Erkläre in 3 Sätzen, warum ein Anpassungstest gegen eine
Sollverteilung <em>kein</em> Güftest für den Prozess ist.

Der Test prüft nur, ob Zahlen abweichen, nicht ob das gut oder schlecht ist. Eine perfekte Maschine mit 0 Fehlern weicht statistisch genauso ab wie eine kaputte. Deshalb sagt der Test nichts über die echte Prozessqualität aus.

**d)** M3 hat 6 von 40 Ausschusteilen, M1 und M2 keine. Welche Frage
beantwortet der Anpassungstest, und welche <em>nicht</em>?

Beantwortet: Passt eine einzelne Maschine zur 10-%-Vorgabe?
Beantwortet nicht: Welche Maschine im Vergleich besser oder schlechter ist.

---

## 5. Voraussetzungen prüfen

**a)** Welche der sechs erwarteten Häufigkeiten liegen unter 5? Trage sie ein:

M1/M2/M3 außerhalb.
Wie viele Prozent der Zellen sind das? 50%

**b)** Die 80-%-Regel verlangt also: erfüllt / nicht erfüllt
(nicht erfüllt). Was bedeutet das für die Verlässlichkeit von
`p = 0,0025`? 
Der p-Wert ist nicht verlässlich, weil die Chi-Quadrat-Näherung verletzt ist (besser Fisher-Test nutzen).

**c)** R gibt <em>auch</em> beim Anpassungstest aus Aufgabe 4 eine
Warnung aus. Führe ihn ohne `suppressWarnings()` aus und notiere den Wortlaut.
Chi-squared approximation may be incorrect
Warum? Überlege, wie viele Fälle je Zelle erwartet werden — bei M1 sind
das 37 in Toleranz gegen 3,7 außerhalb. Was folgt daraus für die
Verlässlichkeit aller p-Werte in Aufgabe 4? 
Bei allen Maschinen liegt der erwartete Ausschuss unter 5 (3,7; 3,9; 4,0). Daher sind auch hier alle p-Werte nur ungenaue Näherungen und mit Vorsicht zu interpretieren.

---

## 6. Kapitel-Check (Navarro Kap. 12)

**a)** Nenne die **drei** Voraussetzungen des Chi-Quadrat-Tests aus dem
Kapitel und prüfe, welche in diesem Datensatz erfüllt sind:

1. Häufigkeitsdaten (Zähldaten): Es müssen ganze Zahlen vorliegen, keine Prozent- oder Mittelwerte. → Erfüllt
2. Unabhängigkeit der Beobachtungen: Jedes Bauteil wird genau einmal gezählt. → Erfüllt
3. Erwartete Häufigkeiten groß genug: Mindestens 80 % der erwarteten Werte müssen größergleich 5 sein. → Nicht erfüllt (nur 50 sind größergleich 5)

**b)** Erkläre den Unterschied zwischen Unabhängigkeitstest und
Anpassungstest in eigenen Worten: Welche Frage stellt welcher, und wie
wird in R der Unterschied am Aufruf sichtbar? 
Unabhängigkeitstest: Prüft, ob zwei Merkmale zusammenhängen (z. B. Maschine und Ausschuss).
In R: Aufruf mit einer 2D-Tabelle: chisq.test(tab)

Anpassungstest: Prüft, ob ein Merkmal einer theoretischen Sollverteilung folgt (z. B. 10 % Ausschuss).
In R: Aufruf mit Vektor und Sollwahrscheinlichkeiten: chisq.test(x, p = ...)

**c)** Ein Kollege sagt: „Der Chi-Test sagt, dass M3 schlecht ist, weil
0,0025 < 0,05." Hat er recht? Begründe in 2 Sätzen — denke an Richtung
und daran, was ein Anpassungstest gerade <em>nicht</em> kann.

Nein, er hat nicht recht.  Der Unabhängigkeitstest (p = 0,0025) ist richtungsneutral und sagt nur, dass ein Unterschied existiert, liefert aber keine Wertung wie „schlecht“. Zudem weicht M3 beim Anpassungstest (p = 0,29) gar nicht signifikant von den erlaubten 10 % Ausschuss ab.
