# Push-Einrichtung

**Nur LifeManager:** https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr – niemals im Spardosen-Projekt ausführen.

Bei bereits funktionierendem Push: keine Schlüssel neu erzeugen, Cron nicht erneut anlegen. Für 0.4.1 nur die Edge Function mit dem aktualisierten index.ts erneut deployen. JWT-Gateway-Prüfung bleibt aus; eigene Authentifizierung bleibt aktiv. Die bereits erteilten service_role-Rechte bleiben bestehen.
1. push.sql im SQL Editor ausführen.
2. VAPID-Schlüssel lokal erzeugen: `npx web-push generate-vapid-keys --json`. Zusätzlich einen zufälligen Cron-Schlüssel erzeugen (z.B. `openssl rand -hex 32`). Niemals private Schlüssel in GitHub ablegen.
3. In Edge Functions Secrets VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY, VAPID_SUBJECT (mailto: eigene E-Mail), LM_CRON_SECRET hinterlegen.
4. Edge Function lm-push aus supabase/functions/lm-push/index.ts deployen. Gateway JWT-Prüfung deaktivieren (CLI: `supabase functions deploy lm-push --no-verify-jwt`); die Funktion prüft Benutzer-JWTs selbst über Auth und Cron separat per Geheimnis.
5. Cron und pg_net aktivieren. In Vault den Cron-Schlüssel als lm_cron_secret speichern. SQL aus cron.sql ausführen.
6. App aktualisieren und auf dem iPhone vom Home-Bildschirm starten. Einstellungen → Pushbenachrichtigungen → Aktivieren.
Versandstatus ist keine Empfangsbestätigung. Bei Logout wird das lokale Gerät deaktiviert; bei fehlender Verbindung kann Logout mit aktiver Subscription blockiert werden. Tests sind auf 20 pro Stunde begrenzt (nicht atomar). Bei einem abgebrochenen Worker kann ein Auftrag im Status sending bleiben; keine automatische Wiederholung. Keine echten Erinnerungen.


### Update 0.5.2
Im LifeManager-Projekt `pskikgwlcmvhadfpnebr` zuerst `reminders.sql` ausführen, anschließend `supabase/functions/lm-push/index.ts` neu deployen. Bestehende Secrets, JWT-Einstellung und Cron unverändert lassen.

### Update 0.5.2.3 – bestehendes LifeManager-Projekt
1. Edge Function lm-push im Projekt pskikgwlcmvhadfpnebr mit index.ts aus diesem Paket erneut deployen.
2. In den Function-Einstellungen Verify JWT / Verify JWT with legacy secret deaktivieren und speichern. Die Funktion prüft weiterhin Benutzer-JWTs und Cron-Secret selbst. CLI alternativ: supabase functions deploy lm-push --project-ref pskikgwlcmvhadfpnebr --no-verify-jwt.
3. GitHub-Dateien aktualisieren, App neu öffnen. Keine Registrierung löschen, keine Secrets ändern, kein neues SQL oder Cron nötig.
4. Falls Geräteabfrage weiter scheitert: Browser-Netzwerkansicht für OPTIONS und POST an lm-push sowie Supabase Invocations/Logs prüfen. OPTIONS erwartet HTTP 200, POST list HTTP 200 mit Gerätearray. Keine Authorization-Header oder Secrets teilen.
