-- Buat atau gunakan database perpustakaan
CREATE DATABASE IF NOT EXISTS perpustakaan_lengkap;
USE perpustakaan_lengkap;

-- ============================================================
-- LANGKAH 1: BUAT TABEL KATEGORI_BUKU
-- ============================================================

CREATE TABLE IF NOT EXISTS kategori_buku (
    id_kategori   INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50)  NOT NULL UNIQUE,
    deskripsi     TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- LANGKAH 2: BUAT TABEL PENERBIT
-- ============================================================

CREATE TABLE IF NOT EXISTS penerbit (
    id_penerbit   INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat        TEXT,
    telepon       VARCHAR(15),
    email         VARCHAR(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- LANGKAH 3: BUAT TABEL BUKU BARU (dengan FOREIGN KEY)
-- Jika tabel buku lama sudah ada, hapus dulu lalu buat ulang
-- ============================================================

DROP TABLE IF EXISTS buku;

CREATE TABLE buku (
    id_buku      INT AUTO_INCREMENT PRIMARY KEY,
    judul        VARCHAR(200) NOT NULL,
    pengarang    VARCHAR(100) NOT NULL,
    id_kategori  INT NOT NULL,
    id_penerbit  INT NOT NULL,
    tahun_terbit YEAR,
    harga        DECIMAL(10,2) NOT NULL,
    stok         INT DEFAULT 0,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_kategori FOREIGN KEY (id_kategori) REFERENCES kategori_buku(id_kategori),
    CONSTRAINT fk_penerbit FOREIGN KEY (id_penerbit) REFERENCES penerbit(id_penerbit)
);

-- ============================================================
-- LANGKAH 4: ISI DATA KATEGORI (minimal 5)
-- ============================================================

INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming',    'Buku tentang pemrograman, algoritma, dan pengembangan perangkat lunak'),
('Database',       'Buku tentang sistem basis data, SQL, dan manajemen data'),
('Jaringan',       'Buku tentang jaringan komputer, protokol, dan keamanan jaringan'),
('Desain Web',     'Buku tentang HTML, CSS, UI/UX, dan pengembangan web frontend'),
('Sistem Operasi', 'Buku tentang Linux, Windows, dan manajemen sistem operasi');

-- ============================================================
-- LANGKAH 5: ISI DATA PENERBIT (minimal 5)
-- ============================================================

INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Informatika',       'Jl. Pasir Kaliki No. 25, Bandung',         '022-6012108',  'info@informatika.co.id'),
('Andi Publisher',    'Jl. Beo No. 38-40, Yogyakarta',            '0274-560858',  'info@andipublisher.com'),
('Elex Media',        'Jl. Palmerah Barat No. 29-37, Jakarta',    '021-5300575',  'info@elexmedia.id'),
('Gramedia Pustaka',  'Jl. Palmerah Selatan No. 22, Jakarta',     '021-5300955',  'info@gramedia.com'),
('Deepublish',        'Jl. Rajawali No. 14, Yogyakarta',          '0274-2801000', 'cs@deepublish.co.id');

-- ============================================================
-- LANGKAH 6: ISI DATA BUKU (minimal 15 buku, pakai id relasi)
-- id_kategori: 1=Programming, 2=Database, 3=Jaringan, 4=Desain Web, 5=Sistem Operasi
-- id_penerbit:  1=Informatika, 2=Andi, 3=Elex, 4=Gramedia, 5=Deepublish
-- ============================================================

INSERT INTO buku (judul, pengarang, id_kategori, id_penerbit, tahun_terbit, harga, stok) VALUES
-- Programming
('Pemrograman PHP Dasar',              'Budi Raharjo',    1, 1, 2022, 95000,  12),
('Belajar Python dari Nol',            'Andi Nugroho',    1, 2, 2023, 110000, 8),
('Java untuk Pemula',                  'Siti Rohmah',     1, 3, 2022, 125000, 6),
('Pemrograman C++ Modern',             'Budi Raharjo',    1, 1, 2024, 135000, 4),
('JavaScript: ES6 dan Seterusnya',     'Rizky Pratama',   1, 4, 2024, 120000, 9),

-- Database
('MySQL Tingkat Lanjut',               'Budi Raharjo',    2, 1, 2023, 98000,  10),
('Belajar PostgreSQL',                 'Hendra Setiawan', 2, 2, 2023, 105000, 7),
('MongoDB untuk Developer',            'Dewi Anggraeni',  2, 5, 2024, 115000, 5),

-- Jaringan
('Dasar-Dasar Jaringan Komputer',      'Ahmad Fauzi',     3, 3, 2022, 89000,  11),
('Keamanan Jaringan dan Firewall',     'Rina Marlina',    3, 2, 2023, 130000, 3),

-- Desain Web
('HTML & CSS: Membangun Website Modern','Anita Sari',     4, 4, 2024, 92000,  15),
('Panduan Bootstrap 5',                'Teguh Santoso',   4, 3, 2023, 88000,  13),
('UI/UX Design Principles',            'Maya Putri',      4, 5, 2024, 145000, 2),

-- Sistem Operasi
('Administrasi Linux Ubuntu',          'Bagas Wirawan',   5, 1, 2022, 99000,  8),
('Windows Server Administration',      'Iwan Setiawan',   5, 2, 2023, 118000, 6);


-- ============================================================
-- LANGKAH 7: QUERY RELASIONAL (JOIN)
-- ============================================================

-- [Q1] Tampilkan semua buku beserta nama kategori dan nama penerbit
SELECT
    b.id_buku,
    b.judul,
    b.pengarang,
    k.nama_kategori AS kategori,
    p.nama_penerbit AS penerbit,
    b.tahun_terbit,
    b.harga,
    b.stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit      p ON b.id_penerbit = p.id_penerbit
ORDER BY b.id_buku;

-- [Q2] Jumlah buku per kategori
SELECT
    k.nama_kategori,
    COUNT(b.id_buku) AS jumlah_buku
FROM kategori_buku k
LEFT JOIN buku b ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_buku DESC;

-- [Q3] Jumlah buku per penerbit
SELECT
    p.nama_penerbit,
    COUNT(b.id_buku) AS jumlah_buku
FROM penerbit p
LEFT JOIN buku b ON p.id_penerbit = b.id_penerbit
GROUP BY p.id_penerbit, p.nama_penerbit
ORDER BY jumlah_buku DESC;

-- [Q4] Detail lengkap buku: kategori + penerbit + info kontak penerbit
SELECT
    b.judul,
    b.pengarang,
    b.tahun_terbit,
    b.harga,
    b.stok,
    k.nama_kategori      AS kategori,
    k.deskripsi          AS deskripsi_kategori,
    p.nama_penerbit      AS penerbit,
    p.telepon            AS telp_penerbit,
    p.email              AS email_penerbit
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori
JOIN penerbit      p ON b.id_penerbit = p.id_penerbit
ORDER BY k.nama_kategori, b.judul;

-- ============================================================
-- FITUR TAMBAHAN DATABASE PERPUSTAKAAN
-- 1. Tabel RAK + relasi ke buku
-- 2. Soft Delete di semua tabel
-- 3. Stored Procedure untuk operasi umum
-- ============================================================

USE perpustakaan;

-- ============================================================
-- BAGIAN 1: TAMBAH KOLOM SOFT DELETE DI SEMUA TABEL
-- Soft delete = tidak benar-benar hapus data,
-- hanya tandai dengan kolom deleted_at
-- ============================================================

-- Tambah soft delete ke tabel kategori_buku
ALTER TABLE kategori_buku
    ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL;

-- Tambah soft delete ke tabel penerbit
ALTER TABLE penerbit
    ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL;

-- Tambah soft delete ke tabel buku
ALTER TABLE buku
    ADD COLUMN deleted_at TIMESTAMP NULL DEFAULT NULL;


-- ============================================================
-- BAGIAN 2: BUAT TABEL RAK
-- ============================================================

CREATE TABLE IF NOT EXISTS rak (
    id_rak      INT AUTO_INCREMENT PRIMARY KEY,
    kode_rak    VARCHAR(10)  NOT NULL UNIQUE,   -- contoh: R-01, R-02
    lantai      TINYINT      NOT NULL DEFAULT 1, -- lantai berapa
    lokasi      VARCHAR(100),                    -- deskripsi lokasi
    kapasitas   INT          NOT NULL DEFAULT 50,-- maks jumlah buku
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    deleted_at  TIMESTAMP NULL DEFAULT NULL      -- soft delete
);

-- ============================================================
-- BAGIAN 3: RELASI BUKU -> RAK
-- Satu rak bisa menampung banyak buku (one-to-many)
-- ============================================================

ALTER TABLE buku
    ADD COLUMN id_rak INT NULL,
    ADD CONSTRAINT fk_rak
        FOREIGN KEY (id_rak) REFERENCES rak(id_rak)
        ON DELETE SET NULL;


-- ============================================================
-- BAGIAN 4: ISI DATA RAK
-- ============================================================

INSERT INTO rak (kode_rak, lantai, lokasi, kapasitas) VALUES
('R-01', 1, 'Dekat pintu masuk, baris pertama',   50),
('R-02', 1, 'Dekat pintu masuk, baris kedua',     50),
('R-03', 1, 'Tengah ruangan, baris pertama',      60),
('R-04', 2, 'Lantai 2, sudut kiri',               40),
('R-05', 2, 'Lantai 2, sudut kanan',              40);

-- Update buku yang sudah ada agar punya id_rak
UPDATE buku SET id_rak = 1 WHERE id_kategori = 1; -- Programming -> R-01
UPDATE buku SET id_rak = 2 WHERE id_kategori = 2; -- Database    -> R-02
UPDATE buku SET id_rak = 3 WHERE id_kategori = 3; -- Jaringan    -> R-03
UPDATE buku SET id_rak = 4 WHERE id_kategori = 4; -- Desain Web  -> R-04
UPDATE buku SET id_rak = 5 WHERE id_kategori = 5; -- Sistem OS   -> R-05


-- ============================================================
-- BAGIAN 5: VIEW AKTIF (hanya data yang belum dihapus)
-- Buat VIEW agar query sehari-hari tidak perlu tulis
-- WHERE deleted_at IS NULL berulang-ulang
-- ============================================================

CREATE OR REPLACE VIEW v_buku_aktif AS
SELECT
    b.id_buku, b.judul, b.pengarang,
    k.nama_kategori AS kategori,
    p.nama_penerbit AS penerbit,
    r.kode_rak, r.lantai,
    b.tahun_terbit, b.harga, b.stok
FROM buku b
JOIN kategori_buku k ON b.id_kategori = k.id_kategori AND k.deleted_at IS NULL
JOIN penerbit      p ON b.id_penerbit = p.id_penerbit  AND p.deleted_at IS NULL
LEFT JOIN rak      r ON b.id_rak      = r.id_rak        AND r.deleted_at IS NULL
WHERE b.deleted_at IS NULL;

CREATE OR REPLACE VIEW v_rak_aktif AS
SELECT
    r.id_rak, r.kode_rak, r.lantai, r.lokasi, r.kapasitas,
    COUNT(b.id_buku) AS jumlah_buku
FROM rak r
LEFT JOIN buku b ON r.id_rak = b.id_rak AND b.deleted_at IS NULL
WHERE r.deleted_at IS NULL
GROUP BY r.id_rak;

CREATE OR REPLACE VIEW v_kategori_aktif AS
SELECT * FROM kategori_buku WHERE deleted_at IS NULL;

CREATE OR REPLACE VIEW v_penerbit_aktif AS
SELECT * FROM penerbit WHERE deleted_at IS NULL;


-- ============================================================
-- BAGIAN 6: STORED PROCEDURES
-- ============================================================

DELIMITER $$

-- ------------------------------------------------------------
-- [SP 1] Tambah buku baru
-- Cara pakai: CALL sp_tambah_buku('Judul', 'Pengarang', 1, 1, 1, 2024, 99000, 10);
-- ------------------------------------------------------------
CREATE PROCEDURE sp_tambah_buku(
    IN p_judul        VARCHAR(200),
    IN p_pengarang    VARCHAR(100),
    IN p_id_kategori  INT,
    IN p_id_penerbit  INT,
    IN p_id_rak       INT,
    IN p_tahun_terbit YEAR,
    IN p_harga        DECIMAL(10,2),
    IN p_stok         INT
)
BEGIN
    INSERT INTO buku (judul, pengarang, id_kategori, id_penerbit, id_rak, tahun_terbit, harga, stok)
    VALUES (p_judul, p_pengarang, p_id_kategori, p_id_penerbit, p_id_rak, p_tahun_terbit, p_harga, p_stok);

    SELECT LAST_INSERT_ID() AS id_buku_baru, 'Buku berhasil ditambahkan' AS pesan;
END$$


-- ------------------------------------------------------------
-- [SP 2] Soft delete buku (tidak benar-benar hapus)
-- Cara pakai: CALL sp_hapus_buku(3);
-- ------------------------------------------------------------
CREATE PROCEDURE sp_hapus_buku(
    IN p_id_buku INT
)
BEGIN
    -- Cek dulu apakah buku ada dan belum dihapus
    IF EXISTS (SELECT 1 FROM buku WHERE id_buku = p_id_buku AND deleted_at IS NULL) THEN
        UPDATE buku
        SET deleted_at = CURRENT_TIMESTAMP
        WHERE id_buku = p_id_buku;

        SELECT p_id_buku AS id_buku, 'Buku berhasil dihapus (soft delete)' AS pesan;
    ELSE
        SELECT p_id_buku AS id_buku, 'Buku tidak ditemukan atau sudah dihapus' AS pesan;
    END IF;
END$$


-- ------------------------------------------------------------
-- [SP 3] Restore buku yang sudah di-soft delete
-- Cara pakai: CALL sp_restore_buku(3);
-- ------------------------------------------------------------
CREATE PROCEDURE sp_restore_buku(
    IN p_id_buku INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM buku WHERE id_buku = p_id_buku AND deleted_at IS NOT NULL) THEN
        UPDATE buku
        SET deleted_at = NULL
        WHERE id_buku = p_id_buku;

        SELECT p_id_buku AS id_buku, 'Buku berhasil dipulihkan' AS pesan;
    ELSE
        SELECT p_id_buku AS id_buku, 'Buku tidak ditemukan atau masih aktif' AS pesan;
    END IF;
END$$


-- ------------------------------------------------------------
-- [SP 4] Update stok buku (tambah atau kurangi)
-- Cara pakai: CALL sp_update_stok(1, 5);   -- tambah 5
--             CALL sp_update_stok(1, -3);  -- kurangi 3
-- ------------------------------------------------------------
CREATE PROCEDURE sp_update_stok(
    IN p_id_buku   INT,
    IN p_perubahan INT   -- positif = tambah, negatif = kurangi
)
BEGIN
    DECLARE stok_sekarang INT;

    SELECT stok INTO stok_sekarang
    FROM buku
    WHERE id_buku = p_id_buku AND deleted_at IS NULL;

    IF stok_sekarang IS NULL THEN
        SELECT 'Buku tidak ditemukan' AS pesan;
    ELSEIF (stok_sekarang + p_perubahan) < 0 THEN
        SELECT CONCAT('Stok tidak cukup. Stok saat ini: ', stok_sekarang) AS pesan;
    ELSE
        UPDATE buku
        SET stok = stok + p_perubahan
        WHERE id_buku = p_id_buku;

        SELECT
            p_id_buku AS id_buku,
            stok_sekarang AS stok_lama,
            (stok_sekarang + p_perubahan) AS stok_baru,
            'Stok berhasil diupdate' AS pesan;
    END IF;
END$$


-- ------------------------------------------------------------
-- [SP 5] Cari buku berdasarkan keyword (judul/pengarang)
-- Cara pakai: CALL sp_cari_buku('PHP');
-- ------------------------------------------------------------
CREATE PROCEDURE sp_cari_buku(
    IN p_keyword VARCHAR(100)
)
BEGIN
    SELECT
        b.id_buku, b.judul, b.pengarang,
        k.nama_kategori AS kategori,
        p.nama_penerbit AS penerbit,
        r.kode_rak,
        b.harga, b.stok
    FROM buku b
    JOIN kategori_buku k ON b.id_kategori = k.id_kategori
    JOIN penerbit      p ON b.id_penerbit = p.id_penerbit
    LEFT JOIN rak      r ON b.id_rak = r.id_rak
    WHERE b.deleted_at IS NULL
      AND (
          b.judul     LIKE CONCAT('%', p_keyword, '%') OR
          b.pengarang LIKE CONCAT('%', p_keyword, '%')
      )
    ORDER BY b.judul;
END$$


-- ------------------------------------------------------------
-- [SP 6] Laporan stok — tampilkan buku yang perlu restocking
-- Cara pakai: CALL sp_laporan_restocking(5);
-- ------------------------------------------------------------
CREATE PROCEDURE sp_laporan_restocking(
    IN p_batas_stok INT  -- tampilkan buku yang stoknya <= nilai ini
)
BEGIN
    SELECT
        b.id_buku, b.judul, b.pengarang,
        k.nama_kategori AS kategori,
        r.kode_rak,
        b.stok,
        (p_batas_stok - b.stok) AS kekurangan_stok
    FROM buku b
    JOIN kategori_buku k ON b.id_kategori = k.id_kategori
    LEFT JOIN rak      r ON b.id_rak = r.id_rak
    WHERE b.deleted_at IS NULL
      AND b.stok <= p_batas_stok
    ORDER BY b.stok ASC;
END$$


-- ------------------------------------------------------------
-- [SP 7] Pindahkan buku ke rak lain
-- Cara pakai: CALL sp_pindah_rak(2, 3);  -- buku id 2 pindah ke rak id 3
-- ------------------------------------------------------------
CREATE PROCEDURE sp_pindah_rak(
    IN p_id_buku INT,
    IN p_id_rak  INT
)
BEGIN
    DECLARE rak_lama INT;
    DECLARE kode_baru VARCHAR(10);

    SELECT id_rak INTO rak_lama FROM buku
    WHERE id_buku = p_id_buku AND deleted_at IS NULL;

    SELECT kode_rak INTO kode_baru FROM rak
    WHERE id_rak = p_id_rak AND deleted_at IS NULL;

    IF rak_lama IS NULL THEN
        SELECT 'Buku tidak ditemukan' AS pesan;
    ELSEIF kode_baru IS NULL THEN
        SELECT 'Rak tujuan tidak ditemukan' AS pesan;
    ELSE
        UPDATE buku SET id_rak = p_id_rak
        WHERE id_buku = p_id_buku;

        SELECT
            p_id_buku AS id_buku,
            rak_lama  AS rak_lama,
            p_id_rak  AS rak_baru,
            kode_baru AS kode_rak_baru,
            'Buku berhasil dipindahkan' AS pesan;
    END IF;
END$$


-- ------------------------------------------------------------
-- [SP 8] Soft delete RAK (hanya jika rak kosong)
-- Cara pakai: CALL sp_hapus_rak(5);
-- ------------------------------------------------------------
CREATE PROCEDURE sp_hapus_rak(
    IN p_id_rak INT
)
BEGIN
    DECLARE jumlah_buku INT;

    SELECT COUNT(*) INTO jumlah_buku
    FROM buku
    WHERE id_rak = p_id_rak AND deleted_at IS NULL;

    IF jumlah_buku > 0 THEN
        SELECT CONCAT('Rak masih berisi ', jumlah_buku, ' buku. Pindahkan dulu sebelum menghapus rak.') AS pesan;
    ELSE
        UPDATE rak SET deleted_at = CURRENT_TIMESTAMP
        WHERE id_rak = p_id_rak;

        SELECT p_id_rak AS id_rak, 'Rak berhasil dihapus (soft delete)' AS pesan;
    END IF;
END$$

DELIMITER ;
