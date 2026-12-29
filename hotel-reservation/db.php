<?php
// Hatalar ziyaretçiye gösterilmez
ini_set('display_errors', 0);
error_reporting(E_ALL);
mysqli_report(MYSQLI_REPORT_OFF);

// Veritabanı bilgileri ayar.php dosyasında durur (GitHub'a yüklenmez).
// Örnek için: ayar.ornek.php
if (!file_exists(__DIR__ . '/ayar.php')) {
    die("ayar.php dosyası bulunamadı.");
}
require __DIR__ . '/ayar.php';

$conn = mysqli_connect($host, $user, $password, $database);

if (!$conn) {
    die("Veritabanına bağlanılamadı. Lütfen ayar.php dosyasındaki bilgileri kontrol edin.");
}

mysqli_set_charset($conn, 'utf8mb4');

// login.php gibi sayfalar kendi $password değişkenini kullanır
unset($host, $user, $password, $database);
