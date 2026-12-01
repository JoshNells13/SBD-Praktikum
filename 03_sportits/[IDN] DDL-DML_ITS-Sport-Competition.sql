CREATE DATABASE itsport;

use itssport;

BEGIN;
-- ITS Sport Competition 2026
-- tables
-- Table: its_sport_competition
CREATE TABLE its_sport_competition (
    id varchar(36) NOT NULL,
    nama varchar(256) NOT NULL,
    slot_tim int NOT NULL,
    tgl_mulai date NOT NULL,
    tgl_akhir date NOT NULL,
    CONSTRAINT pk_its_sport_competition PRIMARY KEY (id)
);

-- Table: its_sponsor
CREATE TABLE its_sponsor (
    its_sport_competition_id varchar(36) NOT NULL,
    sponsor_id varchar(36) NOT NULL,
    nominal_sponsor decimal(10, 2) NOT NULL,
    CONSTRAINT pk_its_sponsor PRIMARY KEY (
        its_sport_competition_id,
        sponsor_id
    )
);

-- Table: jadwal_kompetisi
CREATE TABLE jadwal_kompetisi (
    id varchar(36) NOT NULL,
    waktu_mulai timestamp NOT NULL,
    waktu_akhir timestamp NOT NULL,
    lokasi varchar(256) NOT NULL,
    nama_tim_1 varchar(256) NOT NULL,
    nama_tim_2 varchar(256) NOT NULL,
    CONSTRAINT pk_jadwal_kompetisi PRIMARY KEY (id)
);

-- Table: panitia
CREATE TABLE panitia (
    id varchar(36) NOT NULL,
    nama varchar(256) NOT NULL,
    nrp char(10) NOT NULL,
    no_telepon varchar(15) NOT NULL,
    divisi varchar(256) NOT NULL,
    jadwal_kompetisi_id varchar(36) NULL,
    CONSTRAINT pk_panitia PRIMARY KEY (id)
);

-- Table: peserta
CREATE TABLE peserta (
    id varchar(36) NOT NULL,
    nama varchar(256) NOT NULL,
    nrp char(10) NOT NULL,
    prodi varchar(256) NOT NULL,
    no_telepon varchar(15) NOT NULL,
    tim_id varchar(36) NOT NULL,
    CONSTRAINT pk_peserta PRIMARY KEY (id)
);

-- Table: registrasi
CREATE TABLE registrasi (
    id varchar(36) NOT NULL,
    waktu_registrasi timestamp NOT NULL,
    tim_id varchar(36) NOT NULL,
    its_sport_competition_id varchar(36) NOT NULL,
    panitia_id varchar(36) NOT NULL,
    CONSTRAINT pk_registrasi PRIMARY KEY (id)
);

-- Table: sponsor
CREATE TABLE sponsor (
    id varchar(36) NOT NULL,
    nama_pic varchar(256) NOT NULL,
    no_telepon_pic varchar(15) NOT NULL,
    CONSTRAINT pk_sponsor PRIMARY KEY (id)
);

-- Table: tim
CREATE TABLE tim (
    id varchar(36) NOT NULL,
    nama varchar(256) NOT NULL,
    CONSTRAINT pk_tim PRIMARY KEY (id)
);

-- foreign keys
-- Reference: fk_its_sponsor_its_sport_competition (table: its_sponsor)
ALTER TABLE its_sponsor
ADD CONSTRAINT fk_its_sponsor_its_sport_competition FOREIGN KEY (its_sport_competition_id) REFERENCES its_sport_competition (id) ON UPDATE CASCADE ON DELETE CASCADE;

-- Reference: fk_its_sponsor_sponsor (table: its_sponsor)
ALTER TABLE its_sponsor
ADD CONSTRAINT fk_its_sponsor_sponsor FOREIGN KEY (sponsor_id) REFERENCES sponsor (id) ON UPDATE CASCADE ON DELETE CASCADE;

-- Reference: fk_panitia_jadwal_kompetisi (table: panitia)
ALTER TABLE panitia
ADD CONSTRAINT fk_panitia_jadwal_kompetisi FOREIGN KEY (jadwal_kompetisi_id) REFERENCES jadwal_kompetisi (id) ON UPDATE CASCADE ON DELETE SET NULL;

-- Reference: fk_peserta_tim (table: peserta)
ALTER TABLE peserta
ADD CONSTRAINT fk_peserta_tim FOREIGN KEY (tim_id) REFERENCES tim (id) ON UPDATE CASCADE ON DELETE CASCADE;

-- Reference: fk_registrasi_its_sport_competition (table: registrasi )
ALTER TABLE registrasi
ADD CONSTRAINT fk_registrasi_its_sport_competition FOREIGN KEY (its_sport_competition_id) REFERENCES its_sport_competition (id) ON UPDATE CASCADE ON DELETE CASCADE;

-- Reference: fk_registrasi_tim (table: registrasi )
ALTER TABLE registrasi
ADD CONSTRAINT fk_registrasi_tim FOREIGN KEY (tim_id) REFERENCES tim (id) ON UPDATE CASCADE ON DELETE CASCADE;

-- Reference: fk_registrasi_panitia (table: registrasi )
ALTER TABLE registrasi
ADD CONSTRAINT fk_registrasi_panitia FOREIGN KEY (panitia_id) REFERENCES panitia (id) ON UPDATE CASCADE ON DELETE CASCADE;

INSERT INTO
    its_sport_competition (
        id,
        nama,
        slot_tim,
        tgl_mulai,
        tgl_akhir
    )
VALUES (
        'ISC-001',
        'Futsal',
        35,
        '2026-10-22',
        '2026-10-30'
    ),
    (
        'ISC-002',
        'Tenis Meja',
        24,
        '2026-10-23',
        '2026-10-27'
    ),
    (
        'ISC-003',
        'Badminton',
        32,
        '2026-10-24',
        '2026-10-29'
    ),
    (
        'ISC-004',
        'Sepak Bola',
        16,
        '2026-10-21',
        '2026-10-31'
    ),
    (
        'ISC-005',
        'Catur',
        30,
        '2026-10-25',
        '2026-10-28'
    ),
    (
        'ISC-006',
        'Voli',
        20,
        '2026-10-22',
        '2026-10-29'
    ),
    (
        'ISC-007',
        'Tenis Lapangan',
        16,
        '2026-10-23',
        '2026-10-30'
    );

INSERT INTO
    tim (id, nama)
VALUES ('TIM-001', 'Garuda Muda 001'),
    (
        'TIM-002',
        'Elang Perkasa 002'
    ),
    ('TIM-003', 'Rajawali FC 003'),
    ('TIM-004', 'Macan Kampus 004'),
    (
        'TIM-005',
        'Phoenix United 005'
    ),
    (
        'TIM-006',
        'Thunder Squad 006'
    ),
    (
        'TIM-007',
        'Titan Warriors 007'
    ),
    ('TIM-008', 'Blue Falcon 008'),
    ('TIM-009', 'Red Dragon 009'),
    (
        'TIM-010',
        'Black Panther 010'
    ),
    ('TIM-011', 'Golden Eagle 011'),
    ('TIM-012', 'Iron Wolves 012'),
    ('TIM-013', 'Silver Hawks 013'),
    (
        'TIM-014',
        'Storm Breakers 014'
    ),
    ('TIM-015', 'Night Riders 015'),
    ('TIM-016', 'Sky Hunters 016'),
    ('TIM-017', 'Fire Blazers 017'),
    ('TIM-018', 'Dark Knights 018'),
    ('TIM-019', 'Wild Tigers 019'),
    ('TIM-020', 'Aero Squad 020'),
    (
        'TIM-021',
        'Cyber Warriors 021'
    ),
    (
        'TIM-022',
        'Infinity Team 022'
    ),
    (
        'TIM-023',
        'Alpha Generation 023'
    ),
    ('TIM-024', 'Omega Force 024'),
    ('TIM-025', 'Dynamo Squad 025'),
    ('TIM-026', 'Garuda Muda 026'),
    (
        'TIM-027',
        'Elang Perkasa 027'
    ),
    ('TIM-028', 'Rajawali FC 028'),
    ('TIM-029', 'Macan Kampus 029'),
    (
        'TIM-030',
        'Phoenix United 030'
    ),
    (
        'TIM-031',
        'Thunder Squad 031'
    ),
    (
        'TIM-032',
        'Titan Warriors 032'
    ),
    ('TIM-033', 'Blue Falcon 033'),
    ('TIM-034', 'Red Dragon 034'),
    (
        'TIM-035',
        'Black Panther 035'
    ),
    ('TIM-036', 'Golden Eagle 036'),
    ('TIM-037', 'Iron Wolves 037'),
    ('TIM-038', 'Silver Hawks 038'),
    (
        'TIM-039',
        'Storm Breakers 039'
    ),
    ('TIM-040', 'Night Riders 040'),
    ('TIM-041', 'Sky Hunters 041'),
    ('TIM-042', 'Fire Blazers 042'),
    ('TIM-043', 'Dark Knights 043'),
    ('TIM-044', 'Wild Tigers 044'),
    ('TIM-045', 'Aero Squad 045'),
    (
        'TIM-046',
        'Cyber Warriors 046'
    ),
    (
        'TIM-047',
        'Infinity Team 047'
    ),
    (
        'TIM-048',
        'Alpha Generation 048'
    ),
    ('TIM-049', 'Omega Force 049'),
    ('TIM-050', 'Dynamo Squad 050'),
    ('TIM-051', 'Garuda Muda 051'),
    (
        'TIM-052',
        'Elang Perkasa 052'
    ),
    ('TIM-053', 'Rajawali FC 053'),
    ('TIM-054', 'Macan Kampus 054'),
    (
        'TIM-055',
        'Phoenix United 055'
    ),
    (
        'TIM-056',
        'Thunder Squad 056'
    ),
    (
        'TIM-057',
        'Titan Warriors 057'
    ),
    ('TIM-058', 'Blue Falcon 058'),
    ('TIM-059', 'Red Dragon 059'),
    (
        'TIM-060',
        'Black Panther 060'
    ),
    ('TIM-061', 'Golden Eagle 061'),
    ('TIM-062', 'Iron Wolves 062'),
    ('TIM-063', 'Silver Hawks 063'),
    (
        'TIM-064',
        'Storm Breakers 064'
    ),
    ('TIM-065', 'Night Riders 065'),
    ('TIM-066', 'Sky Hunters 066'),
    ('TIM-067', 'Fire Blazers 067'),
    ('TIM-068', 'Dark Knights 068'),
    ('TIM-069', 'Wild Tigers 069'),
    ('TIM-070', 'Aero Squad 070'),
    (
        'TIM-071',
        'Cyber Warriors 071'
    ),
    (
        'TIM-072',
        'Infinity Team 072'
    ),
    (
        'TIM-073',
        'Alpha Generation 073'
    ),
    ('TIM-074', 'Omega Force 074'),
    ('TIM-075', 'Dynamo Squad 075'),
    ('TIM-076', 'Garuda Muda 076'),
    (
        'TIM-077',
        'Elang Perkasa 077'
    ),
    ('TIM-078', 'Rajawali FC 078'),
    ('TIM-079', 'Macan Kampus 079'),
    (
        'TIM-080',
        'Phoenix United 080'
    ),
    (
        'TIM-081',
        'Thunder Squad 081'
    ),
    (
        'TIM-082',
        'Titan Warriors 082'
    ),
    ('TIM-083', 'Blue Falcon 083'),
    ('TIM-084', 'Red Dragon 084'),
    (
        'TIM-085',
        'Black Panther 085'
    ),
    ('TIM-086', 'Golden Eagle 086'),
    ('TIM-087', 'Iron Wolves 087'),
    ('TIM-088', 'Silver Hawks 088'),
    (
        'TIM-089',
        'Storm Breakers 089'
    ),
    ('TIM-090', 'Night Riders 090'),
    ('TIM-091', 'Sky Hunters 091'),
    ('TIM-092', 'Fire Blazers 092'),
    ('TIM-093', 'Dark Knights 093'),
    ('TIM-094', 'Wild Tigers 094'),
    ('TIM-095', 'Aero Squad 095'),
    (
        'TIM-096',
        'Cyber Warriors 096'
    ),
    (
        'TIM-097',
        'Infinity Team 097'
    ),
    (
        'TIM-098',
        'Alpha Generation 098'
    ),
    ('TIM-099', 'Omega Force 099'),
    ('TIM-100', 'Dynamo Squad 100');

INSERT INTO
    peserta (
        id,
        nama,
        nrp,
        prodi,
        no_telepon,
        tim_id
    )
VALUES (
        'PST-001',
        'Alya Ramadhan',
        '5014221001',
        'Arsitektur',
        '081300000001',
        'TIM-001'
    ),
    (
        'PST-002',
        'Vino Ramadhan',
        '5020241001',
        'Desain Produk',
        '081300000002',
        'TIM-001'
    ),
    (
        'PST-003',
        'Hani Wijaya',
        '5001251001',
        'Fisika',
        '081300000003',
        'TIM-001'
    ),
    (
        'PST-004',
        'Daffa Saputra',
        '5001231001',
        'Fisika',
        '081300000004',
        'TIM-001'
    ),
    (
        'PST-005',
        'Candra Permana',
        '5004221001',
        'Kimia',
        '081300000005',
        'TIM-001'
    ),
    (
        'PST-006',
        'Alya Kusuma',
        '5026231001',
        'Sistem Informasi',
        '081300000006',
        'TIM-001'
    ),
    (
        'PST-007',
        'Vino Syahputra',
        '5001221001',
        'Fisika',
        '081300000007',
        'TIM-002'
    ),
    (
        'PST-008',
        'Naufal Permana',
        '5022251001',
        'Teknik Elektro',
        '081300000008',
        'TIM-002'
    ),
    (
        'PST-009',
        'Wulan Nugroho',
        '5005231001',
        'Biologi',
        '081300000009',
        'TIM-003'
    ),
    (
        'PST-010',
        'Krisna Pratama',
        '5007231001',
        'Teknik Mesin',
        '081300000010',
        'TIM-003'
    ),
    (
        'PST-011',
        'Daffa Syahputra',
        '5015241001',
        'Teknik Lingkungan',
        '081300000011',
        'TIM-003'
    ),
    (
        'PST-012',
        'Rafi Saputra',
        '5010241001',
        'Teknik Industri',
        '081300000012',
        'TIM-003'
    ),
    (
        'PST-013',
        'Rangga Pratama',
        '5010251001',
        'Teknik Industri',
        '081300000013',
        'TIM-003'
    ),
    (
        'PST-014',
        'Bagas Ramadhan',
        '5022251002',
        'Teknik Elektro',
        '081300000014',
        'TIM-003'
    ),
    (
        'PST-015',
        'Rafi Syahputra',
        '5010241002',
        'Teknik Industri',
        '081300000015',
        'TIM-003'
    ),
    (
        'PST-016',
        'Wahyu Pratama',
        '5005251001',
        'Biologi',
        '081300000016',
        'TIM-003'
    ),
    (
        'PST-017',
        'Kevin Kusuma',
        '5004221002',
        'Kimia',
        '081300000017',
        'TIM-003'
    ),
    (
        'PST-018',
        'Yusuf Ramadhan',
        '5015241002',
        'Teknik Lingkungan',
        '081300000018',
        'TIM-003'
    ),
    (
        'PST-019',
        'Galih Nugroho',
        '5022251003',
        'Teknik Elektro',
        '081300000019',
        'TIM-003'
    ),
    (
        'PST-020',
        'Dimas Saputra',
        '5026241001',
        'Sistem Informasi',
        '081300000020',
        'TIM-004'
    ),
    (
        'PST-021',
        'Jovan Wijaya',
        '5022251004',
        'Teknik Elektro',
        '081300000021',
        'TIM-004'
    ),
    (
        'PST-022',
        'Kirana Syahputra',
        '5016231001',
        'Teknik Geomatika',
        '081300000022',
        'TIM-004'
    ),
    (
        'PST-023',
        'Krisna Nugroho',
        '5031221001',
        'Teknik Perkapalan',
        '081300000023',
        'TIM-004'
    ),
    (
        'PST-024',
        'Irfan Syahputra',
        '5008221001',
        'Teknik Kimia',
        '081300000024',
        'TIM-004'
    ),
    (
        'PST-025',
        'Zahra Nugroho',
        '5011241001',
        'Teknik Material',
        '081300000025',
        'TIM-005'
    ),
    (
        'PST-026',
        'Luthfi Saputra',
        '5015221001',
        'Teknik Lingkungan',
        '081300000026',
        'TIM-005'
    ),
    (
        'PST-027',
        'Bintang Hakim',
        '5011241002',
        'Teknik Material',
        '081300000027',
        'TIM-006'
    ),
    (
        'PST-028',
        'Tegar Ramadhan',
        '5015241003',
        'Teknik Lingkungan',
        '081300000028',
        'TIM-006'
    ),
    (
        'PST-029',
        'Candra Lestari',
        '5010241003',
        'Teknik Industri',
        '081300000029',
        'TIM-006'
    ),
    (
        'PST-030',
        'Kirana Pratama',
        '5002221001',
        'Matematika',
        '081300000030',
        'TIM-006'
    ),
    (
        'PST-031',
        'Dimas Pratama',
        '5007231002',
        'Teknik Mesin',
        '081300000031',
        'TIM-006'
    ),
    (
        'PST-032',
        'Irfan Pratama',
        '5022251005',
        'Teknik Elektro',
        '081300000032',
        'TIM-007'
    ),
    (
        'PST-033',
        'Rafi Pratama',
        '5001231002',
        'Fisika',
        '081300000033',
        'TIM-007'
    ),
    (
        'PST-034',
        'Fajar Nugroho',
        '5014251001',
        'Arsitektur',
        '081300000034',
        'TIM-008'
    ),
    (
        'PST-035',
        'Qomar Ramadhan',
        '5001231003',
        'Fisika',
        '081300000035',
        'TIM-008'
    ),
    (
        'PST-036',
        'Zainal Saputra',
        '5026231002',
        'Sistem Informasi',
        '081300000036',
        'TIM-008'
    ),
    (
        'PST-037',
        'Dimas Wijaya',
        '5001241001',
        'Fisika',
        '081300000037',
        'TIM-008'
    ),
    (
        'PST-038',
        'Reza Ramadhan',
        '5003231001',
        'Statistika',
        '081300000038',
        'TIM-008'
    ),
    (
        'PST-039',
        'Indah Saputra',
        '5002241001',
        'Matematika',
        '081300000039',
        'TIM-008'
    ),
    (
        'PST-040',
        'Luthfi Hakim',
        '5026231003',
        'Sistem Informasi',
        '081300000040',
        'TIM-009'
    ),
    (
        'PST-041',
        'Zainal Permana',
        '5020231001',
        'Desain Produk',
        '081300000041',
        'TIM-009'
    ),
    (
        'PST-042',
        'Wahyu Ramadhan',
        '5004231001',
        'Kimia',
        '081300000042',
        'TIM-010'
    ),
    (
        'PST-043',
        'Rafi Hakim',
        '5031221002',
        'Teknik Perkapalan',
        '081300000043',
        'TIM-010'
    ),
    (
        'PST-044',
        'Andika Ramadhan',
        '5005241001',
        'Biologi',
        '081300000044',
        'TIM-011'
    ),
    (
        'PST-045',
        'Kirana Lestari',
        '5016231002',
        'Teknik Geomatika',
        '081300000045',
        'TIM-011'
    ),
    (
        'PST-046',
        'Ilham Permana',
        '5004241001',
        'Kimia',
        '081300000046',
        'TIM-011'
    ),
    (
        'PST-047',
        'Jovan Hakim',
        '5007241001',
        'Teknik Mesin',
        '081300000047',
        'TIM-011'
    ),
    (
        'PST-048',
        'Adit Syahputra',
        '5004251001',
        'Kimia',
        '081300000048',
        'TIM-011'
    ),
    (
        'PST-049',
        'Erlangga Kusuma',
        '5002231001',
        'Matematika',
        '081300000049',
        'TIM-012'
    ),
    (
        'PST-050',
        'Umar Hakim',
        '5005231002',
        'Biologi',
        '081300000050',
        'TIM-013'
    ),
    (
        'PST-051',
        'Yoga Hakim',
        '5004251002',
        'Kimia',
        '081300000051',
        'TIM-013'
    ),
    (
        'PST-052',
        'Omar Nugroho',
        '5013251001',
        'Teknik Sipil',
        '081300000052',
        'TIM-013'
    ),
    (
        'PST-053',
        'Kevin Ramadhan',
        '5007221001',
        'Teknik Mesin',
        '081300000053',
        'TIM-013'
    ),
    (
        'PST-054',
        'Yoga Nugroho',
        '5016231003',
        'Teknik Geomatika',
        '081300000054',
        'TIM-013'
    ),
    (
        'PST-055',
        'Dimas Nugroho',
        '5011241003',
        'Teknik Material',
        '081300000055',
        'TIM-014'
    ),
    (
        'PST-056',
        'Reza Pratama',
        '5007221002',
        'Teknik Mesin',
        '081300000056',
        'TIM-015'
    ),
    (
        'PST-057',
        'Luthfi Ramadhan',
        '5024251001',
        'Teknik Komputer',
        '081300000057',
        'TIM-015'
    ),
    (
        'PST-058',
        'Tiara Pratama',
        '5004241002',
        'Kimia',
        '081300000058',
        'TIM-015'
    ),
    (
        'PST-059',
        'Erlangga Hakim',
        '5004221003',
        'Kimia',
        '081300000059',
        'TIM-015'
    ),
    (
        'PST-060',
        'Raka Nugroho',
        '5015221002',
        'Teknik Lingkungan',
        '081300000060',
        'TIM-015'
    ),
    (
        'PST-061',
        'Iqbal Lestari',
        '5005221001',
        'Biologi',
        '081300000061',
        'TIM-016'
    ),
    (
        'PST-062',
        'Fauzi Saputra',
        '5025241001',
        'Teknik Informatika',
        '081300000062',
        'TIM-016'
    ),
    (
        'PST-063',
        'Ahmad Saputra',
        '5010221001',
        'Teknik Industri',
        '081300000063',
        'TIM-016'
    ),
    (
        'PST-064',
        'Bima Ramadhan',
        '5002231002',
        'Matematika',
        '081300000064',
        'TIM-016'
    ),
    (
        'PST-065',
        'Bima Pratama',
        '5020251001',
        'Desain Produk',
        '081300000065',
        'TIM-016'
    ),
    (
        'PST-066',
        'Vino Nugroho',
        '5008231001',
        'Teknik Kimia',
        '081300000066',
        'TIM-016'
    ),
    (
        'PST-067',
        'Fajar Wijaya',
        '5002231003',
        'Matematika',
        '081300000067',
        'TIM-016'
    ),
    (
        'PST-068',
        'Reza Permana',
        '5003251001',
        'Statistika',
        '081300000068',
        'TIM-016'
    ),
    (
        'PST-069',
        'Omar Hakim',
        '5026241002',
        'Sistem Informasi',
        '081300000069',
        'TIM-016'
    ),
    (
        'PST-070',
        'Adit Pratama',
        '5002251001',
        'Matematika',
        '081300000070',
        'TIM-016'
    ),
    (
        'PST-071',
        'Reza Wijaya',
        '5008251001',
        'Teknik Kimia',
        '081300000071',
        'TIM-016'
    ),
    (
        'PST-072',
        'Tegar Hakim',
        '5025231001',
        'Teknik Informatika',
        '081300000072',
        'TIM-017'
    ),
    (
        'PST-073',
        'Citra Wijaya',
        '5016251001',
        'Teknik Geomatika',
        '081300000073',
        'TIM-017'
    ),
    (
        'PST-074',
        'Bagas Saputra',
        '5003221001',
        'Statistika',
        '081300000074',
        'TIM-018'
    ),
    (
        'PST-075',
        'Ahmad Hakim',
        '5001231004',
        'Fisika',
        '081300000075',
        'TIM-018'
    ),
    (
        'PST-076',
        'Galih Wijaya',
        '5001221002',
        'Fisika',
        '081300000076',
        'TIM-019'
    ),
    (
        'PST-077',
        'Krisna Permana',
        '5025231002',
        'Teknik Informatika',
        '081300000077',
        'TIM-019'
    ),
    (
        'PST-078',
        'Jovan Lestari',
        '5001231005',
        'Fisika',
        '081300000078',
        'TIM-020'
    ),
    (
        'PST-079',
        'Rara Lestari',
        '5026251001',
        'Sistem Informasi',
        '081300000079',
        'TIM-020'
    ),
    (
        'PST-080',
        'Fauzi Lestari',
        '5026251002',
        'Sistem Informasi',
        '081300000080',
        'TIM-020'
    ),
    (
        'PST-081',
        'Gilang Syahputra',
        '5014231001',
        'Arsitektur',
        '081300000081',
        'TIM-020'
    ),
    (
        'PST-082',
        'Tegar Pratama',
        '5022241001',
        'Teknik Elektro',
        '081300000082',
        'TIM-020'
    ),
    (
        'PST-083',
        'Bima Kusuma',
        '5025251001',
        'Teknik Informatika',
        '081300000083',
        'TIM-021'
    ),
    (
        'PST-084',
        'Irfan Nugroho',
        '5014251002',
        'Arsitektur',
        '081300000084',
        'TIM-022'
    ),
    (
        'PST-085',
        'Ahmad Kusuma',
        '5011251001',
        'Teknik Material',
        '081300000085',
        'TIM-022'
    ),
    (
        'PST-086',
        'Raka Lestari',
        '5022241002',
        'Teknik Elektro',
        '081300000086',
        'TIM-023'
    ),
    (
        'PST-087',
        'Rara Ramadhan',
        '5015231001',
        'Teknik Lingkungan',
        '081300000087',
        'TIM-024'
    ),
    (
        'PST-088',
        'Raka Kusuma',
        '5001231006',
        'Fisika',
        '081300000088',
        'TIM-024'
    ),
    (
        'PST-089',
        'Salma Saputra',
        '5007231003',
        'Teknik Mesin',
        '081300000089',
        'TIM-024'
    ),
    (
        'PST-090',
        'Maulana Ramadhan',
        '5025251002',
        'Teknik Informatika',
        '081300000090',
        'TIM-024'
    ),
    (
        'PST-091',
        'Hafiz Wijaya',
        '5032221001',
        'Teknik Kelautan',
        '081300000091',
        'TIM-024'
    ),
    (
        'PST-092',
        'Daffa Ramadhan',
        '5007241002',
        'Teknik Mesin',
        '081300000092',
        'TIM-025'
    ),
    (
        'PST-093',
        'Daffa Nugroho',
        '5022221001',
        'Teknik Elektro',
        '081300000093',
        'TIM-025'
    ),
    (
        'PST-094',
        'Omar Saputra',
        '5024251002',
        'Teknik Komputer',
        '081300000094',
        'TIM-025'
    ),
    (
        'PST-095',
        'Rizal Pratama',
        '5025221001',
        'Teknik Informatika',
        '081300000095',
        'TIM-025'
    ),
    (
        'PST-096',
        'Rizal Ramadhan',
        '5022241003',
        'Teknik Elektro',
        '081300000096',
        'TIM-025'
    ),
    (
        'PST-097',
        'Rara Saputra',
        '5005221002',
        'Biologi',
        '081300000097',
        'TIM-025'
    ),
    (
        'PST-098',
        'Fikri Pratama',
        '5031221003',
        'Teknik Perkapalan',
        '081300000098',
        'TIM-025'
    ),
    (
        'PST-099',
        'Irfan Saputra',
        '5020251002',
        'Desain Produk',
        '081300000099',
        'TIM-025'
    ),
    (
        'PST-100',
        'Daffa Wijaya',
        '5031221004',
        'Teknik Perkapalan',
        '081300000100',
        'TIM-025'
    ),
    (
        'PST-101',
        'Naufal Pratama',
        '5032251001',
        'Teknik Kelautan',
        '081300000101',
        'TIM-025'
    ),
    (
        'PST-102',
        'Andika Kusuma',
        '5013251002',
        'Teknik Sipil',
        '081300000102',
        'TIM-025'
    ),
    (
        'PST-103',
        'Fajar Syahputra',
        '5007221003',
        'Teknik Mesin',
        '081300000103',
        'TIM-026'
    ),
    (
        'PST-104',
        'Hafiz Hakim',
        '5004241003',
        'Kimia',
        '081300000104',
        'TIM-026'
    ),
    (
        'PST-105',
        'Fauzi Syahputra',
        '5004221004',
        'Kimia',
        '081300000105',
        'TIM-026'
    ),
    (
        'PST-106',
        'Jovan Nugroho',
        '5001251002',
        'Fisika',
        '081300000106',
        'TIM-026'
    ),
    (
        'PST-107',
        'Wulan Hakim',
        '5020231002',
        'Desain Produk',
        '081300000107',
        'TIM-026'
    ),
    (
        'PST-108',
        'Qomar Nugroho',
        '5007241003',
        'Teknik Mesin',
        '081300000108',
        'TIM-027'
    ),
    (
        'PST-109',
        'Fira Permana',
        '5014221002',
        'Arsitektur',
        '081300000109',
        'TIM-027'
    ),
    (
        'PST-110',
        'Surya Syahputra',
        '5020221001',
        'Desain Produk',
        '081300000110',
        'TIM-027'
    ),
    (
        'PST-111',
        'Fauzi Nugroho',
        '5010231001',
        'Teknik Industri',
        '081300000111',
        'TIM-027'
    ),
    (
        'PST-112',
        'Hafiz Ramadhan',
        '5016251002',
        'Teknik Geomatika',
        '081300000112',
        'TIM-027'
    ),
    (
        'PST-113',
        'Jovan Permana',
        '5003241001',
        'Statistika',
        '081300000113',
        'TIM-028'
    ),
    (
        'PST-114',
        'Fira Wijaya',
        '5024231001',
        'Teknik Komputer',
        '081300000114',
        'TIM-028'
    ),
    (
        'PST-115',
        'Hani Syahputra',
        '5032231001',
        'Teknik Kelautan',
        '081300000115',
        'TIM-029'
    ),
    (
        'PST-116',
        'Reza Nugroho',
        '5011241004',
        'Teknik Material',
        '081300000116',
        'TIM-030'
    ),
    (
        'PST-117',
        'Qomar Lestari',
        '5008221002',
        'Teknik Kimia',
        '081300000117',
        'TIM-030'
    ),
    (
        'PST-118',
        'Rangga Kusuma',
        '5015231002',
        'Teknik Lingkungan',
        '081300000118',
        'TIM-031'
    ),
    (
        'PST-119',
        'Krisna Saputra',
        '5013231001',
        'Teknik Sipil',
        '081300000119',
        'TIM-031'
    ),
    (
        'PST-120',
        'Wulan Lestari',
        '5024231002',
        'Teknik Komputer',
        '081300000120',
        'TIM-031'
    ),
    (
        'PST-121',
        'Nisa Lestari',
        '5001251003',
        'Fisika',
        '081300000121',
        'TIM-031'
    ),
    (
        'PST-122',
        'Gilang Permana',
        '5031251001',
        'Teknik Perkapalan',
        '081300000122',
        'TIM-031'
    ),
    (
        'PST-123',
        'Nisa Syahputra',
        '5015221003',
        'Teknik Lingkungan',
        '081300000123',
        'TIM-032'
    ),
    (
        'PST-124',
        'Umar Pratama',
        '5015231003',
        'Teknik Lingkungan',
        '081300000124',
        'TIM-032'
    ),
    (
        'PST-125',
        'Indah Pratama',
        '5032221002',
        'Teknik Kelautan',
        '081300000125',
        'TIM-032'
    ),
    (
        'PST-126',
        'Rizal Wijaya',
        '5011251002',
        'Teknik Material',
        '081300000126',
        'TIM-032'
    ),
    (
        'PST-127',
        'Vino Pratama',
        '5004241004',
        'Kimia',
        '081300000127',
        'TIM-032'
    ),
    (
        'PST-128',
        'Erlangga Lestari',
        '5003241002',
        'Statistika',
        '081300000128',
        'TIM-033'
    ),
    (
        'PST-129',
        'Yusuf Lestari',
        '5022251006',
        'Teknik Elektro',
        '081300000129',
        'TIM-033'
    ),
    (
        'PST-130',
        'Zahra Permana',
        '5031221005',
        'Teknik Perkapalan',
        '081300000130',
        'TIM-033'
    ),
    (
        'PST-131',
        'Omar Ramadhan',
        '5025231003',
        'Teknik Informatika',
        '081300000131',
        'TIM-033'
    ),
    (
        'PST-132',
        'Tiara Saputra',
        '5011221001',
        'Teknik Material',
        '081300000132',
        'TIM-033'
    ),
    (
        'PST-133',
        'Fajar Ramadhan',
        '5031241001',
        'Teknik Perkapalan',
        '081300000133',
        'TIM-034'
    ),
    (
        'PST-134',
        'Bayu Syahputra',
        '5026221001',
        'Sistem Informasi',
        '081300000134',
        'TIM-034'
    ),
    (
        'PST-135',
        'Dewi Kusuma',
        '5007231004',
        'Teknik Mesin',
        '081300000135',
        'TIM-034'
    ),
    (
        'PST-136',
        'Surya Lestari',
        '5024251003',
        'Teknik Komputer',
        '081300000136',
        'TIM-034'
    ),
    (
        'PST-137',
        'Krisna Wijaya',
        '5001221003',
        'Fisika',
        '081300000137',
        'TIM-034'
    ),
    (
        'PST-138',
        'Zahra Pratama',
        '5008251002',
        'Teknik Kimia',
        '081300000138',
        'TIM-034'
    ),
    (
        'PST-139',
        'Rangga Permana',
        '5014231002',
        'Arsitektur',
        '081300000139',
        'TIM-035'
    ),
    (
        'PST-140',
        'Bintang Saputra',
        '5026221002',
        'Sistem Informasi',
        '081300000140',
        'TIM-035'
    ),
    (
        'PST-141',
        'Iqbal Pratama',
        '5022231001',
        'Teknik Elektro',
        '081300000141',
        'TIM-035'
    ),
    (
        'PST-142',
        'Kevin Wijaya',
        '5011241005',
        'Teknik Material',
        '081300000142',
        'TIM-035'
    ),
    (
        'PST-143',
        'Wulan Wijaya',
        '5025221002',
        'Teknik Informatika',
        '081300000143',
        'TIM-035'
    ),
    (
        'PST-144',
        'Bayu Nugroho',
        '5022231002',
        'Teknik Elektro',
        '081300000144',
        'TIM-036'
    ),
    (
        'PST-145',
        'Yusuf Kusuma',
        '5005231003',
        'Biologi',
        '081300000145',
        'TIM-036'
    ),
    (
        'PST-146',
        'Kevin Nugroho',
        '5007221004',
        'Teknik Mesin',
        '081300000146',
        'TIM-036'
    ),
    (
        'PST-147',
        'Alya Syahputra',
        '5024221001',
        'Teknik Komputer',
        '081300000147',
        'TIM-036'
    ),
    (
        'PST-148',
        'Adit Ramadhan',
        '5025251003',
        'Teknik Informatika',
        '081300000148',
        'TIM-036'
    ),
    (
        'PST-149',
        'Farhan Ramadhan',
        '5011221002',
        'Teknik Material',
        '081300000149',
        'TIM-036'
    ),
    (
        'PST-150',
        'Rafi Ramadhan',
        '5026251003',
        'Sistem Informasi',
        '081300000150',
        'TIM-037'
    ),
    (
        'PST-151',
        'Andika Syahputra',
        '5005241002',
        'Biologi',
        '081300000151',
        'TIM-037'
    ),
    (
        'PST-152',
        'Omar Kusuma',
        '5020231003',
        'Desain Produk',
        '081300000152',
        'TIM-037'
    ),
    (
        'PST-153',
        'Fikri Kusuma',
        '5020241002',
        'Desain Produk',
        '081300000153',
        'TIM-037'
    ),
    (
        'PST-154',
        'Surya Ramadhan',
        '5026221003',
        'Sistem Informasi',
        '081300000154',
        'TIM-037'
    ),
    (
        'PST-155',
        'Fauzi Kusuma',
        '5016221001',
        'Teknik Geomatika',
        '081300000155',
        'TIM-037'
    ),
    (
        'PST-156',
        'Maulana Pratama',
        '5015241004',
        'Teknik Lingkungan',
        '081300000156',
        'TIM-038'
    ),
    (
        'PST-157',
        'Dhani Lestari',
        '5020231004',
        'Desain Produk',
        '081300000157',
        'TIM-039'
    ),
    (
        'PST-158',
        'Farhan Wijaya',
        '5007231005',
        'Teknik Mesin',
        '081300000158',
        'TIM-039'
    ),
    (
        'PST-159',
        'Kevin Hakim',
        '5015221004',
        'Teknik Lingkungan',
        '081300000159',
        'TIM-039'
    ),
    (
        'PST-160',
        'Aditya Nugroho',
        '5007241004',
        'Teknik Mesin',
        '081300000160',
        'TIM-039'
    ),
    (
        'PST-161',
        'Andika Permana',
        '5003251002',
        'Statistika',
        '081300000161',
        'TIM-039'
    ),
    (
        'PST-162',
        'Zainal Ramadhan',
        '5024221002',
        'Teknik Komputer',
        '081300000162',
        'TIM-040'
    ),
    (
        'PST-163',
        'Candra Wijaya',
        '5003221002',
        'Statistika',
        '081300000163',
        'TIM-040'
    ),
    (
        'PST-164',
        'Rangga Hakim',
        '5014251003',
        'Arsitektur',
        '081300000164',
        'TIM-040'
    ),
    (
        'PST-165',
        'Kirana Permana',
        '5032221003',
        'Teknik Kelautan',
        '081300000165',
        'TIM-040'
    ),
    (
        'PST-166',
        'Erlangga Pratama',
        '5024231003',
        'Teknik Komputer',
        '081300000166',
        'TIM-040'
    ),
    (
        'PST-167',
        'Bima Permana',
        '5002231004',
        'Matematika',
        '081300000167',
        'TIM-040'
    ),
    (
        'PST-168',
        'Wulan Pratama',
        '5002231005',
        'Matematika',
        '081300000168',
        'TIM-040'
    ),
    (
        'PST-169',
        'Galih Hakim',
        '5011241006',
        'Teknik Material',
        '081300000169',
        'TIM-040'
    ),
    (
        'PST-170',
        'Fajar Saputra',
        '5032241001',
        'Teknik Kelautan',
        '081300000170',
        'TIM-040'
    ),
    (
        'PST-171',
        'Reza Lestari',
        '5002251002',
        'Matematika',
        '081300000171',
        'TIM-040'
    ),
    (
        'PST-172',
        'Yusuf Wijaya',
        '5020221002',
        'Desain Produk',
        '081300000172',
        'TIM-040'
    ),
    (
        'PST-173',
        'Salma Lestari',
        '5002221002',
        'Matematika',
        '081300000173',
        'TIM-041'
    ),
    (
        'PST-174',
        'Citra Syahputra',
        '5020231005',
        'Desain Produk',
        '081300000174',
        'TIM-041'
    ),
    (
        'PST-175',
        'Dimas Syahputra',
        '5015231004',
        'Teknik Lingkungan',
        '081300000175',
        'TIM-042'
    ),
    (
        'PST-176',
        'Luthfi Nugroho',
        '5010231002',
        'Teknik Industri',
        '081300000176',
        'TIM-042'
    ),
    (
        'PST-177',
        'Alya Pratama',
        '5015221005',
        'Teknik Lingkungan',
        '081300000177',
        'TIM-043'
    ),
    (
        'PST-178',
        'Iqbal Ramadhan',
        '5004221005',
        'Kimia',
        '081300000178',
        'TIM-043'
    ),
    (
        'PST-179',
        'Naufal Syahputra',
        '5032221004',
        'Teknik Kelautan',
        '081300000179',
        'TIM-044'
    ),
    (
        'PST-180',
        'Adit Lestari',
        '5015251001',
        'Teknik Lingkungan',
        '081300000180',
        'TIM-044'
    ),
    (
        'PST-181',
        'Bunga Saputra',
        '5031241002',
        'Teknik Perkapalan',
        '081300000181',
        'TIM-044'
    ),
    (
        'PST-182',
        'Yusuf Nugroho',
        '5011241007',
        'Teknik Material',
        '081300000182',
        'TIM-044'
    ),
    (
        'PST-183',
        'Tiara Nugroho',
        '5020221003',
        'Desain Produk',
        '081300000183',
        'TIM-044'
    ),
    (
        'PST-184',
        'Iqbal Saputra',
        '5022231003',
        'Teknik Elektro',
        '081300000184',
        'TIM-045'
    ),
    (
        'PST-185',
        'Vino Hakim',
        '5001251004',
        'Fisika',
        '081300000185',
        'TIM-045'
    ),
    (
        'PST-186',
        'Nisa Permana',
        '5003241003',
        'Statistika',
        '081300000186',
        'TIM-046'
    ),
    (
        'PST-187',
        'Bima Lestari',
        '5013231002',
        'Teknik Sipil',
        '081300000187',
        'TIM-046'
    ),
    (
        'PST-188',
        'Bagas Syahputra',
        '5016221002',
        'Teknik Geomatika',
        '081300000188',
        'TIM-047'
    ),
    (
        'PST-189',
        'Citra Saputra',
        '5014241001',
        'Arsitektur',
        '081300000189',
        'TIM-047'
    ),
    (
        'PST-190',
        'Aditya Lestari',
        '5002251003',
        'Matematika',
        '081300000190',
        'TIM-048'
    ),
    (
        'PST-191',
        'Surya Saputra',
        '5031221006',
        'Teknik Perkapalan',
        '081300000191',
        'TIM-048'
    ),
    (
        'PST-192',
        'Naufal Kusuma',
        '5003251003',
        'Statistika',
        '081300000192',
        'TIM-048'
    ),
    (
        'PST-193',
        'Maulana Wijaya',
        '5002251004',
        'Matematika',
        '081300000193',
        'TIM-048'
    ),
    (
        'PST-194',
        'Iqbal Hakim',
        '5001221004',
        'Fisika',
        '081300000194',
        'TIM-048'
    ),
    (
        'PST-195',
        'Wulan Permana',
        '5004221006',
        'Kimia',
        '081300000195',
        'TIM-048'
    ),
    (
        'PST-196',
        'Andika Nugroho',
        '5013241001',
        'Teknik Sipil',
        '081300000196',
        'TIM-048'
    ),
    (
        'PST-197',
        'Dhani Kusuma',
        '5004251003',
        'Kimia',
        '081300000197',
        'TIM-048'
    ),
    (
        'PST-198',
        'Jovan Kusuma',
        '5022221002',
        'Teknik Elektro',
        '081300000198',
        'TIM-048'
    ),
    (
        'PST-199',
        'Daffa Hakim',
        '5024241001',
        'Teknik Komputer',
        '081300000199',
        'TIM-048'
    ),
    (
        'PST-200',
        'Fauzi Permana',
        '5004251004',
        'Kimia',
        '081300000200',
        'TIM-048'
    ),
    (
        'PST-201',
        'Vino Kusuma',
        '5014251004',
        'Arsitektur',
        '081300000201',
        'TIM-049'
    ),
    (
        'PST-202',
        'Andika Pratama',
        '5031221007',
        'Teknik Perkapalan',
        '081300000202',
        'TIM-049'
    ),
    (
        'PST-203',
        'Arif Pratama',
        '5001231007',
        'Fisika',
        '081300000203',
        'TIM-050'
    ),
    (
        'PST-204',
        'Erlangga Ramadhan',
        '5010251002',
        'Teknik Industri',
        '081300000204',
        'TIM-050'
    ),
    (
        'PST-205',
        'Zainal Nugroho',
        '5020251003',
        'Desain Produk',
        '081300000205',
        'TIM-050'
    ),
    (
        'PST-206',
        'Daffa Permana',
        '5022251007',
        'Teknik Elektro',
        '081300000206',
        'TIM-050'
    ),
    (
        'PST-207',
        'Luthfi Syahputra',
        '5024241002',
        'Teknik Komputer',
        '081300000207',
        'TIM-050'
    ),
    (
        'PST-208',
        'Tiara Permana',
        '5022251008',
        'Teknik Elektro',
        '081300000208',
        'TIM-050'
    ),
    (
        'PST-209',
        'Tegar Wijaya',
        '5013251003',
        'Teknik Sipil',
        '081300000209',
        'TIM-050'
    ),
    (
        'PST-210',
        'Fajar Pratama',
        '5015241005',
        'Teknik Lingkungan',
        '081300000210',
        'TIM-050'
    ),
    (
        'PST-211',
        'Wahyu Hakim',
        '5010231003',
        'Teknik Industri',
        '081300000211',
        'TIM-050'
    ),
    (
        'PST-212',
        'Zahra Hakim',
        '5001221005',
        'Fisika',
        '081300000212',
        'TIM-050'
    ),
    (
        'PST-213',
        'Alya Saputra',
        '5026231004',
        'Sistem Informasi',
        '081300000213',
        'TIM-050'
    ),
    (
        'PST-214',
        'Ahmad Lestari',
        '5016251003',
        'Teknik Geomatika',
        '081300000214',
        'TIM-051'
    ),
    (
        'PST-215',
        'Fira Hakim',
        '5003241004',
        'Statistika',
        '081300000215',
        'TIM-051'
    ),
    (
        'PST-216',
        'Farhan Pratama',
        '5002221003',
        'Matematika',
        '081300000216',
        'TIM-051'
    ),
    (
        'PST-217',
        'Omar Lestari',
        '5003251004',
        'Statistika',
        '081300000217',
        'TIM-051'
    ),
    (
        'PST-218',
        'Alya Nugroho',
        '5004241005',
        'Kimia',
        '081300000218',
        'TIM-051'
    ),
    (
        'PST-219',
        'Gilang Ramadhan',
        '5007251001',
        'Teknik Mesin',
        '081300000219',
        'TIM-052'
    ),
    (
        'PST-220',
        'Dhani Hakim',
        '5026241003',
        'Sistem Informasi',
        '081300000220',
        'TIM-052'
    ),
    (
        'PST-221',
        'Aditya Saputra',
        '5007251002',
        'Teknik Mesin',
        '081300000221',
        'TIM-052'
    ),
    (
        'PST-222',
        'Tiara Hakim',
        '5022241004',
        'Teknik Elektro',
        '081300000222',
        'TIM-052'
    ),
    (
        'PST-223',
        'Naufal Saputra',
        '5024231004',
        'Teknik Komputer',
        '081300000223',
        'TIM-052'
    ),
    (
        'PST-224',
        'Gilang Pratama',
        '5002241002',
        'Matematika',
        '081300000224',
        'TIM-052'
    ),
    (
        'PST-225',
        'Fira Nugroho',
        '5005231004',
        'Biologi',
        '081300000225',
        'TIM-053'
    ),
    (
        'PST-226',
        'Dimas Ramadhan',
        '5016231004',
        'Teknik Geomatika',
        '081300000226',
        'TIM-053'
    ),
    (
        'PST-227',
        'Irfan Ramadhan',
        '5008231002',
        'Teknik Kimia',
        '081300000227',
        'TIM-053'
    ),
    (
        'PST-228',
        'Qomar Pratama',
        '5024251004',
        'Teknik Komputer',
        '081300000228',
        'TIM-053'
    ),
    (
        'PST-229',
        'Arif Permana',
        '5015221006',
        'Teknik Lingkungan',
        '081300000229',
        'TIM-053'
    ),
    (
        'PST-230',
        'Bayu Ramadhan',
        '5013241002',
        'Teknik Sipil',
        '081300000230',
        'TIM-053'
    ),
    (
        'PST-231',
        'Alya Lestari',
        '5005241003',
        'Biologi',
        '081300000231',
        'TIM-054'
    ),
    (
        'PST-232',
        'Fira Lestari',
        '5007241005',
        'Teknik Mesin',
        '081300000232',
        'TIM-055'
    ),
    (
        'PST-233',
        'Erlangga Saputra',
        '5008231003',
        'Teknik Kimia',
        '081300000233',
        'TIM-055'
    ),
    (
        'PST-234',
        'Nisa Wijaya',
        '5007241006',
        'Teknik Mesin',
        '081300000234',
        'TIM-055'
    ),
    (
        'PST-235',
        'Irfan Wijaya',
        '5013241003',
        'Teknik Sipil',
        '081300000235',
        'TIM-055'
    ),
    (
        'PST-236',
        'Taufik Ramadhan',
        '5025251004',
        'Teknik Informatika',
        '081300000236',
        'TIM-055'
    ),
    (
        'PST-237',
        'Adit Nugroho',
        '5011231001',
        'Teknik Material',
        '081300000237',
        'TIM-055'
    ),
    (
        'PST-238',
        'Rara Wijaya',
        '5014251005',
        'Arsitektur',
        '081300000238',
        'TIM-056'
    ),
    (
        'PST-239',
        'Galih Kusuma',
        '5011251003',
        'Teknik Material',
        '081300000239',
        'TIM-056'
    ),
    (
        'PST-240',
        'Salma Permana',
        '5032241002',
        'Teknik Kelautan',
        '081300000240',
        'TIM-057'
    ),
    (
        'PST-241',
        'Kirana Wijaya',
        '5003251005',
        'Statistika',
        '081300000241',
        'TIM-057'
    ),
    (
        'PST-242',
        'Salma Kusuma',
        '5025221003',
        'Teknik Informatika',
        '081300000242',
        'TIM-057'
    ),
    (
        'PST-243',
        'Bayu Lestari',
        '5001231008',
        'Fisika',
        '081300000243',
        'TIM-057'
    ),
    (
        'PST-244',
        'Ilham Wijaya',
        '5026231005',
        'Sistem Informasi',
        '081300000244',
        'TIM-057'
    ),
    (
        'PST-245',
        'Rara Pratama',
        '5015251002',
        'Teknik Lingkungan',
        '081300000245',
        'TIM-057'
    ),
    (
        'PST-246',
        'Candra Hakim',
        '5015231005',
        'Teknik Lingkungan',
        '081300000246',
        'TIM-057'
    ),
    (
        'PST-247',
        'Qomar Hakim',
        '5008231004',
        'Teknik Kimia',
        '081300000247',
        'TIM-057'
    ),
    (
        'PST-248',
        'Galih Saputra',
        '5025221004',
        'Teknik Informatika',
        '081300000248',
        'TIM-057'
    ),
    (
        'PST-249',
        'Salma Ramadhan',
        '5007221005',
        'Teknik Mesin',
        '081300000249',
        'TIM-057'
    ),
    (
        'PST-250',
        'Luthfi Permana',
        '5001221006',
        'Fisika',
        '081300000250',
        'TIM-057'
    ),
    (
        'PST-251',
        'Fauzi Wijaya',
        '5026251004',
        'Sistem Informasi',
        '081300000251',
        'TIM-058'
    ),
    (
        'PST-252',
        'Bintang Kusuma',
        '5001251005',
        'Fisika',
        '081300000252',
        'TIM-058'
    ),
    (
        'PST-253',
        'Rangga Lestari',
        '5013241004',
        'Teknik Sipil',
        '081300000253',
        'TIM-058'
    ),
    (
        'PST-254',
        'Bima Hakim',
        '5011221003',
        'Teknik Material',
        '081300000254',
        'TIM-058'
    ),
    (
        'PST-255',
        'Farhan Hakim',
        '5008231005',
        'Teknik Kimia',
        '081300000255',
        'TIM-058'
    ),
    (
        'PST-256',
        'Kirana Ramadhan',
        '5010241004',
        'Teknik Industri',
        '081300000256',
        'TIM-059'
    ),
    (
        'PST-257',
        'Reza Kusuma',
        '5014221003',
        'Arsitektur',
        '081300000257',
        'TIM-059'
    ),
    (
        'PST-258',
        'Zahra Wijaya',
        '5020241003',
        'Desain Produk',
        '081300000258',
        'TIM-059'
    ),
    (
        'PST-259',
        'Tegar Nugroho',
        '5004251005',
        'Kimia',
        '081300000259',
        'TIM-059'
    ),
    (
        'PST-260',
        'Arif Hakim',
        '5008221003',
        'Teknik Kimia',
        '081300000260',
        'TIM-059'
    ),
    (
        'PST-261',
        'Iqbal Wijaya',
        '5001231009',
        'Fisika',
        '081300000261',
        'TIM-060'
    ),
    (
        'PST-262',
        'Taufik Permana',
        '5007251003',
        'Teknik Mesin',
        '081300000262',
        'TIM-060'
    ),
    (
        'PST-263',
        'Ahmad Wijaya',
        '5010231004',
        'Teknik Industri',
        '081300000263',
        'TIM-061'
    ),
    (
        'PST-264',
        'Erlangga Nugroho',
        '5001221007',
        'Fisika',
        '081300000264',
        'TIM-061'
    ),
    (
        'PST-265',
        'Bayu Pratama',
        '5025231004',
        'Teknik Informatika',
        '081300000265',
        'TIM-062'
    ),
    (
        'PST-266',
        'Iqbal Permana',
        '5004251006',
        'Kimia',
        '081300000266',
        'TIM-062'
    ),
    (
        'PST-267',
        'Jovan Syahputra',
        '5024221003',
        'Teknik Komputer',
        '081300000267',
        'TIM-062'
    ),
    (
        'PST-268',
        'Hani Nugroho',
        '5007251004',
        'Teknik Mesin',
        '081300000268',
        'TIM-062'
    ),
    (
        'PST-269',
        'Indah Hakim',
        '5004221007',
        'Kimia',
        '081300000269',
        'TIM-062'
    ),
    (
        'PST-270',
        'Yoga Lestari',
        '5014251006',
        'Arsitektur',
        '081300000270',
        'TIM-063'
    ),
    (
        'PST-271',
        'Adit Kusuma',
        '5026221004',
        'Sistem Informasi',
        '081300000271',
        'TIM-063'
    ),
    (
        'PST-272',
        'Luthfi Wijaya',
        '5024251005',
        'Teknik Komputer',
        '081300000272',
        'TIM-064'
    ),
    (
        'PST-273',
        'Omar Wijaya',
        '5005251002',
        'Biologi',
        '081300000273',
        'TIM-064'
    ),
    (
        'PST-274',
        'Rara Nugroho',
        '5015241006',
        'Teknik Lingkungan',
        '081300000274',
        'TIM-065'
    ),
    (
        'PST-275',
        'Andika Wijaya',
        '5001221008',
        'Fisika',
        '081300000275',
        'TIM-066'
    ),
    (
        'PST-276',
        'Bayu Wijaya',
        '5008231006',
        'Teknik Kimia',
        '081300000276',
        'TIM-066'
    ),
    (
        'PST-277',
        'Tiara Lestari',
        '5008221004',
        'Teknik Kimia',
        '081300000277',
        'TIM-066'
    ),
    (
        'PST-278',
        'Wahyu Wijaya',
        '5022231004',
        'Teknik Elektro',
        '081300000278',
        'TIM-066'
    ),
    (
        'PST-279',
        'Vino Lestari',
        '5008221005',
        'Teknik Kimia',
        '081300000279',
        'TIM-066'
    ),
    (
        'PST-280',
        'Zainal Syahputra',
        '5025231005',
        'Teknik Informatika',
        '081300000280',
        'TIM-067'
    ),
    (
        'PST-281',
        'Rara Kusuma',
        '5014231003',
        'Arsitektur',
        '081300000281',
        'TIM-067'
    ),
    (
        'PST-282',
        'Reza Saputra',
        '5013241005',
        'Teknik Sipil',
        '081300000282',
        'TIM-068'
    ),
    (
        'PST-283',
        'Bintang Syahputra',
        '5022251009',
        'Teknik Elektro',
        '081300000283',
        'TIM-069'
    ),
    (
        'PST-284',
        'Dhani Pratama',
        '5001231010',
        'Fisika',
        '081300000284',
        'TIM-069'
    ),
    (
        'PST-285',
        'Maulana Hakim',
        '5025221005',
        'Teknik Informatika',
        '081300000285',
        'TIM-069'
    ),
    (
        'PST-286',
        'Zainal Hakim',
        '5008221006',
        'Teknik Kimia',
        '081300000286',
        'TIM-069'
    ),
    (
        'PST-287',
        'Galih Ramadhan',
        '5031241003',
        'Teknik Perkapalan',
        '081300000287',
        'TIM-069'
    ),
    (
        'PST-288',
        'Hani Lestari',
        '5010251003',
        'Teknik Industri',
        '081300000288',
        'TIM-069'
    ),
    (
        'PST-289',
        'Rafi Wijaya',
        '5013241006',
        'Teknik Sipil',
        '081300000289',
        'TIM-070'
    ),
    (
        'PST-290',
        'Hani Pratama',
        '5003231002',
        'Statistika',
        '081300000290',
        'TIM-070'
    ),
    (
        'PST-291',
        'Hafiz Lestari',
        '5011251004',
        'Teknik Material',
        '081300000291',
        'TIM-070'
    ),
    (
        'PST-292',
        'Aditya Permana',
        '5022221003',
        'Teknik Elektro',
        '081300000292',
        'TIM-070'
    ),
    (
        'PST-293',
        'Fikri Lestari',
        '5007241007',
        'Teknik Mesin',
        '081300000293',
        'TIM-070'
    ),
    (
        'PST-294',
        'Citra Kusuma',
        '5011251005',
        'Teknik Material',
        '081300000294',
        'TIM-070'
    ),
    (
        'PST-295',
        'Dhani Wijaya',
        '5016251004',
        'Teknik Geomatika',
        '081300000295',
        'TIM-071'
    ),
    (
        'PST-296',
        'Hani Kusuma',
        '5022231005',
        'Teknik Elektro',
        '081300000296',
        'TIM-071'
    ),
    (
        'PST-297',
        'Citra Permana',
        '5031251002',
        'Teknik Perkapalan',
        '081300000297',
        'TIM-071'
    ),
    (
        'PST-298',
        'Fira Kusuma',
        '5002241003',
        'Matematika',
        '081300000298',
        'TIM-071'
    ),
    (
        'PST-299',
        'Krisna Kusuma',
        '5011241008',
        'Teknik Material',
        '081300000299',
        'TIM-071'
    ),
    (
        'PST-300',
        'Zainal Wijaya',
        '5022241005',
        'Teknik Elektro',
        '081300000300',
        'TIM-072'
    ),
    (
        'PST-301',
        'Salma Pratama',
        '5001231011',
        'Fisika',
        '081300000301',
        'TIM-072'
    ),
    (
        'PST-302',
        'Fira Saputra',
        '5014231004',
        'Arsitektur',
        '081300000302',
        'TIM-073'
    ),
    (
        'PST-303',
        'Rizal Syahputra',
        '5013241007',
        'Teknik Sipil',
        '081300000303',
        'TIM-073'
    ),
    (
        'PST-304',
        'Kirana Kusuma',
        '5010221002',
        'Teknik Industri',
        '081300000304',
        'TIM-074'
    ),
    (
        'PST-305',
        'Bunga Kusuma',
        '5010251004',
        'Teknik Industri',
        '081300000305',
        'TIM-074'
    ),
    (
        'PST-306',
        'Hafiz Nugroho',
        '5008251003',
        'Teknik Kimia',
        '081300000306',
        'TIM-075'
    ),
    (
        'PST-307',
        'Vino Saputra',
        '5013251004',
        'Teknik Sipil',
        '081300000307',
        'TIM-075'
    ),
    (
        'PST-308',
        'Rizal Hakim',
        '5001241002',
        'Fisika',
        '081300000308',
        'TIM-075'
    ),
    (
        'PST-309',
        'Adit Hakim',
        '5008251004',
        'Teknik Kimia',
        '081300000309',
        'TIM-075'
    ),
    (
        'PST-310',
        'Candra Syahputra',
        '5031241004',
        'Teknik Perkapalan',
        '081300000310',
        'TIM-075'
    ),
    (
        'PST-311',
        'Dewi Syahputra',
        '5031251003',
        'Teknik Perkapalan',
        '081300000311',
        'TIM-076'
    ),
    (
        'PST-312',
        'Arif Ramadhan',
        '5025221006',
        'Teknik Informatika',
        '081300000312',
        'TIM-077'
    ),
    (
        'PST-313',
        'Dewi Wijaya',
        '5025251005',
        'Teknik Informatika',
        '081300000313',
        'TIM-077'
    ),
    (
        'PST-314',
        'Indah Ramadhan',
        '5025241002',
        'Teknik Informatika',
        '081300000314',
        'TIM-078'
    ),
    (
        'PST-315',
        'Galih Lestari',
        '5015221007',
        'Teknik Lingkungan',
        '081300000315',
        'TIM-078'
    ),
    (
        'PST-316',
        'Wahyu Lestari',
        '5025251006',
        'Teknik Informatika',
        '081300000316',
        'TIM-078'
    ),
    (
        'PST-317',
        'Wulan Saputra',
        '5024221004',
        'Teknik Komputer',
        '081300000317',
        'TIM-078'
    ),
    (
        'PST-318',
        'Dewi Saputra',
        '5013221001',
        'Teknik Sipil',
        '081300000318',
        'TIM-078'
    ),
    (
        'PST-319',
        'Citra Pratama',
        '5016221003',
        'Teknik Geomatika',
        '081300000319',
        'TIM-079'
    ),
    (
        'PST-320',
        'Vino Wijaya',
        '5001241003',
        'Fisika',
        '081300000320',
        'TIM-079'
    ),
    (
        'PST-321',
        'Arif Kusuma',
        '5008241001',
        'Teknik Kimia',
        '081300000321',
        'TIM-080'
    ),
    (
        'PST-322',
        'Bayu Kusuma',
        '5032241003',
        'Teknik Kelautan',
        '081300000322',
        'TIM-080'
    ),
    (
        'PST-323',
        'Ilham Lestari',
        '5022221004',
        'Teknik Elektro',
        '081300000323',
        'TIM-081'
    ),
    (
        'PST-324',
        'Bunga Ramadhan',
        '5026231006',
        'Sistem Informasi',
        '081300000324',
        'TIM-082'
    ),
    (
        'PST-325',
        'Gilang Kusuma',
        '5005221003',
        'Biologi',
        '081300000325',
        'TIM-082'
    ),
    (
        'PST-326',
        'Bagas Kusuma',
        '5003231003',
        'Statistika',
        '081300000326',
        'TIM-083'
    ),
    (
        'PST-327',
        'Bayu Hakim',
        '5005241004',
        'Biologi',
        '081300000327',
        'TIM-083'
    ),
    (
        'PST-328',
        'Dhani Saputra',
        '5013251005',
        'Teknik Sipil',
        '081300000328',
        'TIM-083'
    ),
    (
        'PST-329',
        'Zahra Ramadhan',
        '5001221009',
        'Fisika',
        '081300000329',
        'TIM-083'
    ),
    (
        'PST-330',
        'Fikri Wijaya',
        '5016231005',
        'Teknik Geomatika',
        '081300000330',
        'TIM-083'
    ),
    (
        'PST-331',
        'Salma Syahputra',
        '5001251006',
        'Fisika',
        '081300000331',
        'TIM-083'
    ),
    (
        'PST-332',
        'Bagas Lestari',
        '5003221003',
        'Statistika',
        '081300000332',
        'TIM-084'
    ),
    (
        'PST-333',
        'Tiara Ramadhan',
        '5020221004',
        'Desain Produk',
        '081300000333',
        'TIM-084'
    ),
    (
        'PST-334',
        'Qomar Wijaya',
        '5020251004',
        'Desain Produk',
        '081300000334',
        'TIM-085'
    ),
    (
        'PST-335',
        'Bayu Saputra',
        '5005231005',
        'Biologi',
        '081300000335',
        'TIM-085'
    ),
    (
        'PST-336',
        'Salma Wijaya',
        '5024221005',
        'Teknik Komputer',
        '081300000336',
        'TIM-086'
    ),
    (
        'PST-337',
        'Maulana Nugroho',
        '5016251005',
        'Teknik Geomatika',
        '081300000337',
        'TIM-086'
    ),
    (
        'PST-338',
        'Nisa Hakim',
        '5025251007',
        'Teknik Informatika',
        '081300000338',
        'TIM-086'
    ),
    (
        'PST-339',
        'Rangga Ramadhan',
        '5026221005',
        'Sistem Informasi',
        '081300000339',
        'TIM-086'
    ),
    (
        'PST-340',
        'Taufik Pratama',
        '5008241002',
        'Teknik Kimia',
        '081300000340',
        'TIM-086'
    ),
    (
        'PST-341',
        'Ilham Ramadhan',
        '5004241006',
        'Kimia',
        '081300000341',
        'TIM-086'
    ),
    (
        'PST-342',
        'Ilham Kusuma',
        '5007231006',
        'Teknik Mesin',
        '081300000342',
        'TIM-086'
    ),
    (
        'PST-343',
        'Wulan Syahputra',
        '5013251006',
        'Teknik Sipil',
        '081300000343',
        'TIM-086'
    ),
    (
        'PST-344',
        'Umar Wijaya',
        '5005221004',
        'Biologi',
        '081300000344',
        'TIM-086'
    ),
    (
        'PST-345',
        'Krisna Hakim',
        '5024251006',
        'Teknik Komputer',
        '081300000345',
        'TIM-086'
    ),
    (
        'PST-346',
        'Yoga Saputra',
        '5015251003',
        'Teknik Lingkungan',
        '081300000346',
        'TIM-086'
    ),
    (
        'PST-347',
        'Iqbal Nugroho',
        '5004221008',
        'Kimia',
        '081300000347',
        'TIM-087'
    ),
    (
        'PST-348',
        'Maulana Permana',
        '5016221004',
        'Teknik Geomatika',
        '081300000348',
        'TIM-087'
    ),
    (
        'PST-349',
        'Kevin Saputra',
        '5004251007',
        'Kimia',
        '081300000349',
        'TIM-088'
    ),
    (
        'PST-350',
        'Hafiz Permana',
        '5026241004',
        'Sistem Informasi',
        '081300000350',
        'TIM-088'
    ),
    (
        'PST-351',
        'Hani Saputra',
        '5024231005',
        'Teknik Komputer',
        '081300000351',
        'TIM-088'
    ),
    (
        'PST-352',
        'Farhan Kusuma',
        '5026241005',
        'Sistem Informasi',
        '081300000352',
        'TIM-088'
    ),
    (
        'PST-353',
        'Salma Hakim',
        '5002241004',
        'Matematika',
        '081300000353',
        'TIM-088'
    ),
    (
        'PST-354',
        'Gilang Saputra',
        '5014221004',
        'Arsitektur',
        '081300000354',
        'TIM-089'
    ),
    (
        'PST-355',
        'Kevin Pratama',
        '5026251005',
        'Sistem Informasi',
        '081300000355',
        'TIM-089'
    ),
    (
        'PST-356',
        'Zahra Lestari',
        '5032221005',
        'Teknik Kelautan',
        '081300000356',
        'TIM-090'
    ),
    (
        'PST-357',
        'Hafiz Kusuma',
        '5025251008',
        'Teknik Informatika',
        '081300000357',
        'TIM-090'
    ),
    (
        'PST-358',
        'Adit Saputra',
        '5020221005',
        'Desain Produk',
        '081300000358',
        'TIM-091'
    ),
    (
        'PST-359',
        'Arif Nugroho',
        '5025221007',
        'Teknik Informatika',
        '081300000359',
        'TIM-091'
    ),
    (
        'PST-360',
        'Andika Lestari',
        '5022231006',
        'Teknik Elektro',
        '081300000360',
        'TIM-091'
    ),
    (
        'PST-361',
        'Aditya Pratama',
        '5026241006',
        'Sistem Informasi',
        '081300000361',
        'TIM-091'
    ),
    (
        'PST-362',
        'Iqbal Kusuma',
        '5022221005',
        'Teknik Elektro',
        '081300000362',
        'TIM-091'
    ),
    (
        'PST-363',
        'Raka Permana',
        '5016221005',
        'Teknik Geomatika',
        '081300000363',
        'TIM-091'
    ),
    (
        'PST-364',
        'Zainal Pratama',
        '5007221006',
        'Teknik Mesin',
        '081300000364',
        'TIM-091'
    ),
    (
        'PST-365',
        'Arif Saputra',
        '5003251006',
        'Statistika',
        '081300000365',
        'TIM-091'
    ),
    (
        'PST-366',
        'Farhan Nugroho',
        '5007241008',
        'Teknik Mesin',
        '081300000366',
        'TIM-091'
    ),
    (
        'PST-367',
        'Rafi Permana',
        '5004231002',
        'Kimia',
        '081300000367',
        'TIM-091'
    ),
    (
        'PST-368',
        'Tegar Syahputra',
        '5004231003',
        'Kimia',
        '081300000368',
        'TIM-091'
    ),
    (
        'PST-369',
        'Ilham Syahputra',
        '5007241009',
        'Teknik Mesin',
        '081300000369',
        'TIM-092'
    ),
    (
        'PST-370',
        'Taufik Kusuma',
        '5001251007',
        'Fisika',
        '081300000370',
        'TIM-092'
    ),
    (
        'PST-371',
        'Yoga Pratama',
        '5022251010',
        'Teknik Elektro',
        '081300000371',
        'TIM-092'
    ),
    (
        'PST-372',
        'Dimas Hakim',
        '5025231006',
        'Teknik Informatika',
        '081300000372',
        'TIM-092'
    ),
    (
        'PST-373',
        'Bunga Nugroho',
        '5026231007',
        'Sistem Informasi',
        '081300000373',
        'TIM-092'
    ),
    (
        'PST-374',
        'Omar Permana',
        '5025251009',
        'Teknik Informatika',
        '081300000374',
        'TIM-092'
    ),
    (
        'PST-375',
        'Gilang Lestari',
        '5020231006',
        'Desain Produk',
        '081300000375',
        'TIM-093'
    ),
    (
        'PST-376',
        'Qomar Syahputra',
        '5013241008',
        'Teknik Sipil',
        '081300000376',
        'TIM-093'
    ),
    (
        'PST-377',
        'Indah Wijaya',
        '5007221007',
        'Teknik Mesin',
        '081300000377',
        'TIM-094'
    ),
    (
        'PST-378',
        'Umar Nugroho',
        '5007241010',
        'Teknik Mesin',
        '081300000378',
        'TIM-094'
    ),
    (
        'PST-379',
        'Fikri Permana',
        '5003241005',
        'Statistika',
        '081300000379',
        'TIM-095'
    ),
    (
        'PST-380',
        'Irfan Permana',
        '5015221008',
        'Teknik Lingkungan',
        '081300000380',
        'TIM-095'
    ),
    (
        'PST-381',
        'Dewi Hakim',
        '5016231006',
        'Teknik Geomatika',
        '081300000381',
        'TIM-096'
    ),
    (
        'PST-382',
        'Candra Nugroho',
        '5022251011',
        'Teknik Elektro',
        '081300000382',
        'TIM-097'
    ),
    (
        'PST-383',
        'Dhani Permana',
        '5032221006',
        'Teknik Kelautan',
        '081300000383',
        'TIM-097'
    ),
    (
        'PST-384',
        'Fikri Saputra',
        '5026241007',
        'Sistem Informasi',
        '081300000384',
        'TIM-097'
    ),
    (
        'PST-385',
        'Yusuf Permana',
        '5001241004',
        'Fisika',
        '081300000385',
        'TIM-097'
    ),
    (
        'PST-386',
        'Indah Kusuma',
        '5008221007',
        'Teknik Kimia',
        '081300000386',
        'TIM-097'
    ),
    (
        'PST-387',
        'Arif Syahputra',
        '5015241007',
        'Teknik Lingkungan',
        '081300000387',
        'TIM-097'
    ),
    (
        'PST-388',
        'Aditya Syahputra',
        '5016241001',
        'Teknik Geomatika',
        '081300000388',
        'TIM-097'
    ),
    (
        'PST-389',
        'Candra Saputra',
        '5004221009',
        'Kimia',
        '081300000389',
        'TIM-097'
    ),
    (
        'PST-390',
        'Alya Wijaya',
        '5020241004',
        'Desain Produk',
        '081300000390',
        'TIM-097'
    ),
    (
        'PST-391',
        'Maulana Lestari',
        '5008221008',
        'Teknik Kimia',
        '081300000391',
        'TIM-097'
    ),
    (
        'PST-392',
        'Yoga Wijaya',
        '5026231008',
        'Sistem Informasi',
        '081300000392',
        'TIM-097'
    ),
    (
        'PST-393',
        'Dewi Nugroho',
        '5007221008',
        'Teknik Mesin',
        '081300000393',
        'TIM-098'
    ),
    (
        'PST-394',
        'Bunga Wijaya',
        '5014241002',
        'Arsitektur',
        '081300000394',
        'TIM-098'
    ),
    (
        'PST-395',
        'Dimas Kusuma',
        '5026221006',
        'Sistem Informasi',
        '081300000395',
        'TIM-099'
    ),
    (
        'PST-396',
        'Fikri Syahputra',
        '5010221003',
        'Teknik Industri',
        '081300000396',
        'TIM-099'
    ),
    (
        'PST-397',
        'Fauzi Hakim',
        '5022251012',
        'Teknik Elektro',
        '081300000397',
        'TIM-100'
    ),
    (
        'PST-398',
        'Omar Pratama',
        '5011251006',
        'Teknik Material',
        '081300000398',
        'TIM-100'
    ),
    (
        'PST-399',
        'Reza Hakim',
        '5010231005',
        'Teknik Industri',
        '081300000399',
        'TIM-100'
    ),
    (
        'PST-400',
        'Ahmad Ramadhan',
        '5005241005',
        'Biologi',
        '081300000400',
        'TIM-100'
    ),
    (
        'PST-401',
        'Dhani Nugroho',
        '5031251004',
        'Teknik Perkapalan',
        '081300000401',
        'TIM-100'
    );

INSERT INTO
    jadwal_kompetisi (
        id,
        waktu_mulai,
        waktu_akhir,
        lokasi,
        nama_tim_1,
        nama_tim_2
    )
VALUES (
        'JDW-001',
        '2026-10-21 08:00:00',
        '2026-10-21 09:45:00',
        'Lapangan Sepak Bola ITS',
        'Dynamo Squad 050',
        'Golden Eagle 086'
    ),
    (
        'JDW-002',
        '2026-10-21 08:00:00',
        '2026-10-21 09:45:00',
        'Stadion ITS Sukolilo',
        'Rajawali FC 003',
        'Sky Hunters 091'
    ),
    (
        'JDW-003',
        '2026-10-22 08:00:00',
        '2026-10-22 09:00:00',
        'Lapangan Futsal ITS',
        'Cyber Warriors 071',
        'Rajawali FC 078'
    ),
    (
        'JDW-004',
        '2026-10-22 08:00:00',
        '2026-10-22 09:45:00',
        'Lapangan Sepak Bola ITS',
        'Dynamo Squad 050',
        'Infinity Team 097'
    ),
    (
        'JDW-005',
        '2026-10-22 08:00:00',
        '2026-10-22 09:30:00',
        'Lapangan Voli ITS',
        'Garuda Muda 001',
        'Blue Falcon 008'
    ),
    (
        'JDW-006',
        '2026-10-22 08:00:00',
        '2026-10-22 09:45:00',
        'Stadion ITS Sukolilo',
        'Rajawali FC 003',
        'Sky Hunters 016'
    ),
    (
        'JDW-007',
        '2026-10-22 10:00:00',
        '2026-10-22 11:30:00',
        'Lapangan Voli ITS',
        'Red Dragon 034',
        'Golden Eagle 036'
    ),
    (
        'JDW-008',
        '2026-10-23 08:00:00',
        '2026-10-23 08:45:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Titan Warriors 007',
        'Black Panther 085'
    ),
    (
        'JDW-009',
        '2026-10-23 08:00:00',
        '2026-10-23 09:00:00',
        'Lapangan Futsal ITS',
        'Cyber Warriors 071',
        'Aero Squad 020'
    ),
    (
        'JDW-010',
        '2026-10-23 08:00:00',
        '2026-10-23 09:15:00',
        'Lapangan Tenis ITS',
        'Red Dragon 009',
        'Dark Knights 018'
    ),
    (
        'JDW-011',
        '2026-10-23 08:00:00',
        '2026-10-23 09:30:00',
        'Lapangan Voli ITS',
        'Iron Wolves 037',
        'Garuda Muda 001'
    ),
    (
        'JDW-012',
        '2026-10-23 08:00:00',
        '2026-10-23 09:45:00',
        'Stadion ITS Sukolilo',
        'Sky Hunters 091',
        'Infinity Team 097'
    ),
    (
        'JDW-013',
        '2026-10-23 10:00:00',
        '2026-10-23 10:45:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Infinity Team 022',
        'Dark Knights 043'
    ),
    (
        'JDW-014',
        '2026-10-23 10:00:00',
        '2026-10-23 11:15:00',
        'Lapangan Tenis ITS',
        'Sky Hunters 041',
        'Silver Hawks 063'
    ),
    (
        'JDW-015',
        '2026-10-23 10:00:00',
        '2026-10-23 11:30:00',
        'Lapangan Voli ITS',
        'Elang Perkasa 052',
        'Rajawali FC 053'
    ),
    (
        'JDW-016',
        '2026-10-24 08:00:00',
        '2026-10-24 09:00:00',
        'Gedung Olahraga ITS',
        'Phoenix United 080',
        'Omega Force 099'
    ),
    (
        'JDW-017',
        '2026-10-24 08:00:00',
        '2026-10-24 08:45:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Wild Tigers 019',
        'Golden Eagle 061'
    ),
    (
        'JDW-018',
        '2026-10-24 08:00:00',
        '2026-10-24 09:00:00',
        'Lapangan Futsal ITS',
        'Black Panther 035',
        'Night Riders 015'
    ),
    (
        'JDW-019',
        '2026-10-24 08:00:00',
        '2026-10-24 09:45:00',
        'Lapangan Sepak Bola ITS',
        'Sky Hunters 091',
        'Night Riders 040'
    ),
    (
        'JDW-020',
        '2026-10-24 08:00:00',
        '2026-10-24 09:15:00',
        'Lapangan Tenis ITS',
        'Infinity Team 072',
        'Red Dragon 009'
    ),
    (
        'JDW-021',
        '2026-10-24 08:00:00',
        '2026-10-24 09:30:00',
        'Lapangan Voli ITS',
        'Blue Falcon 008',
        'Phoenix United 055'
    ),
    (
        'JDW-022',
        '2026-10-24 10:00:00',
        '2026-10-24 11:00:00',
        'Gedung Olahraga ITS',
        'Phoenix United 030',
        'Storm Breakers 089'
    ),
    (
        'JDW-023',
        '2026-10-24 10:00:00',
        '2026-10-24 10:45:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Elang Perkasa 002',
        'Rajawali FC 028'
    ),
    (
        'JDW-024',
        '2026-10-24 10:00:00',
        '2026-10-24 11:00:00',
        'Lapangan Futsal ITS',
        'Thunder Squad 031',
        'Blue Falcon 058'
    ),
    (
        'JDW-025',
        '2026-10-24 10:00:00',
        '2026-10-24 11:15:00',
        'Lapangan Tenis ITS',
        'Omega Force 074',
        'Dark Knights 093'
    ),
    (
        'JDW-026',
        '2026-10-24 10:00:00',
        '2026-10-24 11:30:00',
        'Lapangan Voli ITS',
        'Wild Tigers 069',
        'Aero Squad 070'
    ),
    (
        'JDW-027',
        '2026-10-25 08:00:00',
        '2026-10-25 09:00:00',
        'Gedung Olahraga ITS',
        'Fire Blazers 042',
        'Phoenix United 005'
    ),
    (
        'JDW-028',
        '2026-10-25 08:00:00',
        '2026-10-25 09:30:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Garuda Muda 076',
        'Night Riders 065'
    ),
    (
        'JDW-029',
        '2026-10-25 08:00:00',
        '2026-10-25 09:00:00',
        'Lapangan Futsal ITS',
        'Sky Hunters 066',
        'Night Riders 015'
    ),
    (
        'JDW-030',
        '2026-10-25 10:00:00',
        '2026-10-25 11:00:00',
        'Gedung Olahraga ITS',
        'Night Riders 090',
        'Fire Blazers 017'
    ),
    (
        'JDW-031',
        '2026-10-25 10:00:00',
        '2026-10-25 11:30:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Storm Breakers 014',
        'Dark Knights 068'
    ),
    (
        'JDW-032',
        '2026-10-25 10:00:00',
        '2026-10-25 11:00:00',
        'Lapangan Futsal ITS',
        'Titan Warriors 032',
        'Elang Perkasa 027'
    ),
    (
        'JDW-033',
        '2026-10-26 08:00:00',
        '2026-10-26 09:00:00',
        'Gedung Olahraga ITS',
        'Fire Blazers 017',
        'Elang Perkasa 077'
    ),
    (
        'JDW-034',
        '2026-10-26 08:00:00',
        '2026-10-26 09:30:00',
        'Gedung Pusat Kegiatan Mahasiswa ITS',
        'Cyber Warriors 096',
        'Thunder Squad 081'
    ),
    (
        'JDW-035',
        '2026-10-26 08:00:00',
        '2026-10-26 09:00:00',
        'Lapangan Futsal ITS',
        'Storm Breakers 039',
        'Black Panther 035'
    ),
    (
        'JDW-036',
        '2026-10-27 08:00:00',
        '2026-10-27 09:00:00',
        'Lapangan Futsal ITS',
        'Garuda Muda 051',
        'Black Panther 035'
    );

INSERT INTO
    panitia (
        id,
        nama,
        nrp,
        no_telepon,
        divisi,
        jadwal_kompetisi_id
    )
VALUES (
        'PAN-001',
        'Abdul Rahman',
        '5025242001',
        '081200000001',
        'Data Center',
        NULL
    ),
    (
        'PAN-002',
        'Bella Putri',
        '5025242002',
        '081200000002',
        'Data Center',
        NULL
    ),
    (
        'PAN-003',
        'Cahyo Prasetyo',
        '5025242003',
        '081200000003',
        'Data Center',
        NULL
    ),
    (
        'PAN-004',
        'Dinda Amelia',
        '5025242004',
        '081200000004',
        'Data Center',
        NULL
    ),
    (
        'PAN-005',
        'Evan Maulidi',
        '5025242005',
        '081200000005',
        'Data Center',
        NULL
    ),
    (
        'PAN-006',
        'Fitri Handayani',
        '5025242006',
        '081200000006',
        'Data Center',
        NULL
    ),
    (
        'PAN-007',
        'Galuh Nugraha',
        '5025242007',
        '081200000007',
        'Data Center',
        NULL
    ),
    (
        'PAN-008',
        'Hana Safitri',
        '5025242008',
        '081200000008',
        'Data Center',
        NULL
    ),
    (
        'PAN-009',
        'Imam Fauzan',
        '5025242009',
        '081200000009',
        'Data Center',
        NULL
    ),
    (
        'PAN-010',
        'Jessica Natalia',
        '5025242010',
        '081200000010',
        'Data Center',
        NULL
    ),
    (
        'PAN-011',
        'Kemal Pasha',
        '5025242011',
        '081200000011',
        'Acara',
        'JDW-001'
    ),
    (
        'PAN-012',
        'Laila Zahwa',
        '5025242012',
        '081200000012',
        'Acara',
        'JDW-004'
    ),
    (
        'PAN-013',
        'Muhammad Farid',
        '5025242013',
        '081200000013',
        'Acara',
        'JDW-003'
    ),
    (
        'PAN-014',
        'Nadia Rahma',
        '5025242014',
        '081200000014',
        'Acara',
        'JDW-009'
    ),
    (
        'PAN-015',
        'Oki Firmansyah',
        '5025242015',
        '081200000015',
        'Acara',
        'JDW-005'
    ),
    (
        'PAN-016',
        'Putri Maharani',
        '5025242016',
        '081200000016',
        'Acara',
        'JDW-005'
    ),
    (
        'PAN-017',
        'Qori Ananda',
        '5025242017',
        '081200000017',
        'Perlengkapan',
        'JDW-002'
    ),
    (
        'PAN-018',
        'Rizal Hidayat',
        '5025242018',
        '081200000018',
        'Perlengkapan',
        'JDW-006'
    ),
    (
        'PAN-019',
        'Siti Aisyah',
        '5025242019',
        '081200000019',
        'Perlengkapan',
        'JDW-007'
    ),
    (
        'PAN-020',
        'Taufan Akbar',
        '5025242020',
        '081200000020',
        'Perlengkapan',
        'JDW-008'
    ),
    (
        'PAN-021',
        'Umi Kalsum',
        '5025242021',
        '081200000021',
        'Perlengkapan',
        'JDW-010'
    ),
    (
        'PAN-022',
        'Vicky Prasetya',
        '5025242022',
        '081200000022',
        'Perlengkapan',
        'JDW-011'
    ),
    (
        'PAN-023',
        'Winda Oktavia',
        '5025242023',
        '081200000023',
        'Keamanan',
        'JDW-012'
    ),
    (
        'PAN-024',
        'Xaverius Putra',
        '5025242024',
        '081200000024',
        'Keamanan',
        'JDW-013'
    ),
    (
        'PAN-025',
        'Yogi Setiadi',
        '5025242025',
        '081200000025',
        'Keamanan',
        'JDW-014'
    ),
    (
        'PAN-026',
        'Zahra Nabila',
        '5025242026',
        '081200000026',
        'Keamanan',
        'JDW-015'
    ),
    (
        'PAN-027',
        'Agung Setiawan',
        '5025242027',
        '081200000027',
        'Keamanan',
        'JDW-016'
    ),
    (
        'PAN-028',
        'Bunga Melati',
        '5025242028',
        '081200000028',
        'Keamanan',
        'JDW-017'
    ),
    (
        'PAN-029',
        'Daffa Akmal',
        '5025242029',
        '081200000029',
        'Keamanan',
        'JDW-018'
    ),
    (
        'PAN-030',
        'Elsa Novitasari',
        '5025242030',
        '081200000030',
        'Keamanan',
        'JDW-019'
    ),
    (
        'PAN-031',
        'Fahri Akbar',
        '5025242031',
        '081200000031',
        'Konsumsi',
        'JDW-020'
    ),
    (
        'PAN-032',
        'Gita Maharani',
        '5025242032',
        '081200000032',
        'Konsumsi',
        'JDW-021'
    ),
    (
        'PAN-033',
        'Hendra Gunawan',
        '5025242033',
        '081200000033',
        'Konsumsi',
        'JDW-022'
    ),
    (
        'PAN-034',
        'Intan Permata',
        '5025242034',
        '081200000034',
        'Konsumsi',
        'JDW-023'
    ),
    (
        'PAN-035',
        'Joko Susilo',
        '5025242035',
        '081200000035',
        'Konsumsi',
        'JDW-024'
    ),
    (
        'PAN-036',
        'Kurnia Alexander',
        '5025242036',
        '081200000036',
        'Publikasi',
        'JDW-025'
    ),
    (
        'PAN-037',
        'Laras Wulandari',
        '5025242037',
        '081200000037',
        'Publikasi',
        'JDW-026'
    ),
    (
        'PAN-038',
        'Miko Firdaus',
        '5025242038',
        '081200000038',
        'Publikasi',
        'JDW-027'
    ),
    (
        'PAN-039',
        'Nanda Putri',
        '5025242039',
        '081200000039',
        'Publikasi',
        'JDW-028'
    ),
    (
        'PAN-040',
        'Oscar Ramli',
        '5025242040',
        '081200000040',
        'Publikasi',
        'JDW-029'
    ),
    (
        'PAN-041',
        'Prisca Amanda',
        '5025242041',
        '081200000041',
        'Dokumentasi',
        'JDW-030'
    ),
    (
        'PAN-042',
        'Rendi Saputro',
        '5025242042',
        '081200000042',
        'Dokumentasi',
        'JDW-031'
    ),
    (
        'PAN-043',
        'Sekar Ayu',
        '5025242043',
        '081200000043',
        'Dokumentasi',
        'JDW-032'
    ),
    (
        'PAN-044',
        'Teguh Wibisono',
        '5025242044',
        '081200000044',
        'Dokumentasi',
        'JDW-033'
    ),
    (
        'PAN-045',
        'Ulfa Rahmani',
        '5025242045',
        '081200000045',
        'Dokumentasi',
        'JDW-034'
    ),
    (
        'PAN-046',
        'Valen Pradipta',
        '5025242046',
        '081200000046',
        'Dokumentasi',
        'JDW-035'
    ),
    (
        'PAN-047',
        'Wisnu Aji',
        '5025242047',
        '081200000047',
        'Humas',
        'JDW-036'
    ),
    (
        'PAN-048',
        'Yasmin Azzahra',
        '5025242048',
        '081200000048',
        'Humas',
        'JDW-010'
    ),
    (
        'PAN-049',
        'Zidan Alfarizi',
        '5025242049',
        '081200000049',
        'Humas',
        'JDW-025'
    ),
    (
        'PAN-050',
        'Anisa Fitriani',
        '5025242050',
        '081200000050',
        'Humas',
        'JDW-008'
    ),
    (
        'PAN-051',
        'Bagus Hartono',
        '5025242051',
        '081200000051',
        'Sponsorship',
        NULL
    ),
    (
        'PAN-052',
        'Clara Wijayanti',
        '5025242052',
        '081200000052',
        'Sponsorship',
        NULL
    ),
    (
        'PAN-053',
        'Dafa Ramdhani',
        '5025242053',
        '081200000053',
        'Sponsorship',
        NULL
    ),
    (
        'PAN-054',
        'Eka Purnamasari',
        '5025242054',
        '081200000054',
        'Keuangan',
        NULL
    ),
    (
        'PAN-055',
        'Fadil Hakiki',
        '5025242055',
        '081200000055',
        'Keuangan',
        NULL
    );

INSERT INTO
    sponsor (id, nama_pic, no_telepon_pic)
VALUES (
        'SP-001',
        'Andi Firmanto',
        '082100000001'
    ),
    (
        'SP-002',
        'Budi Santoso',
        '082100000002'
    ),
    (
        'SP-003',
        'Citra Maharesi',
        '082100000003'
    ),
    (
        'SP-004',
        'Dewi Anggraini',
        '082100000004'
    ),
    (
        'SP-005',
        'Eko Prabowo',
        '082100000005'
    ),
    (
        'SP-006',
        'Farida Akbar',
        '082100000006'
    ),
    (
        'SP-007',
        'Gita Permatasari',
        '082100000007'
    ),
    (
        'SP-008',
        'Hendro Wibowo',
        '082100000008'
    ),
    (
        'SP-009',
        'Intan Puspita',
        '082100000009'
    ),
    (
        'SP-010',
        'Johan Susanto',
        '082100000010'
    ),
    (
        'SP-011',
        'Kelvin Halim',
        '082100000011'
    ),
    (
        'SP-012',
        'Larasati Dewi',
        '082100000012'
    ),
    (
        'SP-013',
        'Mikael Firman',
        '082100000013'
    ),
    (
        'SP-014',
        'Nadine Putri',
        '082100000014'
    ),
    (
        'SP-015',
        'Oskar Ramadhani',
        '082100000015'
    ),
    (
        'SP-016',
        'Putri Amelia',
        '082100000016'
    ),
    (
        'SP-017',
        'Qori Azzahra',
        '082100000017'
    ),
    (
        'SP-018',
        'Rizki Maulana',
        '082100000018'
    ),
    (
        'SP-019',
        'Salsa Nabila',
        '082100000019'
    ),
    (
        'SP-020',
        'Taufiq Hidayat',
        '082100000020'
    ),
    (
        'SP-021',
        'Umar Faruq',
        '082100000021'
    ),
    (
        'SP-022',
        'Vina Oktaviani',
        '082100000022'
    ),
    (
        'SP-023',
        'Wahyu Kurniawan',
        '082100000023'
    ),
    (
        'SP-024',
        'Xavier Jonathan',
        '082100000024'
    ),
    (
        'SP-025',
        'Yuni Kartika',
        '082100000025'
    ),
    (
        'SP-026',
        'Zaki Mubarak',
        '082100000026'
    ),
    (
        'SP-027',
        'Agus Salim',
        '082100000027'
    ),
    (
        'SP-028',
        'Bella Safitri',
        '082100000028'
    ),
    (
        'SP-029',
        'Cahyo Nugroho',
        '082100000029'
    ),
    (
        'SP-030',
        'Dinda Rahmawati',
        '082100000030'
    ),
    (
        'SP-031',
        'Fajar Nugraha',
        '082100000031'
    ),
    (
        'SP-032',
        'Gilang Prakoso',
        '082100000032'
    ),
    (
        'SP-033',
        'Hana Pertiwi',
        '082100000033'
    ),
    (
        'SP-034',
        'Ilham Setiawan',
        '082100000034'
    ),
    (
        'SP-035',
        'Jessica Putri',
        '082100000035'
    ),
    (
        'SP-036',
        'Kurniawan Adi',
        '082100000036'
    ),
    (
        'SP-037',
        'Lestari Indah',
        '082100000037'
    ),
    (
        'SP-038',
        'Maulana Yusuf',
        '082100000038'
    ),
    (
        'SP-039',
        'Nabila Sari',
        '082100000039'
    ),
    (
        'SP-040',
        'Rendra Wijaya',
        '082100000040'
    );

INSERT INTO
    registrasi (
        id,
        waktu_registrasi,
        tim_id,
        its_sport_competition_id,
        panitia_id
    )
VALUES (
        'REG-001',
        '2026-10-01 08:10:00',
        'TIM-073',
        'ISC-002',
        'PAN-001'
    ),
    (
        'REG-002',
        '2026-10-01 08:17:00',
        'TIM-075',
        'ISC-001',
        'PAN-002'
    ),
    (
        'REG-003',
        '2026-10-01 08:45:00',
        'TIM-019',
        'ISC-002',
        'PAN-003'
    ),
    (
        'REG-004',
        '2026-10-01 09:20:00',
        'TIM-094',
        'ISC-007',
        'PAN-004'
    ),
    (
        'REG-005',
        '2026-10-01 10:05:00',
        'TIM-095',
        'ISC-003',
        'PAN-005'
    ),
    (
        'REG-006',
        '2026-10-01 11:15:00',
        'TIM-059',
        'ISC-001',
        'PAN-006'
    ),
    (
        'REG-007',
        '2026-10-01 11:22:00',
        'TIM-100',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-008',
        '2026-10-01 14:25:00',
        'TIM-008',
        'ISC-006',
        'PAN-008'
    ),
    (
        'REG-009',
        '2026-10-01 19:05:00',
        'TIM-077',
        'ISC-003',
        'PAN-009'
    ),
    (
        'REG-010',
        '2026-10-02 08:10:00',
        'TIM-097',
        'ISC-004',
        'PAN-010'
    ),
    (
        'REG-011',
        '2026-10-02 10:05:00',
        'TIM-079',
        'ISC-002',
        'PAN-001'
    ),
    (
        'REG-012',
        '2026-10-02 10:12:00',
        'TIM-084',
        'ISC-003',
        'PAN-002'
    ),
    (
        'REG-013',
        '2026-10-02 11:15:00',
        'TIM-044',
        'ISC-001',
        'PAN-003'
    ),
    (
        'REG-014',
        '2026-10-02 11:22:00',
        'TIM-046',
        'ISC-002',
        'PAN-004'
    ),
    (
        'REG-015',
        '2026-10-02 11:29:00',
        'TIM-085',
        'ISC-002',
        'PAN-005'
    ),
    (
        'REG-016',
        '2026-10-02 13:10:00',
        'TIM-002',
        'ISC-002',
        'PAN-006'
    ),
    (
        'REG-017',
        '2026-10-02 16:30:00',
        'TIM-020',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-018',
        '2026-10-03 08:10:00',
        'TIM-072',
        'ISC-007',
        'PAN-008'
    ),
    (
        'REG-019',
        '2026-10-03 08:45:00',
        'TIM-090',
        'ISC-003',
        'PAN-009'
    ),
    (
        'REG-020',
        '2026-10-03 08:52:00',
        'TIM-093',
        'ISC-007',
        'PAN-010'
    ),
    (
        'REG-021',
        '2026-10-03 10:05:00',
        'TIM-037',
        'ISC-006',
        'PAN-001'
    ),
    (
        'REG-022',
        '2026-10-03 14:25:00',
        'TIM-048',
        'ISC-004',
        'PAN-002'
    ),
    (
        'REG-023',
        '2026-10-03 15:40:00',
        'TIM-039',
        'ISC-001',
        'PAN-003'
    ),
    (
        'REG-024',
        '2026-10-03 19:05:00',
        'TIM-068',
        'ISC-005',
        'PAN-004'
    ),
    (
        'REG-025',
        '2026-10-04 08:10:00',
        'TIM-053',
        'ISC-006',
        'PAN-005'
    ),
    (
        'REG-026',
        '2026-10-04 10:05:00',
        'TIM-015',
        'ISC-001',
        'PAN-006'
    ),
    (
        'REG-027',
        '2026-10-04 11:15:00',
        'TIM-014',
        'ISC-005',
        'PAN-007'
    ),
    (
        'REG-028',
        '2026-10-04 11:22:00',
        'TIM-052',
        'ISC-006',
        'PAN-008'
    ),
    (
        'REG-029',
        '2026-10-04 13:10:00',
        'TIM-013',
        'ISC-001',
        'PAN-009'
    ),
    (
        'REG-030',
        '2026-10-04 15:40:00',
        'TIM-078',
        'ISC-001',
        'PAN-010'
    ),
    (
        'REG-031',
        '2026-10-05 10:05:00',
        'TIM-023',
        'ISC-005',
        'PAN-001'
    ),
    (
        'REG-032',
        '2026-10-06 10:05:00',
        'TIM-040',
        'ISC-004',
        'PAN-002'
    ),
    (
        'REG-033',
        '2026-10-06 11:15:00',
        'TIM-025',
        'ISC-004',
        'PAN-003'
    ),
    (
        'REG-034',
        '2026-10-06 14:25:00',
        'TIM-022',
        'ISC-002',
        'PAN-004'
    ),
    (
        'REG-035',
        '2026-10-06 14:32:00',
        'TIM-067',
        'ISC-002',
        'PAN-005'
    ),
    (
        'REG-036',
        '2026-10-06 19:05:00',
        'TIM-060',
        'ISC-003',
        'PAN-006'
    ),
    (
        'REG-037',
        '2026-10-07 08:10:00',
        'TIM-099',
        'ISC-003',
        'PAN-007'
    ),
    (
        'REG-038',
        '2026-10-07 08:45:00',
        'TIM-029',
        'ISC-005',
        'PAN-008'
    ),
    (
        'REG-039',
        '2026-10-07 11:15:00',
        'TIM-017',
        'ISC-003',
        'PAN-009'
    ),
    (
        'REG-040',
        '2026-10-07 15:40:00',
        'TIM-018',
        'ISC-007',
        'PAN-010'
    ),
    (
        'REG-041',
        '2026-10-08 08:10:00',
        'TIM-082',
        'ISC-003',
        'PAN-001'
    ),
    (
        'REG-042',
        '2026-10-08 11:15:00',
        'TIM-041',
        'ISC-007',
        'PAN-002'
    ),
    (
        'REG-043',
        '2026-10-08 11:22:00',
        'TIM-057',
        'ISC-004',
        'PAN-003'
    ),
    (
        'REG-044',
        '2026-10-08 13:10:00',
        'TIM-055',
        'ISC-006',
        'PAN-004'
    ),
    (
        'REG-045',
        '2026-10-08 13:17:00',
        'TIM-092',
        'ISC-006',
        'PAN-005'
    ),
    (
        'REG-046',
        '2026-10-09 09:20:00',
        'TIM-038',
        'ISC-005',
        'PAN-006'
    ),
    (
        'REG-047',
        '2026-10-09 11:15:00',
        'TIM-065',
        'ISC-005',
        'PAN-007'
    ),
    (
        'REG-048',
        '2026-10-09 15:40:00',
        'TIM-061',
        'ISC-002',
        'PAN-008'
    ),
    (
        'REG-049',
        '2026-10-09 15:47:00',
        'TIM-062',
        'ISC-001',
        'PAN-009'
    ),
    (
        'REG-050',
        '2026-10-10 08:10:00',
        'TIM-098',
        'ISC-003',
        'PAN-010'
    ),
    (
        'REG-051',
        '2026-10-10 08:45:00',
        'TIM-045',
        'ISC-003',
        'PAN-001'
    ),
    (
        'REG-052',
        '2026-10-10 14:25:00',
        'TIM-091',
        'ISC-004',
        'PAN-002'
    ),
    (
        'REG-053',
        '2026-10-11 09:20:00',
        'TIM-074',
        'ISC-007',
        'PAN-003'
    ),
    (
        'REG-054',
        '2026-10-11 10:05:00',
        'TIM-035',
        'ISC-001',
        'PAN-004'
    ),
    (
        'REG-055',
        '2026-10-11 16:30:00',
        'TIM-036',
        'ISC-006',
        'PAN-005'
    ),
    (
        'REG-056',
        '2026-10-12 10:05:00',
        'TIM-003',
        'ISC-004',
        'PAN-006'
    ),
    (
        'REG-057',
        '2026-10-12 10:12:00',
        'TIM-031',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-058',
        '2026-10-12 14:25:00',
        'TIM-006',
        'ISC-001',
        'PAN-008'
    ),
    (
        'REG-059',
        '2026-10-12 14:32:00',
        'TIM-069',
        'ISC-006',
        'PAN-009'
    ),
    (
        'REG-060',
        '2026-10-12 15:40:00',
        'TIM-083',
        'ISC-006',
        'PAN-010'
    ),
    (
        'REG-061',
        '2026-10-13 08:10:00',
        'TIM-066',
        'ISC-001',
        'PAN-001'
    ),
    (
        'REG-062',
        '2026-10-13 14:25:00',
        'TIM-030',
        'ISC-003',
        'PAN-002'
    ),
    (
        'REG-063',
        '2026-10-14 08:45:00',
        'TIM-051',
        'ISC-001',
        'PAN-003'
    ),
    (
        'REG-064',
        '2026-10-14 10:05:00',
        'TIM-016',
        'ISC-004',
        'PAN-004'
    ),
    (
        'REG-065',
        '2026-10-14 11:15:00',
        'TIM-026',
        'ISC-001',
        'PAN-005'
    ),
    (
        'REG-066',
        '2026-10-14 13:10:00',
        'TIM-050',
        'ISC-004',
        'PAN-006'
    ),
    (
        'REG-067',
        '2026-10-14 14:25:00',
        'TIM-027',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-068',
        '2026-10-14 14:32:00',
        'TIM-089',
        'ISC-003',
        'PAN-008'
    ),
    (
        'REG-069',
        '2026-10-15 08:10:00',
        'TIM-009',
        'ISC-007',
        'PAN-009'
    ),
    (
        'REG-070',
        '2026-10-15 13:10:00',
        'TIM-047',
        'ISC-003',
        'PAN-010'
    ),
    (
        'REG-071',
        '2026-10-15 15:40:00',
        'TIM-043',
        'ISC-002',
        'PAN-001'
    ),
    (
        'REG-072',
        '2026-10-16 08:10:00',
        'TIM-076',
        'ISC-005',
        'PAN-002'
    ),
    (
        'REG-073',
        '2026-10-16 09:20:00',
        'TIM-011',
        'ISC-001',
        'PAN-003'
    ),
    (
        'REG-074',
        '2026-10-16 10:05:00',
        'TIM-081',
        'ISC-005',
        'PAN-004'
    ),
    (
        'REG-075',
        '2026-10-16 11:15:00',
        'TIM-034',
        'ISC-006',
        'PAN-005'
    ),
    (
        'REG-076',
        '2026-10-16 13:10:00',
        'TIM-021',
        'ISC-005',
        'PAN-006'
    ),
    (
        'REG-077',
        '2026-10-16 14:25:00',
        'TIM-001',
        'ISC-006',
        'PAN-007'
    ),
    (
        'REG-078',
        '2026-10-16 14:32:00',
        'TIM-012',
        'ISC-005',
        'PAN-008'
    ),
    (
        'REG-079',
        '2026-10-16 15:40:00',
        'TIM-087',
        'ISC-002',
        'PAN-009'
    ),
    (
        'REG-080',
        '2026-10-17 08:45:00',
        'TIM-063',
        'ISC-007',
        'PAN-010'
    ),
    (
        'REG-081',
        '2026-10-17 08:52:00',
        'TIM-088',
        'ISC-001',
        'PAN-001'
    ),
    (
        'REG-082',
        '2026-10-17 09:20:00',
        'TIM-054',
        'ISC-005',
        'PAN-002'
    ),
    (
        'REG-083',
        '2026-10-17 10:05:00',
        'TIM-096',
        'ISC-005',
        'PAN-003'
    ),
    (
        'REG-084',
        '2026-10-17 16:30:00',
        'TIM-049',
        'ISC-003',
        'PAN-004'
    ),
    (
        'REG-085',
        '2026-10-17 16:37:00',
        'TIM-086',
        'ISC-004',
        'PAN-005'
    ),
    (
        'REG-086',
        '2026-10-18 08:10:00',
        'TIM-070',
        'ISC-006',
        'PAN-006'
    ),
    (
        'REG-087',
        '2026-10-18 08:17:00',
        'TIM-071',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-088',
        '2026-10-18 08:45:00',
        'TIM-007',
        'ISC-002',
        'PAN-008'
    ),
    (
        'REG-089',
        '2026-10-18 09:20:00',
        'TIM-064',
        'ISC-002',
        'PAN-009'
    ),
    (
        'REG-090',
        '2026-10-18 11:15:00',
        'TIM-004',
        'ISC-001',
        'PAN-010'
    ),
    (
        'REG-091',
        '2026-10-18 14:25:00',
        'TIM-028',
        'ISC-002',
        'PAN-001'
    ),
    (
        'REG-092',
        '2026-10-18 16:30:00',
        'TIM-005',
        'ISC-003',
        'PAN-002'
    ),
    (
        'REG-093',
        '2026-10-19 13:10:00',
        'TIM-056',
        'ISC-002',
        'PAN-003'
    ),
    (
        'REG-094',
        '2026-10-20 08:10:00',
        'TIM-010',
        'ISC-003',
        'PAN-004'
    ),
    (
        'REG-095',
        '2026-10-20 09:20:00',
        'TIM-080',
        'ISC-003',
        'PAN-005'
    ),
    (
        'REG-096',
        '2026-10-20 11:15:00',
        'TIM-024',
        'ISC-001',
        'PAN-006'
    ),
    (
        'REG-097',
        '2026-10-20 11:22:00',
        'TIM-058',
        'ISC-001',
        'PAN-007'
    ),
    (
        'REG-098',
        '2026-10-20 14:25:00',
        'TIM-042',
        'ISC-003',
        'PAN-008'
    ),
    (
        'REG-099',
        '2026-10-20 16:30:00',
        'TIM-032',
        'ISC-001',
        'PAN-009'
    ),
    (
        'REG-100',
        '2026-10-20 19:05:00',
        'TIM-033',
        'ISC-001',
        'PAN-010'
    );

INSERT INTO
    its_sponsor (
        its_sport_competition_id,
        sponsor_id,
        nominal_sponsor
    )
VALUES (
        'ISC-001',
        'SP-001',
        5000000.00
    ),
    (
        'ISC-001',
        'SP-002',
        3500000.00
    ),
    (
        'ISC-001',
        'SP-003',
        7500000.00
    ),
    (
        'ISC-001',
        'SP-004',
        2500000.00
    ),
    (
        'ISC-001',
        'SP-005',
        4000000.00
    ),
    (
        'ISC-001',
        'SP-006',
        6000000.00
    ),
    (
        'ISC-001',
        'SP-007',
        8500000.00
    ),
    (
        'ISC-001',
        'SP-008',
        3000000.00
    ),
    (
        'ISC-001',
        'SP-009',
        5500000.00
    ),
    (
        'ISC-001',
        'SP-010',
        7000000.00
    ),
    (
        'ISC-002',
        'SP-011',
        3000000.00
    ),
    (
        'ISC-002',
        'SP-012',
        4500000.00
    ),
    (
        'ISC-002',
        'SP-013',
        2500000.00
    ),
    (
        'ISC-002',
        'SP-014',
        5000000.00
    ),
    (
        'ISC-002',
        'SP-015',
        3500000.00
    ),
    (
        'ISC-002',
        'SP-016',
        7000000.00
    ),
    (
        'ISC-003',
        'SP-001',
        3000000.00
    ),
    (
        'ISC-003',
        'SP-017',
        8000000.00
    ),
    (
        'ISC-003',
        'SP-018',
        4000000.00
    ),
    (
        'ISC-003',
        'SP-019',
        5500000.00
    ),
    (
        'ISC-003',
        'SP-020',
        3000000.00
    ),
    (
        'ISC-003',
        'SP-021',
        6500000.00
    ),
    (
        'ISC-003',
        'SP-022',
        2500000.00
    ),
    (
        'ISC-003',
        'SP-023',
        9000000.00
    ),
    (
        'ISC-003',
        'SP-024',
        4500000.00
    ),
    (
        'ISC-003',
        'SP-025',
        6000000.00
    ),
    (
        'ISC-004',
        'SP-026',
        10000000.00
    ),
    (
        'ISC-004',
        'SP-027',
        7500000.00
    ),
    (
        'ISC-004',
        'SP-028',
        5000000.00
    ),
    (
        'ISC-004',
        'SP-029',
        3500000.00
    ),
    (
        'ISC-004',
        'SP-030',
        6000000.00
    ),
    (
        'ISC-004',
        'SP-011',
        2000000.00
    ),
    (
        'ISC-006',
        'SP-031',
        3000000.00
    ),
    (
        'ISC-006',
        'SP-032',
        5000000.00
    ),
    (
        'ISC-006',
        'SP-033',
        4000000.00
    ),
    (
        'ISC-006',
        'SP-034',
        6500000.00
    ),
    (
        'ISC-006',
        'SP-035',
        2500000.00
    ),
    (
        'ISC-006',
        'SP-036',
        5500000.00
    ),
    (
        'ISC-006',
        'SP-016',
        7000000.00
    );

COMMIT;