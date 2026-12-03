
insert into kategori (nama_kategori) values
('Pupuk'),
('Pestisida'),
('Benih');


insert into role (nama_role) values
('admin'),
('petugas'),
('petani');


insert into alamat (jalan, desa, kecamatan, kabupaten) values
('Jl. Mawar No. 12',      'Antirogo',    'Sumbersari', 'Jember'),
('Jl. Melati No. 5',      'Kebonsari',   'Sumbersari', 'Jember'),
('Dusun Krajan RT 02/01', 'Rowotengah',  'Sumberbaru', 'Jember'),
('Jl. Gajah Mada No. 88', 'Jember Lor',  'Patrang',    'Jember'),
('Jl. Hayam Wuruk No. 21','Tegalgede',   'Sumbersari', 'Jember'),
('Jl. Raya Ambulu No. 7', 'Sabrang',     'Ambulu',     'Jember');


insert into pemasok (nama_pemasok, no_hp, id_alamat) values
('PT Tani Makmur', '081234560001', 4),
('CV Subur Jaya',  '081234560002', 5),
('UD Agro Sentosa','081234560003', 6);


insert into users (nama, username, password, no_hp, status, id_role, id_alamat) values
('Budi Santoso',  'budi',   'admin123', '082100000001', true, 1, 1),
('Siti Aminah',   'siti',   'petugas123','082100000002', true, 2, 2),
('Slamet Riyadi', 'slamet', 'petani123','082100000003', true, 3, 3),
('Wahyu Hidayat', 'wahyu',  'petani456','082100000004', true, 3, 3);


insert into barang (nama_barang, harga, satuan, stok, batas_minimum, id_kategori, id_pemasok) values
('Urea',                2500.00, 'kg',     450, 100, 1, 1),
('NPK Phonska',         2800.00, 'kg',     550, 100, 1, 1),
('Insektisida Decis',  85000.00, 'liter',   12,  15, 2, 2),
('Fungisida Dithane',  12000.00, 'sachet', 100,  30, 2, 2),
('Herbisida Roundup',  95000.00, 'liter',   30,  10, 2, 3),
('Benih Padi Inpari',  15000.00, 'kg',     200,  50, 3, 3);


insert into permintaan (jumlah, keperluan, tanggal, status, id_users, id_barang) values
(350, 'Pemupukan padi 5 ha',          '2026-11-03', 'selesai',   3, 1),
(50,  'Pemupukan jagung 1 ha',        '2026-11-06', 'selesai',   4, 2),
(5,   'Pengendalian wereng',          '2026-11-12', 'diproses',  3, 3),
(3,   'Pembersihan gulma sawah',      '2026-11-14', 'disetujui', 4, 5),
(20,  'Pencegahan jamur daun padi',   '2026-11-16', 'menunggu',  3, 4),
(500, 'Benih padi musim tanam baru',  '2026-11-18', 'ditolak',   4, 6);


insert into transaksi (jenis_transaksi, tanggal, id_users, id_permintaan) values
('masuk',  '2026-10-01', 2, null),
('masuk',  '2026-10-10', 2, null),
('masuk',  '2026-10-20', 2, null),
('keluar', '2026-11-05', 2, 1),
('keluar', '2026-11-08', 2, 2);


insert into detail_transaksi (jumlah, harga_satuan, tgl_kadaluwarsa, sisa, id_barang, id_transaksi) values
(500, 2500.00, '2027-10-01', 450, 1, 1), 
(400, 2800.00, '2027-08-15', 400, 2, 1),
(300, 2500.00, '2027-06-30',   0, 1, 2),
(12, 85000.00, '2027-03-01',  12, 3, 2),
(100,12000.00, '2027-01-20', 100, 4, 2),
(30, 95000.00, '2027-12-01',  30, 5, 3),
(200,15000.00, '2027-02-28', 200, 6, 3),
(200, 2800.00, '2027-05-10', 150, 2, 3),
(300, 2500.00, '2027-06-30',   0, 1, 4),
(50,  2500.00, '2027-10-01',   0, 1, 4),
(50,  2800.00, '2027-05-10',   0, 2, 5);
