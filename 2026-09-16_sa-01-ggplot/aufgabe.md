# Aufgabe SA-01 — Daten visualisieren

Name: Furkan &nbsp;&nbsp;&nbsp; Abgabe: 2026-12-22

---

## 1. Setup + erstes Ritual

- **Wie viele Zeilen (Pinguine)?** 344 &nbsp; **Wie viele Spalten?** 8
- **Welchen Typ hat `species`?** `<fct>` (Factor) &nbsp; **`body_mass_g`?** `<int>` (Integer)
- **Worin unterscheiden sich `install.packages("tidyverse")` und `library(tidyverse)`?**
  `install.packages("tidyverse")` lädt das Paket einmalig aus dem Internet herunter und installiert es auf dem Computer. `library(tidyverse)` lädt das bereits installierte Paket in der aktuellen R-Sitzung, damit man seine Funktionen nutzen kann (muss bei jedem Neustart von R wieder ausgeführt werden).

---

## 2. Die Grammatik übertragen

- **Steigt die Körpermasse mit der Flossengröße für alle drei Arten?**
  Ja, bei allen drei Pinguinarten (Adelie, Chinstrap, Gentoo) zeigt sich ein positiver Zusammenhang: größere Flossen gehen mit höherer Körpermasse einher.
- **Welche Art ist am schwersten?**
  Gentoo.

---

## 3. Vorhersagen

**a)** `geom_point(color = "red")` vs. `aes(..., color = species)`:
- **Vorhersage:** Im ersten Plot werden alle Punkte einheitlich rot gefärbt (ohne Legende). Im zweiten Plot werden die Punkte nach der Pinguinart (`species`) unterschiedlich eingefärbt und es erscheint eine Legende.
- **R-Ergebnis:** Bestätigt die Vorhersage.

**b)** `+` am Zeilenanfang:
- **Vorhersage:** R führt die erste Zeile `ggplot(...)` sofort als vollständigen Befehl aus und gibt einen leeren Plot aus; die zweite Zeile `+ geom_histogram(...)` führt zu einem Fehler, weil ein Ausdruck nicht mit `+` beginnen kann.
- **R-Ergebnis:** `Error: Cannot use "+"; did you mean to put it at the end of the previous line?` (bzw. `unexpected '+'`).

---

## 4. Eine eigene Frage finden

- **Meine Frage:** Hängt die Schnabellänge (`bill_length_mm`) mit der Schnabeltiefe (`bill_depth_mm`) zusammen?
- **Was zeigt der Plot?** Der Plot zeigt die Verteilung der Schnabellänge gegen die Schnabeltiefe inklusive Trendlinie (`geom_smooth()`). Über alle Arten hinweg wirkt der Zusammenhang leicht negativ, innerhalb der einzelnen Arten (farblich getrennt) ist er jedoch positiv (Simpson-Paradoxon).
- **Welcher Geom passt zu deiner Frage?** `geom_point()` (Streudiagramm) passt für den **Zusammenhang** zweier metrischer Variablen. Ein Histogramm oder Balkendiagramm würde nur eine einzelne Verteilung bzw. Häufigkeiten von Kategorien zählen und könnte keinen Zusammenhang zwischen zwei Zahlen-Spalten zeigen.

---

## 5. Kapitel-Check (Kap. 2 — Workflow: basics)

- **Warum steht das `+` in `ggplot2` immer am Zeilenende?**
  Weil R eine Zeile sofort auswertet, sobald sie syntaktisch vollständig ist. Steht das `+` am Zeilenende, weiß R, dass der Befehl in der nächsten Zeile weitergeht; steht es am Zeilenanfang, wird die vorherige Zeile allein ausgeführt und die neue Zeile wirft einen Syntaxfehler.
- **Warum speichert man Werte mit `<-` in einem Skript, statt sie in der Konsole direkt auszurechnen?**
  So bleiben die Ergebnisse reproduzierbar, man kann Zwischenschritte jederzeit wiederverwenden und das gesamte Skript später erneut ausführen oder teilen.
