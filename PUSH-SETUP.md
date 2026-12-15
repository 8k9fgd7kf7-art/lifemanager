# Push-Einrichtung
1. push.sql im SQL Editor ausführen.
2. VAPID-Schlüssel lokal erzeugen: `npx web-push generate-vapid-keys --json`. Zusätzlich einen zufälligen Cron-Schlüssel erzeugen (z.B. `openssl rand -hex 32`). Niemals private Schlüssel in GitHub ablegen.
3. In Edge Functions Secrets VAPID_PUBLIC_KEY, VAPID_PRIVATE_KEY, VAPID_SUBJECT (mailto: eigene E-Mail), LM_CRON_SECRET hinterlegen.
4. Edge Function lm-push aus supabase/functions/lm-push/index.ts deployen. Gateway JWT-Prüfung deaktivieren (CLI: `supabase functions deploy lm-push --no-verify-jwt`); die Funktion prüft Benutzer-JWTs selbst über Auth und Cron separat per Geheimnis.
5. Cron und pg_net aktivieren. In Vault den Cron-Schlüssel als lm_cron_secret speichern. SQL aus cron.sql ausführen.
6. App aktualisieren und auf dem iPhone vom Home-Bildschirm starten. Einstellungen → Pushbenachrichtigungen → Aktivieren.
Versandstatus ist keine Empfangsbestätigung. Bei Logout wird das lokale Gerät deaktiviert; bei fehlender Verbindung kann Logout mit aktiver Subscription blockiert werden. Tests sind auf 20 pro Stunde begrenzt (nicht atomar). Bei einem abgebrochenen Worker kann ein Auftrag im Status sending bleiben; keine automatische Wiederholung. Keine echten Erinnerungen.
