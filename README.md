# Lernportal – Anleitung

Das Lernportal ist eine kostenlose Webseite mit interaktiven Lernspielen.
Die Seite liegt bei **GitHub Pages**. Den Spielstand speichert **Supabase**.
Schüler:innen brauchen **kein Konto**. Sie öffnen nur den Link.

Dauer der Einrichtung: etwa 20–30 Minuten, nur einmal.

## Inhalt des Pakets

| Datei | Wofür |
|---|---|
| `index.html` | Startseite des Portals mit allen Spielen |
| `kreistresor/index.html` | Das Spiel „Der Kreistresor“ (Team- und Tafelansicht) |
| `config.js` | Adresse und Schlüssel deiner Datenbank (musst du ausfüllen) |
| `setup.sql` | Richtet die Datenbank ein (einmal in Supabase ausführen) |

---

## Schritt 1 · Supabase-Projekt anlegen

1. Gehe auf **supabase.com** und registriere dich (kostenloser Plan reicht).
2. Klicke auf **New project**.
3. Name: z. B. `lernportal`.
4. Datenbank-Passwort: ein sicheres Passwort wählen und gut aufbewahren.
5. Region: **Central EU (Frankfurt)** wählen. Dann bleiben die Daten in der EU.
6. **Create new project**. Warte 1–2 Minuten.

## Schritt 2 · Datenbank einrichten

1. Links im Menü: **SQL Editor** → **New query**.
2. Öffne die Datei `setup.sql`, kopiere den **ganzen** Text und füge ihn ein.
3. Klicke auf **Run**. Es sollte „Success“ erscheinen.

## Schritt 3 · Adresse und Schlüssel kopieren

1. Links unten: **Project Settings** (Zahnrad) → **API Keys** bzw. **Data API**.
2. Kopiere die **Project URL** (z. B. `https://abcdefgh.supabase.co`).
3. Kopiere den **Publishable key** (beginnt mit `sb_publishable_`).
   Falls nur alte Schlüssel angezeigt werden: den Schlüssel **anon public**.
4. **Niemals** den „secret“- oder „service_role“-Schlüssel verwenden!

## Schritt 4 · GitHub-Repository anlegen und Dateien hochladen

1. Registriere dich auf **github.com** (kostenlos).
2. Oben rechts **+** → **New repository**.
3. Name: `lernportal`. Sichtbarkeit: **Public**. → **Create repository**.
4. Klicke auf **uploading an existing file**.
5. Ziehe den **Inhalt** des entpackten Ordners hinein: `index.html`, `config.js`, `setup.sql`, `README.md` und den Ordner `kreistresor`.
6. Unten **Commit changes**.

## Schritt 5 · config.js ausfüllen

1. Im Repository auf `config.js` klicken → Stift-Symbol (**Edit**).
2. Ersetze `HIER_PROJECT_URL_EINTRAGEN` durch deine Project URL.
3. Ersetze `HIER_PUBLISHABLE_KEY_EINTRAGEN` durch deinen Publishable key.
4. Die Anführungszeichen bleiben stehen.
5. **Commit changes**.

## Schritt 6 · Webseite einschalten (GitHub Pages)

1. Im Repository: **Settings** → links **Pages**.
2. Source: **Deploy from a branch**. Branch: **main**, Ordner **/ (root)** → **Save**.
3. Nach 1–2 Minuten erscheint oben dein Link:
   `https://DEIN-BENUTZERNAME.github.io/lernportal/`

## Schritt 7 · Testen

1. Öffne den Link → **Der Kreistresor** → **Lehrkraft / Tafel**.
2. Ein **grüner** Kasten „Synchronisierung aktiv“ heißt: alles passt.
   Ein **roter** Kasten zeigt die Fehlermeldung. Meist ist `config.js` falsch ausgefüllt
   oder `setup.sql` wurde nicht ausgeführt.
3. Eröffne eine Runde. Tritt mit dem Handy als Team bei.
   Dein Teamname sollte nach wenigen Sekunden auf der Tafel erscheinen.

---

## Gut zu wissen

- **Pausieren:** Kostenlose Supabase-Projekte werden nach längerer Nichtnutzung pausiert
  (derzeit nach etwa einer Woche). Vor der Stunde im Supabase-Dashboard prüfen und
  bei Bedarf auf **Restore** klicken. Die Daten bleiben erhalten.
- **Datenschutz:** Gespeichert werden nur Spielcode, Teamname und Spielstand.
  Bitte nur Fantasienamen verwenden lassen. Kläre vor dem ersten Einsatz kurz mit
  der Schulleitung bzw. der Datenschutz-Ansprechperson, ob externe Dienste erlaubt sind.
- **Sicherheit:** Der Publishable key darf öffentlich sein. Die Regeln in `setup.sql`
  erlauben nur Lesen, Anlegen und Ändern von Spielständen. Löschen ist gesperrt.
  Wer den Link kennt, kann theoretisch Spielstände verändern. Deshalb keine
  persönlichen Daten eingeben.
- **Lehrkraft-Ansicht:** Sie ist nicht passwortgeschützt. Wer `#lehrkraft` kennt,
  kann die Tafel öffnen. Für Spielstände ohne persönliche Daten ist das unkritisch.
- **Aufräumen:** Alte Runden kannst du im SQL Editor löschen:
  `delete from public.runden where created_at < now() - interval '60 days';`
  Die Teams dieser Runden werden automatisch mitgelöscht.
- **Neue Spiele:** Jedes Spiel bekommt einen eigenen Ordner und nutzt dieselben
  Tabellen (`runden`, `teams`). Die Spalte `spiel` hält die Spiele auseinander.
  Auf der Startseite `index.html` kommt dann eine neue Karte dazu.

## Wenn etwas nicht klappt

| Problem | Lösung |
|---|---|
| Roter Kasten „Nur dieses Gerät“ | `config.js` noch nicht ausgefüllt oder Internet blockiert das Laden der Supabase-Bibliothek (cdn.jsdelivr.net). |
| Roter Kasten „Datenbank antwortet nicht“ | URL oder Schlüssel falsch, `setup.sql` nicht ausgeführt oder Projekt pausiert. |
| Team erscheint verspätet auf der Tafel | Die Tafel prüft zusätzlich alle 15 Sekunden. Manche Schulnetze bremsen Live-Verbindungen. |
| Seite zeigt nach Änderung noch alte Version | 1–2 Minuten warten und neu laden. |
