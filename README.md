Analisis Pasar & Spesifikasi Otomotif Menggunakan PostgreSQL


Latar Belakang Proyek

Proyek ini bertujuan untuk membersihkan, menyusun struktur ulang, dan menganalisis dataset spesifikasi serta harga kendaraan bermotor (205 data awal) menggunakan PostgreSQL dan DBeaver. Fokus utama analisis adalah memahami posisi harga antar merek, efisiensi bahan bakar, segmentasi pasar, serta model unggulan di setiap kategori bodi kendaraan.

Struktur Repositori

• 01_data_cleaning.sql — Skrip audit kualitas data, penanganan nilai tidak valid (?), standardisasi nama kolom, konversi tipe data, dan pembuatan tabel permanen clean_automobile.
• 02_exploratory_analysis.sql — Kumpulan kueri analisis untuk menjawab 4 pertanyaan bisnis utama.

Proses Pembersihan Data (Data Cleaning)

Dataset mentah (raw_automobile) memiliki beberapa kendala kualitas data yang diselesaikan sebelum tahap analisis:
1. Audit & Penanganan Karakter Tidak Valid: Mengubah karakter tanda tanya (?) pada kolom numerik dan kategori menjadi nilai NULL yang sah menggunakan fungsi NULLIF().
2. Konversi Tipe Data: Mengubah kolom spesifikasi seperti price, horsepower, bore, dan stroke dari format teks (VARCHAR) menjadi tipe numerik (INTEGER dan NUMERIC) menggunakan CAST().
3. Standardisasi Penamaan & Teks: Merapikan spasi berlebih dan kapitalisasi pada nama merek menggunakan INITCAP(TRIM()), serta menyelaraskan seluruh judul kolom ke format snake_case.
4. Imputasi & Penyaringan Data:
	• Mengisi 2 nilai kosong pada kolom jumlah_pintu menggunakan nilai modus ('four') melalui fungsi COALESCE().
	• Menyaring keluar 4 baris kendaraan yang tidak memiliki data harga valid (WHERE harga IS NOT NULL), sehingga menyisakan 201 data valid di tabel clean_automobile.

Pertanyaan Bisnis & Temuan Utama (Key Insights)


1. Merek dengan Rata-Rata Harga Tertinggi (Top 10)

• Teknik SQL: GROUP BY, MIN(), MAX(), AVG(), ORDER BY, LIMIT.
• Temuan: Merek kelas atas seperti Jaguar, Mercedes-Benz, dan Porsche mendominasi posisi teratas dengan rata-rata harga di atas $30.000, sementara merek asal Jepang (seperti Honda, Toyota, dan Nissan) memiliki variasi model terbanyak di rentang harga yang lebih terjangkau.
### 1. Merek dengan Rata-Rata Harga Tertinggi (Top 10)
* **Temuan:** ...

![Top 10 Merek Termahal](grafik_1_top_merk.png)

2. Perbandingan Efisiensi BBM & Harga: Bensin (Gas) vs Diesel

• Teknik SQL: Agregasi bersyarat berdasarkan tipe_bahan_bakar.
• Temuan: Kendaraan berbahan bakar diesel terbukti lebih irit konsumsi bahan bakarnya (rata-rata efisiensi city dan highway MPG lebih tinggi) dibandingkan kendaraan bensin, namun memiliki rata-rata harga jual awal yang lebih tinggi.
![Efisiensi BBM](grafik_2_efisiensi_bbm.png)

3. Segmentasi Pasar Berdasarkan Kelas Harga

• Teknik SQL: Logika kondisional CASE WHEN ... THEN ... END.
• Temuan: Mayoritas unit kendaraan berada pada segmen Ekonomis (< $10.000) dan Menengah ($10.000 – $20.000). Terdapat korelasi positif yang jelas antara kenaikan segmen harga dengan peningkatan rata-rata kapasitas mesin (cc) serta tenaga kuda (horsepower).
![Segmentasi Pasar](grafik_3_segmen_pasar.png)

4. Top 2 Model Termahal di Setiap Jenis Bodi

• Teknik SQL: Common Table Expression (WITH) dan Window Function (DENSE_RANK() OVER(PARTITION BY ...)).
• Temuan: Berhasil memetakan dua model dengan harga tertinggi di masing-masing dari 5 kategori bodi (sedan, hatchback, wagon, convertible, dan hardtop) untuk mengidentifikasi pemimpin harga di tiap kelas kendaraan.

| Tipe Bodi | Peringkat | Merek | Tenaga Kuda (HP) | Harga (USD) |
| :--- | :---: | :--- | :---: | :---: |
| Convertible | 1 | Mercedes-Benz | 155 | $35,056 |
| Convertible | 2 | Porsche | 207 | $37,028 |
| Hardtop | 1 | Mercedes-Benz | 184 | $45,400 |
| Hardtop | 2 | Porsche | 207 | $34,028 |
| Hatchback | 1 | Porsche | 288 | $31,400 |
| Hatchback | 2 | Nissan | 200 | $19,699 |
| Sedan | 1 | Mercedes-Benz | 184 | $40,960 |
| Sedan | 2 | Bmw | 182 | $41,315 |
| Wagon | 1 | Mercedes-Benz | 123 | $28,248 |
| Wagon | 2 | Volvo | 162 | $18,950 |

Cara Menjalankan Proyek

1. Impor dataset mentah ke dalam database PostgreSQL dengan nama tabel raw_automobile (seluruh kolom disetel sebagai VARCHAR).
2. Jalankan skrip 01_data_cleaning.sql di DBeaver untuk menghasilkan tabel clean_automobile.
3. Jalankan skrip 02_exploratory_analysis.sql untuk melihat seluruh tabel hasil analisis.
