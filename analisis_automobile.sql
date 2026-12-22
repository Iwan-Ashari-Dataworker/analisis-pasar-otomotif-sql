SELECT 
    merk,
    COUNT(*) AS jumlah_model,
    MIN(harga) AS harga_terendah,
    MAX(harga) AS harga_tertinggi,
    ROUND(AVG(harga), 0) AS rata_rata_harga
FROM clean_automobile
GROUP BY merk
ORDER BY rata_rata_harga DESC
LIMIT 10;
SELECT 
    tipe_bahan_bakar,
    COUNT(*) AS total_unit,
    ROUND(AVG(konsumsi_bbm_kota), 1) AS rata_rata_mpg_kota,
    ROUND(AVG(konsumsi_bbm_tol), 1) AS rata_rata_mpg_tol,
    ROUND(AVG(harga), 0) AS rata_rata_harga
FROM clean_automobile
GROUP BY tipe_bahan_bakar;
SELECT 
    CASE 
        WHEN harga < 10000 THEN '1. Ekonomis (< $10.000)'
        WHEN harga BETWEEN 10000 AND 20000 THEN '2. Menengah ($10.000 - $20.000)'
        ELSE '3. Mewah (> $20.000)'
    END AS segmen_pasar,
    COUNT(*) AS jumlah_mobil,
    ROUND(AVG(tenaga_kuda), 0) AS rata_rata_hp,
    ROUND(AVG(kapasitas_mesin), 0) AS rata_rata_cc
FROM clean_automobile
GROUP BY segmen_pasar
ORDER BY segmen_pasar;
WITH peringkat_bodi AS (
    SELECT 
        tipe_bodi,
        merk,
        tenaga_kuda,
        harga,
        DENSE_RANK() OVER(PARTITION BY tipe_bodi ORDER BY harga DESC) AS peringkat
    FROM clean_automobile
)
SELECT 
    tipe_bodi,
    peringkat,
    merk,
    tenaga_kuda,
    harga
FROM peringkat_bodi
WHERE peringkat <= 2
ORDER BY tipe_bodi, peringkat;


