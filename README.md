# Tugas 1

## 1.1 Total buku seluruhnya
``` sql 
SELECT COUNT(*) AS total_buku
FROM buku;
```

![gambar 1](ssfoto/1.1.png)

## 1.2 Total nilai inventaris (sum harga × stok)
``` sql 
SELECT SUM(harga * stok) AS total_nilai_inventaris
FROM buku;
```

![gambar 2](ssfoto/1.2.png)

## 1.3 Rata-rata harga buku
``` sql 
SELECT AVG(harga) AS rata_rata_harga
FROM buku;
```

![gambar 3](ssfoto/1.3.png)

## 1.4 Buku termahal (tampilkan judul dan harga)
``` sql 
SELECT judul, harga
FROM buku
ORDER BY harga DESC
LIMIT 1;
```

![gambar 4](ssfoto/1.4.png)

## 1.5 Buku dengan stok terbanyak
``` sql 
SELECT judul, stok
FROM buku
ORDER BY stok DESC
LIMIT 1;
```

![gambar 5](ssfoto/1.5.png)

## 2.1 Semua buku kategori Programming dengan harga < 100.000
```sql
SELECT *
FROM buku
WHERE kategori = 'Programming'
  AND harga < 100000;
```

![gambar 6](ssfoto/2.1.png)

## 2.2 Buku yang judulnya mengandung kata "PHP" atau "MySQL"
```sql
SELECT *
FROM buku
WHERE judul LIKE '%PHP%'
   OR judul LIKE '%MySQL%';
```

![gambar 7](ssfoto/2.2.png)

## 2.3 Buku yang terbit tahun 2024
```sql
SELECT *
FROM buku
WHERE tahun_terbit = 2024;
```

![gambar 8](ssfoto/2.3.png)

## 2.4 Buku yang stoknya antara 5 sampai 10
```sql
SELECT *
FROM buku
WHERE stok BETWEEN 5 AND 10;
```

![gambar 9](ssfoto/2.4.png)

## 2.5 Buku yang pengarangnya "Budi Raharjo"
```sql
SELECT *
FROM buku
WHERE pengarang = 'Budi Raharjo';
```

![gambar 10](ssfoto/2.5.png)

## 3.1 Jumlah buku per kategori beserta total stok per kategori
```sql
SELECT
    kategori,
    COUNT(*) AS jumlah_judul,
    SUM(stok) AS total_stok
FROM buku
GROUP BY kategori
ORDER BY jumlah_judul DESC;
```

![gambar 11](ssfoto/3.1.png)

## 3.2 Rata-rata harga buku per kategori
```sql
SELECT
    kategori,
    ROUND(AVG(harga), 2) AS rata_rata_harga
FROM buku
GROUP BY kategori
ORDER BY rata_rata_harga DESC;
```

![gambar 12](ssfoto/3.2.png)

## 3.3 Kategori dengan total nilai inventaris terbesar
```sql
SELECT
    kategori,
    SUM(harga * stok) AS total_nilai_inventaris
FROM buku
GROUP BY kategori
ORDER BY total_nilai_inventaris DESC
LIMIT 1;
```

![gambar 13](ssfoto/3.3.png)

## 4.1 Naikkan harga semua buku kategori Programming sebesar 5%
```sql
UPDATE buku
SET harga = harga * 1.05
WHERE kategori = 'Programming';
```

![gambar 14](ssfoto/4.1.png)

## 4.2 Tambah stok 10 untuk semua buku yang stoknya < 5
```sql
UPDATE buku
SET stok = stok + 10
WHERE stok < 5;
```

![gambar 15](ssfoto/4.2.png)

## 5.1 Daftar buku yang perlu restocking (stok < 5)
```sql
SELECT
    id_buku,
    judul,
    pengarang,
    kategori,
    stok
FROM buku
WHERE stok < 5
ORDER BY stok ASC;
```

![gambar 16](ssfoto/5.1.png)

## 5.2 Top 5 buku termahal
```sql
SELECT
    judul,
    pengarang,
    kategori,
    harga
FROM buku
ORDER BY harga DESC
LIMIT 5;
```

![gambar 17](ssfoto/5.2.png)


# Tugas 2

## 1. BUAT TABEL KATEGORI_BUKU
```sql
CREATE TABLE IF NOT EXISTS kategori_buku (
    id_kategori   INT AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(50)  NOT NULL UNIQUE,
    deskripsi     TEXT,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

![gambar 18](ssfoto/6.png)

## 2. BUAT TABEL PENERBIT
```sql
CREATE TABLE IF NOT EXISTS penerbit (
    id_penerbit   INT AUTO_INCREMENT PRIMARY KEY,
    nama_penerbit VARCHAR(100) NOT NULL,
    alamat        TEXT,
    telepon       VARCHAR(15),
    email         VARCHAR(100),
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

![gambar 19](ssfoto/7.png)

## 3. BUAT TABEL BUKU BARU (dengan FOREIGN KEY)
```sql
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
```

![gambar 20](ssfoto/8.png)

## 4. ISI DATA KATEGORI (minimal 5)
```sql
INSERT INTO kategori_buku (nama_kategori, deskripsi) VALUES
('Programming',    'Buku tentang pemrograman, algoritma, dan pengembangan perangkat lunak'),
('Database',       'Buku tentang sistem basis data, SQL, dan manajemen data'),
('Jaringan',       'Buku tentang jaringan komputer, protokol, dan keamanan jaringan'),
('Desain Web',     'Buku tentang HTML, CSS, UI/UX, dan pengembangan web frontend'),
('Sistem Operasi', 'Buku tentang Linux, Windows, dan manajemen sistem operasi');
```

![gambar 21](ssfoto/9.png)

## 5. ISI DATA PENERBIT (minimal 5)
```sql
INSERT INTO penerbit (nama_penerbit, alamat, telepon, email) VALUES
('Informatika',       'Jl. Pasir Kaliki No. 25, Bandung',         '022-6012108',  'info@informatika.co.id'),
('Andi Publisher',    'Jl. Beo No. 38-40, Yogyakarta',            '0274-560858',  'info@andipublisher.com'),
('Elex Media',        'Jl. Palmerah Barat No. 29-37, Jakarta',    '021-5300575',  'info@elexmedia.id'),
('Gramedia Pustaka',  'Jl. Palmerah Selatan No. 22, Jakarta',     '021-5300955',  'info@gramedia.com'),
('Deepublish',        'Jl. Rajawali No. 14, Yogyakarta',          '0274-2801000', 'cs@deepublish.co.id');
```

![gambar 22](ssfoto/10.png)

## 6.  ISI DATA BUKU (minimal 15 buku, pakai id relasi)
```sql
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

```

![gambar 23](ssfoto/11.png)

## 7.1 Tampilkan semua buku beserta nama kategori dan nama penerbit
```sql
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
```

![gambar 24](ssfoto/12.1.png)

## 7.2 Jumlah buku per kategori
```sql
SELECT
    k.nama_kategori,
    COUNT(b.id_buku) AS jumlah_buku
FROM kategori_buku k
LEFT JOIN buku b ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_buku DESC;
```

![gambar 25](ssfoto/12.2.png)

## 7.3 Jumlah buku per penerbit
```sql
SELECT
    p.nama_penerbit,
    COUNT(b.id_buku) AS jumlah_buku
FROM penerbit p
LEFT JOIN buku b ON p.id_penerbit = b.id_penerbit
GROUP BY p.id_penerbit, p.nama_penerbit
ORDER BY jumlah_buku DESC;
```

![gambar 26](ssfoto/12.3.png)

## 7.4 Detail lengkap buku: kategori + penerbit + info kontak penerbit
```sql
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
```

![gambar 27](ssfoto/12.4.png)

## ERD 

![gambar 28](ssfoto/ERD.png)
