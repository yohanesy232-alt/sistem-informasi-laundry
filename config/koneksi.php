<?php
define('DB_HOST','localhost'); define('DB_USER','root'); define('DB_PASS',''); define('DB_NAME','laundry_db');
$conn=mysqli_connect(DB_HOST,DB_USER,DB_PASS,DB_NAME);
if(!$conn){ error_log(mysqli_connect_error()); die('Koneksi database gagal. Periksa konfigurasi.'); }
mysqli_set_charset($conn,'utf8mb4');
