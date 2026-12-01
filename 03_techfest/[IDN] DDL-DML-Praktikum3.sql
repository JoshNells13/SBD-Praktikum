-- Active: 1796019541772@@127.0.0.1@3306@elora

CREATE DATABASE techfest;

USE techfest;

DROP TABLE IF EXISTS jadwal_presentasi;

DROP TABLE IF EXISTS pendanaan;

DROP TABLE IF EXISTS sponsor;

DROP TABLE IF EXISTS pendaftaran;

DROP TABLE IF EXISTS anggota_tim;

DROP TABLE IF EXISTS tim;

DROP TABLE IF EXISTS kompetisi;

DROP TABLE IF EXISTS mahasiswa;

DROP TABLE IF EXISTS program_studi;

CREATE TABLE program_studi (
    id_prodi INT PRIMARY KEY,
    nama_prodi VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE mahasiswa (
    nrp VARCHAR(14) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100) NOT NULL,
    ipk DECIMAL(3, 2) NOT NULL,
    id_prodi INT NOT NULL,
    FOREIGN KEY (id_prodi) REFERENCES program_studi (id_prodi)
);

CREATE TABLE kompetisi (
    id_kompetisi INT PRIMARY KEY,
    nama_kompetisi VARCHAR(100) NOT NULL,
    kategori VARCHAR(30) NOT NULL,
    kuota_tim INT NOT NULL,
    tanggal_mulai DATE NOT NULL,
    status_kompetisi VARCHAR(20) NOT NULL
);

CREATE TABLE tim (
    id_tim INT PRIMARY KEY,
    nama_tim VARCHAR(100) NOT NULL,
    id_kompetisi INT NOT NULL,
    FOREIGN KEY (id_kompetisi) REFERENCES kompetisi (id_kompetisi)
);

CREATE TABLE anggota_tim (
    id_tim INT NOT NULL,
    nrp VARCHAR(14) NOT NULL,
    PRIMARY KEY (id_tim, nrp),
    FOREIGN KEY (id_tim) REFERENCES tim (id_tim),
    FOREIGN KEY (nrp) REFERENCES mahasiswa (nrp)
);

CREATE TABLE pendaftaran (
    id_pendaftaran INT PRIMARY KEY,
    id_tim INT NOT NULL UNIQUE,
    waktu_daftar DATETIME NOT NULL,
    status_pendaftaran VARCHAR(20) NOT NULL,
    FOREIGN KEY (id_tim) REFERENCES tim (id_tim)
);

CREATE TABLE sponsor (
    id_sponsor INT PRIMARY KEY,
    nama_sponsor VARCHAR(100) NOT NULL
);

CREATE TABLE pendanaan (
    id_pendanaan INT PRIMARY KEY,
    id_sponsor INT NOT NULL,
    id_kompetisi INT NOT NULL,
    nominal DECIMAL(14, 2) NOT NULL,
    FOREIGN KEY (id_sponsor) REFERENCES sponsor (id_sponsor),
    FOREIGN KEY (id_kompetisi) REFERENCES kompetisi (id_kompetisi)
);

CREATE TABLE jadwal_presentasi (
    id_jadwal INT PRIMARY KEY,
    id_tim INT NOT NULL,
    waktu_presentasi DATETIME NOT NULL,
    lokasi VARCHAR(100) NOT NULL,
    FOREIGN KEY (id_tim) REFERENCES tim (id_tim)
);

INSERT INTO
    program_studi
VALUES (1, 'Teknik Informatika'),
    (2, 'Sistem Informasi'),
    (3, 'Teknik Elektro'),
    (4, 'Desain Produk');

INSERT INTO
    mahasiswa
VALUES (
        '5026201001',
        'Alya Putri',
        3.9,
        1
    ),
    (
        '5026201002',
        'Bima Prasetyo',
        3.76,
        1
    ),
    (
        '5026201003',
        'Citra Rahma',
        3.45,
        1
    ),
    (
        '5026201004',
        'Damar Saputra',
        3.62,
        1
    ),
    (
        '5026201005',
        'Eka Wulandari',
        3.88,
        1
    ),
    (
        '5026201006',
        'Fajar Nugraha',
        3.21,
        1
    ),
    (
        '5026201007',
        'Gita Mahesa',
        3.58,
        1
    ),
    (
        '5026201008',
        'Hadi Satria',
        3.1,
        1
    ),
    (
        '5036201001',
        'Intan Maharani',
        3.82,
        2
    ),
    (
        '5036201002',
        'Joko Ananda',
        3.33,
        2
    ),
    (
        '5036201003',
        'Karin Lestari',
        3.71,
        2
    ),
    (
        '5036201004',
        'Lukman Hakim',
        3.52,
        2
    ),
    (
        '2046201001',
        'Maya Oktavia',
        3.75,
        3
    ),
    (
        '2046201002',
        'Nanda Arya',
        3.49,
        3
    ),
    (
        '2046201003',
        'Oki Firmansyah',
        3.17,
        3
    ),
    (
        '2046201004',
        'Putri Amelia',
        3.69,
        3
    ),
    (
        '5016201001',
        'Qori Anggraini',
        3.74,
        4
    ),
    (
        '5016201002',
        'Raka Wibowo',
        3.4,
        4
    ),
    (
        '5026201009',
        'Indra Kusuma',
        3.3,
        1
    );

INSERT INTO
    kompetisi
VALUES (
        1,
        'AI Prototype',
        'Software',
        8,
        '2026-11-20',
        'Dibuka'
    ),
    (
        2,
        'Web Innovators',
        'Software',
        12,
        '2026-11-22',
        'Dibuka'
    ),
    (
        3,
        'Smart IoT',
        'Hardware',
        6,
        '2026-11-24',
        'Dibuka'
    ),
    (
        4,
        'Robot Line',
        'Hardware',
        5,
        '2026-11-25',
        'Ditutup'
    ),
    (
        5,
        'Data Challenge',
        'Data',
        10,
        '2026-11-26',
        'Dibuka'
    ),
    (
        6,
        'UX Sprint',
        'Software',
        15,
        '2026-11-28',
        'Dibuka'
    ),
    (
        7,
        'Cloud Security',
        'Security',
        7,
        '2026-11-29',
        'Dibuka'
    );

INSERT INTO
    tim
VALUES (1, 'Alpha Byte', 1),
    (2, 'Model Forge', 1),
    (3, 'Orbit AI', 1),
    (4, 'Frontline', 2),
    (5, 'PixelHub', 2),
    (6, 'IoT Nexus', 3),
    (7, 'SensorFlow', 3),
    (8, 'RoboTrack', 4),
    (9, 'GearWorks', 4),
    (10, 'DataBloom', 5),
    (11, 'DataPilot', 5),
    (12, 'FlowUX', 6),
    (13, 'MotionLab', 6),
    (14, 'NovaUX', 6);

INSERT INTO
    anggota_tim
VALUES (1, '5026201001'),
    (1, '5036201001'),
    (2, '5026201002'),
    (2, '2046201001'),
    (3, '5026201007'),
    (3, '5026201008'),
    (4, '5026201003'),
    (4, '5036201002'),
    (5, '5026201004'),
    (5, '5036201003'),
    (6, '5026201005'),
    (6, '2046201002'),
    (7, '2046201003'),
    (7, '5036201004'),
    (8, '5026201006'),
    (8, '2046201004'),
    (9, '2046201001'),
    (9, '2046201003'),
    (10, '5036201002'),
    (10, '5036201003'),
    (11, '5036201004'),
    (11, '2046201002'),
    (12, '5026201007'),
    (12, '5016201001'),
    (13, '5026201002'),
    (13, '5016201002'),
    (14, '5026201004'),
    (14, '2046201004'),
    (9, '5026201009'),
    (9, '5026201006');

INSERT INTO
    pendaftaran
VALUES (
        1,
        1,
        '2026-11-01 09:00:00',
        'Diterima'
    ),
    (
        2,
        2,
        '2026-11-02 10:00:00',
        'Diterima'
    ),
    (
        3,
        3,
        '2026-11-08 14:00:00',
        'Menunggu'
    ),
    (
        4,
        4,
        '2026-11-03 08:30:00',
        'Diterima'
    ),
    (
        5,
        5,
        '2026-11-06 11:00:00',
        'Diterima'
    ),
    (
        6,
        6,
        '2026-11-04 08:00:00',
        'Diterima'
    ),
    (
        7,
        7,
        '2026-11-05 15:20:00',
        'Menunggu'
    ),
    (
        8,
        8,
        '2026-11-07 13:00:00',
        'Diterima'
    ),
    (
        9,
        9,
        '2026-11-09 10:00:00',
        'Ditolak'
    ),
    (
        10,
        10,
        '2026-11-05 09:30:00',
        'Diterima'
    ),
    (
        11,
        11,
        '2026-11-10 14:00:00',
        'Diterima'
    ),
    (
        12,
        12,
        '2026-11-02 12:30:00',
        'Menunggu'
    ),
    (
        13,
        13,
        '2026-11-07 16:00:00',
        'Diterima'
    ),
    (
        14,
        14,
        '2026-11-06 16:00:00',
        'Diterima'
    );

INSERT INTO
    sponsor
VALUES (1, 'Nusantara Cloud'),
    (2, 'ByteWorks'),
    (3, 'Innovate Labs'),
    (4, 'EnergyGrid'),
    (5, 'Campus Partners');

INSERT INTO
    pendanaan
VALUES (1, 1, 1, 20000000),
    (2, 2, 1, 10000000),
    (3, 1, 2, 15000000),
    (4, 3, 3, 8000000),
    (5, 4, 3, 5000000),
    (6, 4, 4, 4000000),
    (7, 2, 5, 30000000),
    (8, 3, 5, 15000000),
    (9, 2, 1, 5000000),
    (10, 5, 6, 3000000);

INSERT INTO
    jadwal_presentasi
VALUES (
        1,
        1,
        '2026-11-20 09:00:00',
        'Auditorium A'
    ),
    (
        2,
        2,
        '2026-11-20 10:00:00',
        'Ruang Kreatif 1'
    ),
    (
        3,
        3,
        '2026-11-20 11:00:00',
        'Auditorium B'
    ),
    (
        4,
        4,
        '2026-11-22 09:00:00',
        'Auditorium A'
    ),
    (
        5,
        5,
        '2026-11-22 10:00:00',
        'Lab Komputer 2'
    ),
    (
        6,
        6,
        '2026-11-24 09:00:00',
        'Auditorium B'
    ),
    (
        7,
        7,
        '2026-11-24 10:00:00',
        'Lab IoT'
    ),
    (
        8,
        8,
        '2026-11-25 09:00:00',
        'Auditorium C'
    ),
    (
        9,
        10,
        '2026-11-26 09:00:00',
        'Auditorium A'
    ),
    (
        10,
        11,
        '2026-11-26 10:00:00',
        'Ruang Data'
    ),
    (
        11,
        13,
        '2026-11-28 09:00:00',
        'Auditorium D'
    ),
    (
        12,
        14,
        '2026-11-28 10:00:00',
        'Auditorium D'
    ),
    (
        13,
        9,
        '2026-10-31 13:00:00',
        'Auditorium C'
    ),
    (
        14,
        12,
        '2026-12-01 09:00:00',
        'Auditorium A'
    );

DROP DATABASE techfest