CREATE DATABASE foy3;


USE foy3;


CREATE TABLE birimler (
    birim_id INT PRIMARY KEY,
    birim_ad NVARCHAR(50) NOT NULL
);

CREATE TABLE calisanlar (
    calisan_id INT PRIMARY KEY,
    ad NVARCHAR(50),
    soyad NVARCHAR(50),
    maas INT,
    katilmaTarihi DATETIME,
    calisan_birim_id INT,
    FOREIGN KEY (calisan_birim_id) REFERENCES birimler(birim_id)
);

CREATE TABLE ikramiye (
    ikramiye_calisan_id INT,
    ikramiye_ucret INT,
    ikramiye_tarih DATETIME,
    FOREIGN KEY (ikramiye_calisan_id) REFERENCES calisanlar(calisan_id)
);

CREATE TABLE unvan (
    unvan_calisan_id INT,
    unvan_calisan NVARCHAR(50),
    unvan_tarih DATETIME,
    FOREIGN KEY (unvan_calisan_id) REFERENCES calisanlar(calisan_id)
);

INSERT INTO birimler (birim_id, birim_ad) VALUES
(1, 'Yazılım'),
(2, 'Donanım'),
(3, 'Güvenlik');

INSERT INTO calisanlar (calisan_id, ad, soyad, maas, katilmaTarihi, calisan_birim_id) VALUES
(1, 'İsmail', 'İçeri', 100000, '2014-02-10', 1),
(2, 'Hami', 'Saltmış', 80000, '2014-06-10', 1),
(3, 'Dumuş', 'Şahin', 90000, '2014-02-10', 2),
(4, 'Kağan', 'Yazar', 55000, '2014-02-09', 3),
(5, 'Meryem', 'Soydal', 75000, '2014-01-11', 2),
(6, 'Duygu', 'Akeşhir', 20000, '2014-01-10', 2),
(7, 'Kübra', 'Seyhan', 45000, '2014-04-11', 3),
(8, 'Gülcan', 'Yıldız', 90000, '2014-04-11', 3);

INSERT INTO ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih) VALUES
(1, 5000, '2016-02-20'),
(2, 3000, '2016-02-20'),
(3, 4000, '2016-02-20'),
(4, 4500, '2016-02-20'),
(5, 3500, '2016-06-11');

INSERT INTO unvan (unvan_calisan_id, unvan_calisan, unvan_tarih) VALUES
(1, 'Yönetici', '2016-02-20'),
(2, 'Personel', '2016-06-11'),
(3, 'Personel', '2016-06-11'),
(4, 'Müdür', '2016-06-11'),
(5, 'Yönetici Yardımcısı', '2016-06-11'),
(6, 'Personel', '2016-06-11'),
(7, 'Takım Lideri', '2016-06-11'),
(8, 'Takım Lideri', '2016-06-11');

-- Soru 3
SELECT calisanlar.ad, calisanlar.soyad, calisanlar.maas
FROM calisanlar
LEFT JOIN birimler ON calisanlar.calisan_birim_id = birimler.birim_id
WHERE birimler.birim_ad = 'Yazılım' OR birimler.birim_ad = 'Donanım'
ORDER BY calisanlar.ad;

-- Soru 4
SELECT ad, soyad, maas
FROM calisanlar
WHERE maas = (SELECT MAX(maas) FROM calisanlar);

-- Soru 5
SELECT b.birim_ad, 
(SELECT COUNT(*) FROM calisanlar c WHERE c.calisan_birim_id = b.birim_id) AS calisan_sayisi
FROM birimler b;

-- Soru 6
SELECT unvan_calisan, COUNT(unvan_calisan_id) AS sayi
FROM unvan
WHERE unvan_calisan_id IN (SELECT unvan_calisan_id FROM unvan)
GROUP BY unvan_calisan
HAVING COUNT(unvan_calisan_id) > 1
ORDER BY sayi DESC;

-- Soru 7
SELECT ad, soyad, maas
FROM calisanlar
WHERE maas BETWEEN 50000 AND 100000;

-- Soru 8
SELECT c.ad, c.soyad, b.birim_ad, u.unvan_calisan, i.ikramiye_ucret
FROM calisanlar c
LEFT JOIN birimler b ON c.calisan_birim_id = b.birim_id
LEFT JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
LEFT JOIN ikramiye i ON c.calisan_id = i.ikramiye_calisan_id
WHERE i.ikramiye_ucret IS NOT NULL;

-- Soru 9
SELECT c.ad, c.soyad, u.unvan_calisan
FROM calisanlar c
LEFT JOIN unvan u ON c.calisan_id = u.unvan_calisan_id
WHERE u.unvan_calisan IN ('Yönetici', 'Müdür');

-- Soru 10
SELECT c.ad, c.soyad, c.maas, b.birim_ad
FROM calisanlar c
LEFT JOIN birimler b ON c.calisan_birim_id = b.birim_id
WHERE c.maas = (
    SELECT MAX(c2.maas)
    FROM calisanlar c2
    WHERE c2.calisan_birim_id = c.calisan_birim_id
);
