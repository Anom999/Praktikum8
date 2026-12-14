CREATE DATABASE crud_buku;
USE crud_buku;

CREATE TABLE kategori (
    id   INT UNSIGNED NOT NULL AUTO_INCREMENT,
    nama VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

INSERT INTO kategori (nama) VALUES
    ('Novel'),
    ('Pengembangan Diri'),
    ('Teknologi');

CREATE TABLE buku (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    judul       VARCHAR(150) NOT NULL,
    penulis     VARCHAR(100) NOT NULL,
    tahun       INT NOT NULL,
    stok        INT NOT NULL,
    kategori_id INT UNSIGNED NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (kategori_id) REFERENCES kategori (id) ON DELETE SET NULL
);

INSERT INTO buku (judul, penulis, tahun, stok, kategori_id) VALUES
    ('Laskar Pelangi', 'Andrea Hirata', 2005, 5, 1),
    ('Bumi Manusia', 'Pramoedya A. Toer', 1980, 3, 1),
    ('Filosofi Teras', 'Henry Manampiring', 2018, 4, 2),
    ('Clean Code', 'Robert C. Martin', 2008, 6, 3),
    ('Atomic Habits', 'James Clear', 2018, 7, 2),
    ('Cantik Itu Luka', 'Eka Kurniawan', 2002, 4, 1),
    ('The Pragmatic Programmer', 'Andrew Hunt & David Thomas', 1999, 3, 3),
    ('Laut Bercerita', 'Leila S. Chudori', 2017, 5, 1);