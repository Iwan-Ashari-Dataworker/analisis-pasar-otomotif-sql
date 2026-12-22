CREATE TABLE clean_automobile AS
WITH tahap_1_bersihkan_tanda_tanya AS (
    SELECT 
        CAST(symboling AS INTEGER) AS symboling,
        CAST(NULLIF("normalized-losses", '?') AS INTEGER) AS normalized_losses,
        INITCAP(TRIM(make)) AS merk,
        TRIM("fuel-type") AS tipe_bahan_bakar,
        TRIM(aspiration) AS aspirasi_mesin,
        NULLIF("num-of-doors", '?') AS jumlah_pintu,
        TRIM("body-style") AS tipe_bodi,
        TRIM("drive-wheels") AS penggerak_roda,
        TRIM("engine-location") AS lokasi_mesin,
        CAST("wheel-base" AS NUMERIC) AS wheel_base,
        CAST(length AS NUMERIC) AS panjang,
        CAST(width AS NUMERIC) AS lebar,
        CAST(height AS NUMERIC) AS tinggi,
        CAST("curb-weight" AS INTEGER) AS berat_kosong,
        TRIM("engine-type") AS tipe_mesin,
        TRIM("num-of-cylinders") AS jumlah_silinder,
        CAST("engine-size" AS INTEGER) AS kapasitas_mesin,
        TRIM("fuel-system") AS sistem_bahan_bakar,
        CAST(NULLIF(bore, '?') AS NUMERIC) AS bore,
        CAST(NULLIF(stroke, '?') AS NUMERIC) AS stroke,
        CAST("compression-ratio" AS NUMERIC) AS rasio_kompresi,
        CAST(NULLIF(horsepower, '?') AS INTEGER) AS tenaga_kuda,
        CAST(NULLIF("peak-rpm", '?') AS INTEGER) AS peak_rpm,
        CAST("city-mpg" AS INTEGER) AS konsumsi_bbm_kota,
        CAST("highway-mpg" AS INTEGER) AS konsumsi_bbm_tol,
        CAST(NULLIF(price, '?') AS NUMERIC) AS harga
    FROM raw_automobile
)

SELECT 
    symboling,
    normalized_losses,
    merk,
    tipe_bahan_bakar,
    aspirasi_mesin,
    COALESCE(jumlah_pintu, 'four') AS jumlah_pintu,
    tipe_bodi,
    penggerak_roda,
    lokasi_mesin,
    wheel_base,
    panjang,
    lebar,
    tinggi,
    berat_kosong,
    tipe_mesin,
    jumlah_silinder,
    kapasitas_mesin,
    sistem_bahan_bakar,
    bore,
    stroke,
    rasio_kompresi,
    tenaga_kuda,
    peak_rpm,
    konsumsi_bbm_kota,
    konsumsi_bbm_tol,
    harga
FROM tahap_1_bersihkan_tanda_tanya
WHERE harga IS NOT NULL;
SELECT COUNT(*) FROM clean_automobile;
