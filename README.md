# Database-struk-retail-miniso-mysql
Perancangan database struk belanja toko retail Miniso dengan MySQL (normalisasi UNF-3NF, ERD, query)

📌 Project Overview

Proyek ini merupakan tugas besar mata kuliah Praktikum Basis Data yang berfokus pada perancangan dan implementasi database relasional untuk sistem pencatatan struk belanja toko retail MINISO.

Database dirancang untuk mengelola informasi perusahaan, cabang toko, kasir, produk, tagihan, dan pembayaran. Proyek ini menerapkan konsep Relational Database Management System (RDBMS), normalisasi data, serta penggunaan SQL untuk mengelola dan mengambil informasi dari database.

🎯 Project Objectives

Merancang struktur database relasional berdasarkan kebutuhan transaksi toko retail.

Menerapkan normalisasi database dari Unnormalized Form (UNF) hingga Third Normal Form (3NF).

Menentukan Primary Key (PK) dan Foreign Key (FK) untuk menjaga integritas serta konsistensi data.

Mengimplementasikan perintah SQL untuk membuat, mengelola, dan mengambil data.

Memahami hubungan antarentitas melalui Entity Relationship Diagram (ERD).

🛠️ Tools & Technologies

MySQL / MariaDB – Relational Database Management System.

SQL – Database definition, manipulation, and querying.

DBeaver – Database management and query execution.

phpMyAdmin – Database administration.

XAMPP – Local server environment.

🗂️ Database Structure

Database menggunakan nama strukminiso dan terdiri dari 6 tabel utama:

Table

Description

perusahaan : Menyimpan informasi identitas dan kontak perusahaan.

cabang : Menyimpan informasi lokasi dan kode pos cabang toko.

kasir : Menyimpan identitas dan nomor kasir.

produk : Menyimpan informasi produk, harga, dan diskon.

tagihan : Menyimpan detail tagihan, kuantitas, harga, pajak, dan produk terkait.

pembayaran : Menyimpan informasi pembayaran, tanggal, waktu, uang bayar, kembalian, kasir, dan cabang.

Entity Relationships : Relasi antartabel dibangun menggunakan Primary Key dan Foreign Key:

perusahaan → cabang

produk → tagihan

tagihan → pembayaran

kasir → pembayaran

cabang → pembayaran

Relasi tersebut menghubungkan data master dengan data transaksi agar informasi dapat dikelola secara terstruktur.

📊 Database Normalization

Perancangan database melalui beberapa tahapan normalisasi:

UNF (Unnormalized Form): Mengidentifikasi seluruh atribut dari data struk belanja.

1NF (First Normal Form): Menyusun data agar setiap atribut memiliki nilai atomik.

2NF (Second Normal Form): Memisahkan atribut berdasarkan ketergantungan terhadap primary key.

3NF (Third Normal Form): Mengorganisasi tabel untuk mengurangi ketergantungan transitif.

Hasil normalisasi digunakan sebagai dasar pembentukan enam tabel relasional.

💻 SQL Implementation

Proyek ini menerapkan beberapa operasi dan konsep SQL, antara lain:

1. Data Definition Language (DDL)

CREATE TABLE

ALTER TABLE

DROP TABLE

2. Data Manipulation Language (DML)

INSERT

UPDATE

DELETE

3. Data Query Language (DQL)

SELECT

DISTINCT

GROUP BY

HAVING

Aggregate Functions

Alias

4. Data Filtering & Relationships

WHERE

AND, OR, NOT

LIKE, BETWEEN

ORDER BY

INNER JOIN

LEFT JOIN

RIGHT JOIN

📌 Project Information

Project: Database Relasional Struk Belanja Toko Retail MINISO

Course: Praktikum Basis Data

Institution: Universitas Pancasila

Academic Year: 2024/2025

Project Type: Individual Academic Project

👩‍💻 Author

Alyshia Cagivani Yasmin

Information Technology Student | Data Analyst Enthusiast
