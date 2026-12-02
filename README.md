# Einkaufsliste

Persönliche Einkaufslisten-App für den Wocheneinkauf beim Edeka. Läuft im Handy-Browser, lässt sich auf den Startbildschirm legen und funktioniert auch offline im Laden.

## Funktionen

- **Check:** Vor dem Einkauf die wichtigen Dinge (★) durchgehen: „Brauchen wir“ oder „Haben wir“.
- **Artikel:** Unsere typischen Sachen, nach Abteilung sortiert. Antippen setzt sie auf die Liste. Neue Artikel anlegen, bearbeiten, als wichtig markieren.
- **Rezepte:** Lieblingsrezepte auswählen, Portionen anpassen, Zutaten mit einem Tipp auf die Liste setzen. Gleiche Zutaten werden zusammengerechnet.
- **Liste:** Nach Edeka-Abteilungen sortiert, zum Abhaken, mit Schnell-Eingabe („2 Pck Butter“), Kopieren und Teilen per WhatsApp.

## Gemeinsame Liste (Supabase)

- Anmeldung mit E-Mail + Passwort (Bestätigungs-Mail beim Registrieren)
- Alle Artikel, Rezepte, die Liste und der Check werden über Supabase abgeglichen (Tabelle `docs`), alle 5 Sekunden und bei jeder Änderung
- Zugriff nur für freigeschaltete E-Mail-Adressen (Tabelle `members`, Row Level Security) – Einrichtung: `supabase/setup.sql`
- Eine weitere Person freischalten: im Supabase SQL Editor `insert into public.members (email) values ('name@beispiel.de');`

## Technik

- Eine einzige `index.html` (HTML, CSS, JavaScript), keine Abhängigkeiten
- Daten im `localStorage` des Browsers, mit Supabase abgeglichen, wenn angemeldet
- `sw.js` + `manifest.webmanifest`: installierbar als App, offline nutzbar

## Veröffentlichen mit GitHub Pages

Repository → Settings → Pages → Source: „Deploy from a branch“, Branch `main`, Ordner `/ (root)`.
Danach ist die App unter `https://<benutzer>.github.io/einkaufsliste/` erreichbar.
Auf dem Handy öffnen → Teilen/Menü → „Zum Startbildschirm hinzufügen“.

## Ideen für später

- Abteilungen in der Reihenfolge des eigenen Edeka-Markts sortieren
- Rezept-Import per Link oder Foto
