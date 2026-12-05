<?php
// AccessKit probe: carica WP via CLI, imposta endpoint+chiave nel DB, invia un heartbeat.
$wpload = getcwd() . '/../core/wp-load.php';
if (!is_readable($wpload)) { fwrite(STDERR, "ERRORE: wp-load non trovato in $wpload (lancia da 'contents')\n"); exit(1); }
require $wpload;
if (!class_exists('AccessKit_Settings') || !class_exists('AccessKit_Heartbeat')) {
    echo "RISULTATO: plugin NON caricato (classi assenti) -> mu-plugin non attivo\n";
    exit(1);
}
AccessKit_Settings::update(array(
    'api_endpoint' => 'https://oktiechvdqymbnvkrbry.supabase.co/functions/v1',
    'license_key'  => 'AK-D0B9EECDD08E86E3216E93B5',
));
echo "plugin caricato OK\n";
echo "endpoint = " . AccessKit_Settings::get('api_endpoint') . "\n";
echo "license  = " . substr((string) AccessKit_Settings::get('license_key'), 0, 6) . "...\n";
$r = AccessKit_Heartbeat::send();
echo "send = " . json_encode($r) . "\n";
