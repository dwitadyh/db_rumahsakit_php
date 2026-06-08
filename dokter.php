<?php
// Menyertakan file koneksi database
require_once 'database.php';

// Class Dokter mewarisi (inheritance) semua properti dan method dari class Database
class Dokter extends Database {
    
    // Method untuk mengambil semua data dokter
    public function tampilkanSemua() {
        $sql = "SELECT * FROM dokter";
        // $this->conn berasal dari class Database yang diwariskan
        $result = $this->conn->query($sql);
        
        $data = [];
        if ($result->num_rows > 0) {
            while ($row = $result->fetch_assoc()) {
                $data[] = $row;
            }
        }
        return $data;
    }
}

// Membuat objek dari class Dokter
$dokterObj = new Dokter();
$data_dokter = $dokterObj->tampilkanSemua();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Data Dokter Rumah Sakit</title>
</head>
<body>

    <h2>Daftar Dokter Rumah Sakit</h2>

    <table border="1" cellpadding="10" cellspacing="0">
        <thead>
            <tr style="background-color: #f2f2f2;">
                <th>ID Dokter</th>
                <th>Nama Dokter</th>
                <th>Spesialisasi</th>
            </tr>
        </thead>
        <tbody>
            <?php if (!empty($data_dokter)): ?>
                <?php foreach ($data_dokter as $row): ?>
                    <tr>
                        <td><?= htmlspecialchars($row['id_dokter']); ?></td>
                        <td><?= htmlspecialchars($row['nama']); ?></td>
                        <td><?= htmlspecialchars($row['spesialisasi']); ?></td>
                    </tr>
                <?php endforeach; ?>
            <?php else: ?>
                <tr>
                    <td colspan="3" style="text-align: center;">Tidak ada data dokter.</td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>

</body>
</html>