USE db_kasir_kafe

INSERT INTO users (nama_lengkap, username, password_hash,
ROLE, is_active) VALUES
('Zaky Zapawira', 'Zaky', 'hash_zaky_ganti_nanti',
'admin', 1),
('Tri Yuliyanto', 'Tri', 'hash_tri_ganti_nanti',
'kasir', 1); 

INSERT	INTO kategori_menu (nama_kategori) VALUES
('Kopi'),
('Non-Kopi'),
('Makanan Ringan');

INSERT INTO menu (id_kategori, kode_menu, nama_menu,
harga, stok, is_available) VALUES
(1, 'KP-01', 'Kopi Susu Gula Aren', 18000.00, 40, 1),
(1, 'KP-02', 'Americano', 15000.00, 50, 1),
(2, 'NK-01', 'Matcha Latte', 22000.00, 30, 1),
(3, 'MK-01', 'Brownies', 20000.00, 20, 1);

INSERT INTO transaksi (kode_struk, user_id, tanggal_transaksi,
nomor_meja, metode_bayar, subtotal, diskon, pajak,
total_bayar, uang_diterima, kembalian, STATUS) VALUES
('INV-20261224-001', 2, '2026-12-24 14:40:00', 'M04',
'Tunai', 33000.00, 0.00, 0.00, 33000.00, 50000.00,
17000.00, 'selesai'),
('INV-20261224-002', 2, '2026-12-24 14:40:00', NULL,
'Ewallet', 22000.00, 0.00, 0.00, 22000.00, 22000.00,
0.00, 'selesai');

INSERT INTO detail_transaksi (id_transaksi, id_menu, qty,
harga_satuan, subtotal_item, catatan) VALUES
(1, 1, 1, 18000.00, 18000.00, 'Less ice'),
(1, 2, 1, 15000.00, 15000.00, NULL),
(2, 3, 1, 22000.00, 22000.00, 'Take away');
