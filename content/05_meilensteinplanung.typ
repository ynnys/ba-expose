= Meilensteinplanung <meilensteine>

// ENTWURF (Claude, 30.11.2026) – Bearbeitungszeit 2 Monate (8 Wochen), Start noch offen, daher in relativen Wochen ab Anmeldung.

Für die Bearbeitung stehen ab der Anmeldung acht Wochen zur Verfügung. Da Anhänger und Webanwendung weitgehend unabhängig voneinander entstehen, laufen beide Stränge teilweise parallel. Die Teile für den Prototyp werden bereits am Ende der zweiten Woche bestellt, damit die Lieferzeit für die Konzeption der Webanwendung genutzt werden kann. @tab:meilensteine zeigt die geplanten Meilensteine.

// tabularx{\textwidth}{@{}lXl@{}} with booktabs rules, as in the template
#figure(
  table(
    columns: (auto, 1fr, auto),
    stroke: none,
    align: left,
    table.hline(stroke: 0.08em),
    table.header([Meilenstein], [Ergebnis], [Zeitraum]),
    table.hline(stroke: 0.05em),
    [M1], [Anforderungskatalog für Anhänger und Webanwendung], [Woche 1],
    [M2], [Energiesystem ausgelegt, Konstruktion entworfen, Teile bestellt], [Woche 1–2],
    [M3], [Konzept der Webanwendung mit Use Cases, Rollen und Datenmodell], [Woche 2–3],
    [M4], [Webanwendung mit Standorten, Karte und Buchung umgesetzt], [Woche 3–5],
    [M5], [Prototyp aufgebaut und elektrisch in Betrieb genommen], [Woche 4–6],
    [M6], [Webanwendung bereitgestellt und getestet], [Woche 6],
    [M7], [Feldtest und Prüfung ausgewählter Normanforderungen durchgeführt], [Woche 6–7],
    [M8], [Ergebnisse ausgewertet, Dokumentation abgeschlossen], [Woche 7–8],
    table.hline(stroke: 0.08em),
  ),
  caption: [Meilensteinplanung],
) <tab:meilensteine>

Die schriftliche Dokumentation wird über den gesamten Zeitraum fortlaufend geführt und in den letzten beiden Wochen abgeschlossen. Ein Risiko für den Zeitplan sind die Lieferzeiten der Bauteile; verzögern sie sich, wird zunächst die Webanwendung vorgezogen. Fällt die Bearbeitungszeit in die Wintermonate, liefert das Solardach im Feldtest deutlich weniger Ertrag als im Sommer. In diesem Fall wird der Energiebedarf über einen Verkaufstag gemessen und die Deckung im Sommer anhand der Ertragsdaten rechnerisch nachgewiesen.
