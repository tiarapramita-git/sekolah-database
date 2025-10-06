-- Semua siswa
SELECT * FROM siswa ORDER BY id;

-- Siswa jurusan IPA
SELECT id, nama FROM siswa WHERE jurusan = 'IPA' ORDER BY id;

-- Rata-rata nilai tiap siswa
SELECT s.id, s.nama, AVG(n.nilai) AS rata_rata_nilai, COUNT(n.id) AS jumlah_mapel
FROM siswa s
JOIN nilai n ON s.id = n.siswa_id
GROUP BY s.id, s.nama
ORDER BY rata_rata_nilai DESC;
