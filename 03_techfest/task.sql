USE techfest;

-- 1
SELECT m.nrp, m.nama_mahasiswa, p.nama_prodi, m.ipk
FROM mahasiswa m
    JOIN program_studi p ON m.id_prodi = p.id_prodi
WHERE
    p.nama_prodi = 'Teknik Informatika'
    AND m.ipk > 3.5
ORDER BY m.ipk DESC;

-- 2
SELECT
    id_kompetisi,
    nama_kompetisi,
    kuota_tim,
    tanggal_mulai
FROM kompetisi
WHERE
    kategori = 'Software'
    AND status_kompetisi = 'Dibuka'
ORDER BY tanggal_mulai ASC, nama_kompetisi ASC;

-- 3
SELECT t.nama_tim, k.nama_kompetisi, jp.waktu_presentasi, jp.lokasi
FROM
    jadwal_presentasi jp
    JOIN tim t ON jp.id_tim = t.id_tim
    JOIN kompetisi k ON t.id_kompetisi = k.id_kompetisi
WHERE
    jp.lokasi LIKE 'Auditorium%'
    AND jp.waktu_presentasi BETWEEN '2026-11-01 00:00:00' AND '2026-11-30 23:59:59'
ORDER BY jp.waktu_presentasi ASC;

-- 4
SELECT p.id_pendaftaran, t.nama_tim, k.nama_kompetisi, p.waktu_daftar
FROM
    pendaftaran p
    JOIN tim t ON p.id_tim = t.id_tim
    JOIN kompetisi k ON t.id_kompetisi = k.id_kompetisi
WHERE
    p.status_pendaftaran = 'Diterima'
    AND p.waktu_daftar BETWEEN '2026-11-01 00:00:00' AND '2026-11-07 23:59:59'
ORDER BY p.waktu_daftar ASC;

-- 5
SELECT k.nama_kompetisi, k.kuota_tim, COUNT(p.id_pendaftaran) AS jumlah_tim_diterima
FROM
    kompetisi k
    LEFT JOIN tim t ON k.id_kompetisi = t.id_kompetisi
    LEFT JOIN pendaftaran p ON t.id_tim = p.id_tim
    AND p.status_pendaftaran = 'Diterima'
GROUP BY
    k.id_kompetisi,
    k.nama_kompetisi,
    k.kuota_tim
ORDER BY jumlah_tim_diterima DESC, k.nama_kompetisi ASC;

-- 6
SELECT
    s.nama_sponsor,
    COUNT(DISTINCT pd.id_kompetisi) AS jumlah_kompetisi_didanai,
    SUM(pd.nominal) AS total_pendanaan
FROM sponsor s
    JOIN pendanaan pd ON s.id_sponsor = pd.id_sponsor
GROUP BY
    s.id_sponsor,
    s.nama_sponsor
HAVING
    SUM(pd.nominal) > 20000000
ORDER BY total_pendanaan DESC;

-- 7
SELECT m.nrp, m.nama_mahasiswa, p.nama_prodi, m.ipk
FROM mahasiswa m
    JOIN program_studi p ON m.id_prodi = p.id_prodi
WHERE
    m.ipk > (
        SELECT AVG(ipk)
        FROM mahasiswa
    )
ORDER BY m.ipk DESC, m.nama_mahasiswa ASC;

-- 8
SELECT t.nama_tim, k.nama_kompetisi, p.waktu_daftar
FROM
    pendaftaran p
    JOIN tim t ON p.id_tim = t.id_tim
    JOIN kompetisi k ON t.id_kompetisi = k.id_kompetisi
WHERE
    p.status_pendaftaran = 'Diterima'
    AND p.waktu_daftar < ALL (
        SELECT p2.waktu_daftar
        FROM
            pendaftaran p2
            JOIN tim t2 ON p2.id_tim = t2.id_tim
            JOIN kompetisi k2 ON t2.id_kompetisi = k2.id_kompetisi
        WHERE
            k2.kategori = 'Hardware'
    )
ORDER BY p.waktu_daftar ASC;

-- 9
SELECT m.nrp, m.nama_mahasiswa
FROM mahasiswa m
    JOIN program_studi ps ON m.id_prodi = ps.id_prodi
WHERE
    ps.nama_prodi = 'Teknik Informatika'
    AND m.nrp NOT IN(
        SELECT at.nrp
        FROM anggota_tim at
            JOIN pendaftaran p ON at.id_tim = p.id_tim
        WHERE
            p.status_pendaftaran = 'Diterima'
    )
ORDER BY m.nrp ASC;

-- 10
SELECT k.nama_kompetisi, k.kategori, SUM(pd.nominal) AS total_pendanaan
FROM kompetisi k
    JOIN pendanaan pd ON k.id_kompetisi = pd.id_kompetisi
WHERE
    k.id_kompetisi IN (
        SELECT t.id_kompetisi
        FROM tim t
            JOIN pendaftaran p ON t.id_tim = p.id_tim
        WHERE
            p.status_pendaftaran = 'Diterima'
        GROUP BY
            t.id_kompetisi
        HAVING
            COUNT(p.id_pendaftaran) >= 2
    )
GROUP BY
    k.id_kompetisi,
    k.nama_kompetisi,
    k.kategori
HAVING
    SUM(pd.nominal) > (
        SELECT AVG(nominal)
        FROM pendanaan
    )
ORDER BY total_pendanaan DESC;