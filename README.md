<div align="center">

<img src="icon-192.png" width="110" alt="LifeManager App-Icon">

# LifeManager

**Dein Leben. Alles an einem Ort.**

![Version](https://img.shields.io/badge/Version-0.5.3.1-5275B8?style=flat-square)
![PWA](https://img.shields.io/badge/PWA-installierbar-172C42?style=flat-square)
![Cloud](https://img.shields.io/badge/Cloud-Supabase-3ECF8E?style=flat-square)
![Status](https://img.shields.io/badge/Status-Testversion-orange?style=flat-square)

[**LifeManager öffnen →**](https://8k9fgd7kf7-art.github.io/lifemanager/)

</div>

---

## ✨ Eine App für deinen Alltag

LifeManager vereint Verträge, Produkte, Garantien und persönliche Aufgaben in einer installierbaren Progressive Web App für iPhone, iPad und PC.

| Modul | Geplanter Funktionsumfang |
| :--- | :--- |
| 💳 **Abos & Verträge** | Kosten, Abbuchungen, Kündigungsfristen und Vertragsunterlagen |
| 🛡️ **Produkte & Garantien** | Kaufbelege, Gewährleistung, Garantien und Wartungen |
| 📅 **Aufgaben & Erinnerungen** | Aufgabenlisten, Routinen, Wiederholungen und Kalender |

## ☁️ Cloud-Grundlage (0.2.0)

- Private Anmeldung mit E-Mail und Passwort, ohne öffentliche Registrierung
- Gespeicherte Anmeldung und Abmeldefunktion
- Cloud-Synchronisation von Designeinstellungen und Beispielaufgaben
- Lokale Speicherung und Offline-Nutzung nach Anmeldung
- Synchronisationsstatus und manuelle Synchronisation
- Auswahl bei Konflikten zwischen lokalen und Cloud-Daten
- Benutzerbezogene lokale Speicherung

> [!IMPORTANT]
> Diese Version ist eine Testversion. Produkte und Aufgaben sind weiterhin Beispieldaten. Vertrags-Synchronisation und Zugriffsrechte müssen praktisch getestet werden. Passwortwiederherstellung und Dokumentenupload folgen später. Einstellungen aus der lokalen Vorschauversion werden nicht übernommen.

## 💳 Neu in Version 0.3.1

- Verträge anlegen, bearbeiten, duplizieren, löschen und archivieren
- Status, Zahlungsintervalle, Vertragsdetails, Suche und Filter
- Eigene Vertragsdaten mit lokaler Speicherung und Cloud-Synchronisation
- Reguläre Fixkosten und eingetragene nächste Abbuchungen statt Beispieldaten

**Vor dem Update:** `contracts.sql` im SQL Editor des LifeManager-Projekts ausführen. Die Datei enthält keine geheimen Schlüssel. Danach App-Dateien veröffentlichen.

Noch offen: automatische Folgetermine, Statuswechsel, Rabatte, Preisverlauf, Dokumente, Erinnerungen und erweiterte Kategorien. Offline- und Konflikttests stehen aus.

## 🎨 Personalisierung

Hell- und Dunkelmodus, individuelle App-Farbe, Kartenform, persönliche Begrüßung und anpassbare Dashboard-Karten.

## 📲 Installation

**iPhone / iPad:** [LifeManager](https://8k9fgd7kf7-art.github.io/lifemanager/) in Safari öffnen → Teilen → Zum Home-Bildschirm → Hinzufügen.

**PC:** LifeManager im Browser öffnen. Bei unterstützten Browsern kann die PWA zusätzlich über das Browser-Menü installiert werden.

**Update:** Neue App-Dateien im bestehenden GitHub-Repository ersetzen und veröffentlichen. Die App-Adresse bleibt unverändert.

## 🔐 Datenschutz & Technik

| Komponente | Aufgabe |
| :--- | :--- |
| GitHub Pages | Hosting der PWA |
| Supabase Auth | Private Benutzeranmeldung |
| Supabase PostgreSQL | Synchronisation der Einstellungen |
| Local Storage | Lokale Einstellungen und Sitzung |
| Service Worker | Offline-App-Grundgerüst |
| Supabase Storage | Vorbereiteter privater Dokumentenspeicher |

Benutzerkonten werden manuell freigeschaltet. Serverseitige RLS-Regeln sollen den Zugriff auf eigene Daten beschränken. Keine privaten Dokumente oder geheimen Schlüssel im öffentlichen Repository ablegen.

## 🚀 Entwicklungsroadmap

| Version | Meilenstein | Status |
| :--- | :--- | :--- |
| 0.1.0 | Grundgerüst | ✅ iPhone-Test bestanden (22/22) |
| 0.2.0 | Cloud-Anbindung | ✅ 23 Tests bestanden, 7 offen |
| 0.3.0 | Vertragsverwaltung | 17/18 Tests bestanden |
| 0.3.1 | Kosten & Vertragskomfort | 33 gemeldet, 2 offen |
| 0.3.2 | Preisentwicklung, Kategorien & Vorlagen | Kurztest |
| 0.3.3 | Fristen | 5/5 bestanden |
| 0.3.4 | Dokumente | 5/5 bestanden |
| 0.3.5 | Vereinfachte Vertragsanlage | 2 bestanden, 1 Fehler, 2 offen |
| 0.3.6 | Dropdown-Fix | Testversion |
| **0.3.7** | **Automatische Dropdown-Bereinigung** | Testversion |
| 0.4.0 | Garantie- & Produktmanager | Geplant |
| 0.5.0 | Aufgaben & Erinnerungen | Geplant |
| 0.6.0 | Push-Benachrichtigungen | Geplant |
| 0.7.0 | Komfortfunktionen & Backups | Geplant |
| 0.9.0 | Gesamttest | Geplant |
| 1.0.0 | Erste vollständige Version | Geplant |

---

<div align="center">

**LifeManager · Ein persönliches App-Projekt**

Gemeinsam entwickelt mit ChatGPT.

</div>

## 💶 Neu in 0.3.1

- Datierter Preisverlauf inklusive zukünftiger Preise und Balkenvergleich.
- Zeitlich begrenzte Rabatte, feste Beträge oder Prozent.
- Eigener Kostenanteil, individuelle Intervalle und Kategorieübersicht.
- Einklappbare Vertragsmaske mit fester Aktionsleiste.
- Bestehende Vertragsdaten bleiben im bisherigen JSON-Feld; kein neues SQL nötig.

Kosten sind Hochrechnungen, keine Zahlungsbilanz. Die vorhandene SQL-Datei ist nur für Erstinstallationen der Vertragsverwaltung erforderlich.

## 🎨 Neu in 0.3.2

- Stufendiagramm mit aktuellem Grundpreis und optionalem Gültigkeitsdatum.
- Vertragsfarben, Symbole, Kategorien und Vorlagen ohne Anbieterlogos.
- Automatische HTTPS-Ergänzung.
- Kein neues SQL: Vertragsdaten und Einstellungen verwenden bestehende JSON-Felder.
- Unbekannte historische Gültigkeitsdaten werden nicht erfunden.

## Neu in 0.3.3

- Automatische Zahlungstermine, strukturierte Laufzeiten, Kündigungsfristen, Kalenderfilter und Listenansicht.
- Prognose für 3, 6 und 12 Monate ab heute, eigener Kostenanteil.
- Vertragsdetails und konfigurierbare interne Hinweise; keine Push-Nachrichten.
- Bestehende Freitexte bleiben erhalten. Keine SQL-Migration. Vertragsende bezeichnet den ersten Tag ohne Vertrag. Probezeit wird bis einschließlich Enddatum als kostenlos angenommen. Pausierte Verträge werden nicht prognostiziert.
- Fristen sind rechnerische Hinweise, keine rechtliche Prüfung.

## Dokumentenverwaltung (0.3.4)

Vor dem Update einmal `documents.sql` im Supabase SQL Editor ausführen. Der bestehende private Bucket `lifemanager-files` und seine Eigentümer-Policies bleiben bestehen. Dokumente über die Vertragsdetailansicht hochladen, ansehen, umbenennen, kategorisieren, herunterladen oder löschen. Originalname und Dateiinhalte bleiben unverändert. Maximal 20 MB pro Datei; PDF, JPEG, PNG, WebP, HEIC und HEIF. Vorschau abhängig vom Browser. Online-Verbindung erforderlich. Anhänge werden beim Archivieren oder Löschen eines Vertrags nicht automatisch entfernt. Kein CSV-/PDF-Export oder Kündigungsgenerator.

## 0.3.5 – Vereinfachte Vertragsanlage

Lernende Eingabefelder, automatische Preishistorie, zwei Statuswerte und Verlängerungsentscheidung 30 Tage vor Kündigungsfrist (oder Ende). Keine neue SQL-Migration. Bestehende Altangaben bleiben gespeichert; Kosten werden ohne Aufteilung berechnet. Vertragsende bleibt der erste Tag ohne Vertrag.

## 0.3.6 – Dropdown-Fix

Eigene Auswahllisten mit sichtbarem Pfeil für Kategorie, Zahlungsmethode und Bankkonto statt nativer datalist. Freitext und bestehende Vorschlagsquellen bleiben erhalten. Keine SQL-Migration.

## 0.3.7 – Automatische Dropdown-Bereinigung

Zahlungsmethoden und Bankkonten werden ausschließlich aus aktuell gespeicherten, nicht gelöschten Verträgen abgeleitet (einschließlich beendeter Verträge). Nicht mehr verwendete Werte verschwinden beim nächsten Öffnen der Eingabemaske. Identische, getrimmte Werte erscheinen nur einmal. Alte Vorschlagslisten werden nicht mehr gelesen oder erweitert; bestehende Daten bleiben erhalten. Kategorien einschließlich bewusst angelegter Kategorien bleiben unverändert. Keine SQL-Migration.

## 0.3.8 – Vertrags-Massenimport

Unter Abos → Importieren einen semikolongetrennten Text mit Kopfzeile einfügen. Vorschau bearbeiten, Einträge auswählen und importieren. Fehlende Preise und mögliche Duplikate werden standardmäßig abgewählt; beim Speichern erneut geprüft. Kategorien, Farben und Symbole sind Vorschläge. Lokale Sammelspeicherung mit bestehender Cloud-Synchronisation. Keine SQL-Änderung.


## Version 0.4.0 – Produktverwaltung

- Produktverwaltung mit Kaufdaten, Status, Suche, Filtern, Sortierung und lernenden Auswahlfeldern.
- Komprimierte Produktfotos im privaten Produktdatensatz; lokale Speicherung und Cloud-Synchronisation.
- Dokumente über den bestehenden privaten Speicher (online).
- Vor dem Update `products.sql` im Supabase SQL Editor ausführen.
- Garantiefristen und Wartung folgen in späteren Versionen.

## Version 0.4.0.1 – Bedienung & Design

- Dokumente direkt beim Anlegen und Bearbeiten von Produkten und Verträgen auswählen; Upload nach Speicherung, Wiederholung bei Fehlern.
- Einheitliche Dropdowns, Anlagenanzahl, abgegrenzte Dokumentenliste ohne Aktualisieren-Schaltfläche.
- Deutsches Kaufdatum und Zahlungsdatum in der Übersicht.
- products.sql enthält die fehlende Revisionsfunktion. Bei bereits erfolgreicher Einrichtung keine neue SQL-Abfrage nötig.
- Dokumente und Anlagenanzahl benötigen online Zugriff; Anzahl bleibt im laufenden App-Prozess zwischengespeichert. Ausstehende Uploads sind nicht dauerhaft offline gespeichert.

## Version 0.4.0.2 – Web-Push-Praxistest

Geräteregistrierung, Testversand sofort oder nach 2/10 Minuten, Versandprotokoll und Dokumententrennlinien. Einrichtung siehe PUSH-SETUP.md. Keine echten Erinnerungen aktiv.


## Version 0.4.1 – Garantie & Gewährleistung

- Änderbare, ungeprüfte 24-Monats-Vorgabe ab Kaufdatum, auch für vorhandene Produkte; ohne Kaufdatum kein berechneter Ablauf.
- Mehrere freiwillige Garantien mit Beginn, Dauer oder festem Ende, Garantiegeber, Bedingungen und Link.
- Restlaufzeit, farbige Statusanzeige, Fortschrittsbalken und Filter; keine Erinnerungen, Kalender- oder Dashboard-Einträge.
- Garantienachweise über vorhandene Produktdokumente (Kategorie Garantie), online. Garantiedaten werden im bestehenden Produkt-JSON synchronisiert und sind lokal verfügbar. Keine neue Tabelle.
- Push-Schalter mit lokalem und serverseitigem Registrierungsstatus; serverseitige Diagnose ohne Schlüssel oder Subscription-Daten.
- SQL-Rechte für service_role ergänzt; SQL-Dateien eindeutig dem [LifeManager-Projekt](https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr) zugeordnet.
- Bestehende Installation: App-Dateien aktualisieren, Edge Function lm-push erneut deployen. Keine neuen VAPID-Schlüssel, kein neuer Cron-Job, keine Datenmigration nötig.


## Version 0.4.2 – Einheitliche Farbauswahl

- Zentrale Farbauswahl mit 18 benannten Standardfarben und visueller eigener Farbwahl.
- Persönliche Palette mit Anlegen, Bearbeiten und Löschen; vorhandene Zuweisungen bleiben unverändert.
- Übernahme vorhandener Farben aus Einstellungen, Verträgen, Kategorien, Vorlagen und Produkten.
- Einheitliche Auswahl auch in der Vertragsimport-Vorschau; Vorlagen übernehmen die Farbe des Quellvertrags.
- Lokale Speicherung und bestehende Einstellungssynchronisierung; keine SQL- oder Edge-Function-Änderung.
- Automatische Statusfarben bleiben unverändert.


## Version 0.5.0 – Aufgabenmanager

- Aufgaben und Listen mit Farben, Symbolen, Prioritäten, Start- und Fälligkeitsdatum, Uhrzeit und Checklisten.
- Suche, Filter, Sortierung, Erledigen und Wiederöffnen, lokale Speicherung und Cloud-Synchronisierung.
- Beispielaufgaben durch echte Aufgaben ersetzt; bestehende Vertrags- und Produktdaten unverändert.
- Vor dem Update `tasks.sql` im LifeManager-Projekt `pskikgwlcmvhadfpnebr` ausführen. Keine Änderungen an Push oder Cron erforderlich.
- Wiederholungen, Push-Erinnerungen, Dokumente und Kalenderintegration folgen in späteren Versionen.


## Version 0.5.1 – Wiederkehrende Aufgaben und Routinen

- Feste und erledigungsbasierte Wiederholungen, Tage, Wochen, Monate, relative Monatstermine und Jahre.
- Einzeltermin verschieben, überspringen, Serie pausieren und bearbeiten.
- Erledigungsverlauf und Rücksetzen der Checkliste beim nächsten Termin.
- Verpasste feste Termine werden bis zum nächsten zukünftigen Termin zusammengefasst.
- Speicherung in vorhandenen Aufgaben-Datensätzen; keine neue SQL-Migration.
- Push-Erinnerungen folgen in 0.5.2.


## Version 0.5.1.1 – Erledigungsverlauf und Bedienung

- Erledigte Routinen in der Ansicht Erledigt; letzter Durchgang rückgängig machbar.
- Neue Durchgänge speichern den vorherigen Termin und Checklistenstatus. Alte Einträge nutzen vorhandene Verlaufsdaten; frühere Uhrzeit kann fehlen.
- Dynamische Wiederholungsbeschreibung und kontextabhängige Felder.
- Keine SQL-Migration.


## 0.5.2 – Erinnerungen & Kalender

- Aufgabenbezogene Push-Erinnerungen und Schlummern, Kalender mit festen Folgeterminen, korrigierte Trennlinien.
- Installation: `reminders.sql` ausschließlich im LifeManager-Projekt ausführen, `lm-push` neu deployen, GitHub-Dateien aktualisieren. Bestehende Secrets und Cron behalten.
- Zeitzone Europe/Berlin, ohne Uhrzeit 09:00. Push nur für synchronisierte aktuelle Durchgänge; fünf Minuten Nachholfenster, kein automatischer erneuter Versand nach Fehler. Keine Garantie-Erinnerungen.


## 0.5.2.1 – Bedienung & Design

- Gemeinsames Design für native aufklappbare Bereiche mit Akzent, Symbol und Pfeil.
- Integrierte Aufgaben-Checklisten mit Fortschritt und erhaltenem Aufklappzustand.
- Fälligkeit separat verschieben und nächsten geplanten Erinnerungszeitpunkt anzeigen.
- Keine SQL- oder Edge-Function-Änderungen.


## 0.5.2.2 – Optimierung & Aufräumen

- Kategorien ohne fest eingeblendete Standardwerte; Löschschutz für verwendete Kategorien und Sammellöschung.
- Vertragsvorlagen entfernt, bestehende Verträge unverändert.
- Erweiterte Suche für Produkte und Aufgaben mit Filteranzeige und Reset.
- Push-Test an ausgewähltes registriertes Gerät unabhängig vom lokalen Push-Empfang.
- Gemeinsame Abstände (4/8/12/16/24 px).
- Installation: GitHub-Dateien aktualisieren und im LifeManager-Projekt die Edge Function `lm-push` aus `supabase/functions/lm-push/index.ts` erneut deployen. Keine neue SQL-Migration, keine neuen Secrets.

## 0.5.2.3 – Fehlerkorrekturen

- Dashboard mit bündigen Kartenachsen, dynamischen Höhen und 16 px Abstand; Demnächst neben Heute und Kalender.
- Push-Geräteabfrage und Fehleranzeige getrennt vom lokalen Empfang; leere Rahmen ausgeblendet.
- Edge Function beantwortet CORS vor Datenbankinitialisierung; Gateway-Konfiguration dokumentiert. Bestehende Registrierungen und Aufgabenversand bleiben erhalten.
- Deployment: siehe PUSH-SETUP.md. Keine neue SQL-Migration.


## 0.5.2.4 – Fensterkomfort & Symbolbibliothek

- Gemeinsame Symbolbibliothek und visuelle Auswahl; alte Vertragssymbole werden moderner dargestellt, gespeicherte Werte bleiben erhalten.
- Zentrale Dialoggestaltung mit Schließen, Außenklick, Escape, Änderungsabfrage und fixierten Aktionsbereichen.
- Programmeigene Bestätigungen, Hinweise und Eingabeabfragen verwenden eigene Dialoge; Importerfolg als Kurzmeldung.
- Integrierte Filter bei Produkten und Aufgaben.
- Keine SQL- oder Edge-Function-Änderungen.

## 0.5.3 – Aufgabenkomfort & Verknüpfungen

- Tagesfortschritt, Aufgabenimport mit Vorschau, Verknüpfungen, Erinnerungsanzeige und mobiles Layout.
- Versandprotokoll zeigt Testversand und erfasste Aufgabenversuche; keine Empfangsbestätigung.
- Vor Nutzung des Protokolls `push-log-053.sql` im LifeManager-Projekt ausführen. Edge Function unverändert.
- Import: Name;Liste;Fälligkeit;Uhrzeit;Wiederholung;Priorität;Beschreibung;Checkliste (|);Erinnerungen (Minuten mit |).


## 0.5.3.1 – Bedienkomfort & Vereinfachung

- Vertragszeilen vollständig anklickbar; Preise und Dokumentenzähler mit reservierten Achsen.
- Produktfotos und individuelle Gestaltung ausgeblendet; bestehende Werte bleiben gespeichert. Produktkategorien zentral über Kategorien gestalten; neue Kategorien zunächst neutral.
- Aufgaben und Routinen übernehmen die Gestaltung ihrer Liste, auch beim Import.
- Kaufbeleg und Rechnung werden gemeinsam angezeigt; alte Dokumentmetadaten bleiben bis zur Bearbeitung erhalten. Neue Kategorie Bedienungsanleitung.
- Keine SQL- oder Edge-Function-Änderung. Offline-Cache aktualisiert.
