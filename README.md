# Einkaufsliste

Persönliche Einkaufslisten-App für den Wocheneinkauf beim Edeka. Läuft im Handy-Browser, lässt sich auf den Startbildschirm legen und funktioniert auch offline im Laden.

## Funktionen

- **Check:** Vor dem Einkauf die wichtigen Dinge (★) durchgehen: „Brauchen wir“ oder „Haben wir“.
- **Artikel:** Unsere typischen Sachen, nach Abteilung sortiert. Antippen setzt sie auf die Liste. Neue Artikel anlegen, bearbeiten, als wichtig markieren.
- **Rezepte:** Lieblingsrezepte auswählen, Portionen anpassen, Zutaten mit einem Tipp auf die Liste setzen. Gleiche Zutaten werden zusammengerechnet.
- **Liste:** Nach Edeka-Abteilungen sortiert, zum Abhaken, mit Schnell-Eingabe („2 Pck Butter“), Kopieren und Teilen per WhatsApp.

## Technik

- Eine einzige `index.html` (HTML, CSS, JavaScript), keine Abhängigkeiten
- Daten im `localStorage` des Browsers (pro Gerät)
- `sw.js` + `manifest.webmanifest`: installierbar als App, offline nutzbar

## Veröffentlichen mit GitHub Pages

Repository → Settings → Pages → Source: „Deploy from a branch“, Branch `main`, Ordner `/ (root)`.
Danach ist die App unter `https://<benutzer>.github.io/einkaufsliste/` erreichbar.
Auf dem Handy öffnen → Teilen/Menü → „Zum Startbildschirm hinzufügen“.

## Ideen für später

- Abteilungen in der Reihenfolge des eigenen Edeka-Markts sortieren
- Gemeinsame Liste für beide Handys (Sync)
- Rezept-Import per Link oder Foto
