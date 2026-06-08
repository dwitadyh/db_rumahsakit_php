<?php
// Menyertakan file koneksi database sebelumnya
require_once 'database.php';

// Class Pasien mewarisi (inheritance) semua properti dan method dari class Database
class Pasien extends Database {
    
    // Method untuk mengambil semua data pasien
    public function tampilkanSemua() {
        $sql = "SELECT * FROM pasien";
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

// Membuat objek dari class Pasien
$pasienObj = new Pasien();
$data_pasien = $pasienObj->tampilkanSemua();
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <title>Data Pasien Rumah Sakit</title>
</head>
<body>

    <h2>Daftar Pasien Rumah Sakit</h2>

    <table border="1" cellpadding="10" cellspacing="0">
        <thead>
            <tr style="background-color: #f2f2f2;">
                <th>No. RM</th>
                <th>Nama</th>
                <th>Alamat</th>
                <th>No. HP</th>
                <th>Jenis Kelamin</th>
                <th>Jenis Layanan</th>
                <th>Tanggal Lahir</th>
            </tr>
        </thead>
        <tbody>
            <?php if (!empty($data_pasien)): ?>
                <?php foreach ($data_pasien as $row): ?>
                    <tr>
                        <td><?= htmlspecialchars($row['no_rm']); ?></td>
                        <td><?= htmlspecialchars($row['nama']); ?></td>
                        <td><?= htmlspecialchars($row['alamat']); ?></td>
                        <td><?= htmlspecialchars($row['no_hp']); ?></td>
                        <td><?= $row['jenis_kelamin'] == 'L' ? 'Laki-laki' : 'Perempuan'; ?></td>
                        <td><?= htmlspecialchars($row['jenis_layanan']); ?></td>
                        <td><?= htmlspecialchars($row['tgl_lahir']); ?></td>
                    </tr>
                <?php endforeach; ?>
            <?php else: ?>
                <tr>
                    <td colspan="7" style="text-align: center;">Tidak ada data pasien.</td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>

</body>
</html>