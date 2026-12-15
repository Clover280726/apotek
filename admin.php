<?php
$koneksi = new mysqli("localhost", "root", "", "db_apotek");

if ($koneksi->connect_error) {
    die("Koneksi database gagal: " . $koneksi->connect_error);
}

$nama = "Administrator";
$username = "admin";
$password = "Admin123!";
$role = "admin";
$status = "aktif";

$cek = $koneksi->prepare("SELECT id_user FROM users WHERE username = ?");
$cek->bind_param("s", $username);
$cek->execute();
$hasil = $cek->get_result();

if ($hasil->num_rows > 0) {
    die("Username admin sudah tersedia.");
}

$password_hash = password_hash($password, PASSWORD_DEFAULT);

$stmt = $koneksi->prepare(
    "INSERT INTO users (nama, username, password, role, status)
     VALUES (?, ?, ?, ?, ?)"
);

$stmt->bind_param(
    "sssss",
    $nama,
    $username,
    $password_hash,
    $role,
    $status
);

if ($stmt->execute()) {
    echo "Akun Admin berhasil dibuat.";
} else {
    echo "Gagal membuat akun Admin.";
}

$stmt->close();
$cek->close();
$koneksi->close();
?>