# Praxistest PMM — 5AHWIT — 9. Dezember 2026 (Nachbearbeitung)

## Aufgabe 1 — Teiglinge in der Bäckerei in R
- Projekt `2026-12-09__test.Rproj` und Skript `analyse.R` angelegt.
- `daten/teiglinge.csv` mit `read_csv2()` eingelesen (Semikolon-Trennzeichen, Dezimalkomma).
- Spalte `is_ok` mit Sollgewicht 80 g und Toleranz ± 1,5 g erstellt (`NA` bleibt `NA`).
- Ergebnis: `X-squared = 13.331, df = 3, p-value = 0.003973`.

## Aufgabe 2 — Dieselbe Auswertung in Excel
- Vollständig in `baeckerei.xlsx` mit Formeln berechnet (Summen, Erwartet, Abweichung, Zellbeiträge, `X² = 13,33`, `df = 3`, `p-Wert = 0,0040`).

## Aufgabe 3 — Zusammenhang von X², df und p-Wert

- **3a:** Die drei p-Werte sind **0,00026** (`df = 1`), **0,0040** (`df = 3`) und **0,038** (`df = 6`). Sie unterscheiden sich, weil der p-Wert immer aus `X²` **und** `df` gemeinsam entsteht. `df` legt den Maßstab fest: bei mehr Freiheitsgraden muss `X²` größer sein, um denselben p-Wert zu erreichen.
- **3b:** `X²` verdoppelt sich auf **26,66**. Die Anteile bleiben gleich und die Linien unterscheiden sich nicht stärker als vorher – nur die Fallzahl ist gewachsen.
- **3c:** `X² = 2,1` liegt unter dem Grenzwert `7,81` für `df = 3`, der p-Wert ist also größer als 0,05 (ca. 0,55). $H_0$ wird beibehalten: Es gibt keinen Beleg dafür, dass die vier Linien unterschiedlich viele Teiglinge außerhalb der Toleranz liefern (damit ist aber nicht bewiesen, dass sie gleich gut sind).
- **3d:** Nein. Erstens gehen bei den Studierenden rund 362.000 Fälle in den Test ein (in der Bäckerei nur 392) – `X²` wächst mit der Fallzahl. Zweitens hat die Tabelle 60 Zellen statt 8, und über mehr Zellen wird summiert. Wie stark der Zusammenhang ist, zeigt `X²` allein nicht.

## Aufgabe 4 — Studierendendaten ausführen und interpretieren (`studierende.R`)

- **4a:** Höchster Frauenanteil im Bachelor: **Gesundheit und Soziales (76,9 %)**. Niedrigster Frauenanteil im Bachelor: **Informatik und Kommunikation (20,4 %)**.
- **4b (Drei Zellen mit großer Abweichung):**
  - Informatik, Bachelor männlich: **+79,9** (deutlich mehr Männer als erwartet)
  - Pädagogik, Bachelor weiblich: **+69,4** (deutlich mehr Frauen als erwartet)
  - Technik und Ingenieurwesen, Bachelor männlich: **+69,4** (deutlich mehr Männer als erwartet)
- **4c (Beobachtungen zum Gesamtbild):**
  - Im Bachelor werden in Pädagogik, Kunst/Geisteswissenschaften und Gesundheit/Soziales mehr Frauen beobachtet als erwartet; in Informatik und Technik/Ingenieurwesen deutlich mehr Männer.
  - In Wirtschaft und Recht sind es im Bachelor weniger Studierende als erwartet (`-42,4` / `-30,1`), im Master mehr (`+44,4` / `+53,2`), während der Frauenanteil fast gleich bleibt (53,2 % vs. 53,6 %).
  - Vom Bachelor zum Doktorat sinkt der Frauenanteil in den meisten Fachrichtungen (z. B. Kunst/Geisteswissenschaften von 65,7 % auf 55,3 %); Ausnahmen sind Land-/Forstwirtschaft (47,0 % auf 60,1 %) und Pädagogik (70,5 % auf 77,4 % im Master, 75,4 % im Doktorat).
- **4d (Erklärungen & Grenzen des Tests):** Mögliche Erklärungen sind unterschiedliche gesellschaftlich geprägte Interessen/Schulfächer, fehlende Vorbilder in bestimmten Fächern oder unterschiedliche Berufswünsche. Wichtig: Der Chi-Quadrat-Test zeigt **nur einen Zusammenhang**, aber **keine Ursache**.
