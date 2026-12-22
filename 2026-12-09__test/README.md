# Aufgabe 2026-12-09 — Praxistest Bäckerei & Studierende

## Umsetzung (`analyse.R`)
- Die Datei `daten/teiglinge.csv` wird mit `read_csv2()` eingelesen (Semikolon als Trennzeichen, Komma als Dezimaltrennzeichen).
- Mit `mutate()` und `if_else()` wird die Spalte `is_ok` erzeugt: Sollgewicht $80\,\text{g}$, Toleranz $\pm 1{,}5\,\text{g}$; fehlende Werte (`NA`) bleiben `NA`.
- Danach wird mit `table(daten$linie, daten$is_ok)` die Kreuztabelle erstellt und mit `chisq.test(tab)` auf Unabhängigkeit getestet.

## Verständnisfragen
- **Sehr hohes $\chi^2$ vs. hohe `df`:** Ein großes $\chi^2$ bedeutet eine große Abweichung zwischen beobachteten und erwarteten Häufigkeiten. Bei vielen Freiheitsgraden (`df`) ist aber auch unter $H_0$ ein größerer $\chi^2$-Wert zu erwarten — entscheidend ist daher immer das Verhältnis von $\chi^2$ zu `df` bzw. der daraus berechnete $p$-Wert.
- **$p$-Wert:** Ist $p < 0{,}05$, wird $H_0$ (Unabhängigkeit von Linie und Ausschussrate) verworfen: die Linien unterscheiden sich signifikant in ihrem Ausschussanteil.
