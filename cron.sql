-- NUR LifeManager: https://supabase.com/dashboard/project/pskikgwlcmvhadfpnebr
-- Erst pg_cron und pg_net aktivieren und Vault-Geheimnis lm_cron_secret anlegen.
select cron.schedule('lm-push-minute','* * * * *', $job$
 select net.http_post(
 url := 'https://pskikgwlcmvhadfpnebr.supabase.co/functions/v1/lm-push',
 headers := jsonb_build_object('Content-Type','application/json','Authorization','Bearer '||(select decrypted_secret from vault.decrypted_secrets where name='lm_cron_secret' limit 1)),
 body := '{"action":"cron"}'::jsonb,
 timeout_milliseconds := 55000
 );
$job$);
-- Abschalten: select cron.unschedule('lm-push-minute');
