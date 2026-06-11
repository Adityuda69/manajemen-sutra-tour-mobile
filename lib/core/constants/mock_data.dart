class MockData {
  MockData._();

  // ---------------------------------------------------------------------------
  // Statistik Dashboard
  // ---------------------------------------------------------------------------
  static const int totalJamaah = 124;
  static const int jamaahAktif = 98;
  static const int dokumenPending = 12;
  static const int pembayaranPending = 7;

  // ---------------------------------------------------------------------------
  // 5 Jamaah Terbaru (untuk dashboard)
  // ---------------------------------------------------------------------------
  static const List<Map<String, String>> jamaahTerbaru = [
    {'nama': 'Ahmad Fauzi', 'paket': 'Umrah', 'statusPembayaran': 'Lunas'},
    {'nama': 'Siti Rahayu', 'paket': 'Haji', 'statusPembayaran': 'DP'},
    {
      'nama': 'Budi Santoso',
      'paket': 'Umrah',
      'statusPembayaran': 'Belum Bayar',
    },
    {'nama': 'Nur Hidayah', 'paket': 'Umrah', 'statusPembayaran': 'Lunas'},
    {'nama': 'Hendra Wijaya', 'paket': 'Haji', 'statusPembayaran': 'DP'},
  ];

  // ---------------------------------------------------------------------------
  // 10 Mock Jamaah lengkap (untuk fitur manajemen jamaah)
  // ---------------------------------------------------------------------------
  static final List<Map<String, dynamic>> daftarJamaah = [
    {
      'id': 'JM001',
      'namaLengkap': 'Ahmad Fauzi',
      'nik': '3201011234560001',
      'noHp': '08123456789',
      'noPaspor': 'A1234567',
      'alamat': 'Jl. Merdeka No. 10, Bandung',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-03-15',
      'statusPembayaran': 'Lunas',
      'statusDokumen': 'Lengkap',
    },
    {
      'id': 'JM002',
      'namaLengkap': 'Siti Rahayu',
      'nik': '3201019876540002',
      'noHp': '08234567890',
      'noPaspor': 'B2345678',
      'alamat': 'Jl. Sudirman No. 22, Jakarta',
      'paket': 'Haji',
      'tanggalKeberangkatan': '2025-06-01',
      'statusPembayaran': 'DP',
      'statusDokumen': 'Pending',
    },
    {
      'id': 'JM003',
      'namaLengkap': 'Budi Santoso',
      'nik': '3201025678900003',
      'noHp': '08345678901',
      'noPaspor': 'C3456789',
      'alamat': 'Jl. Ahmad Yani No. 5, Surabaya',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-04-10',
      'statusPembayaran': 'Belum Bayar',
      'statusDokumen': 'Kurang',
    },
    {
      'id': 'JM004',
      'namaLengkap': 'Nur Hidayah',
      'nik': '3201031122330004',
      'noHp': '08456789012',
      'noPaspor': 'D4567890',
      'alamat': 'Jl. Diponegoro No. 8, Yogyakarta',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-03-20',
      'statusPembayaran': 'Lunas',
      'statusDokumen': 'Lengkap',
    },
    {
      'id': 'JM005',
      'namaLengkap': 'Hendra Wijaya',
      'nik': '3201044433220005',
      'noHp': '08567890123',
      'noPaspor': 'E5678901',
      'alamat': 'Jl. Gatot Subroto No. 15, Semarang',
      'paket': 'Haji',
      'tanggalKeberangkatan': '2025-06-15',
      'statusPembayaran': 'DP',
      'statusDokumen': 'Lengkap',
    },
    {
      'id': 'JM006',
      'namaLengkap': 'Dewi Lestari',
      'nik': '3201055566770006',
      'noHp': '08678901234',
      'noPaspor': 'F6789012',
      'alamat': 'Jl. Pahlawan No. 3, Malang',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-05-05',
      'statusPembayaran': 'Lunas',
      'statusDokumen': 'Pending',
    },
    {
      'id': 'JM007',
      'namaLengkap': 'Rizky Ramadhan',
      'nik': '3201067788990007',
      'noHp': '08789012345',
      'noPaspor': 'G7890123',
      'alamat': 'Jl. Veteran No. 7, Medan',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-04-25',
      'statusPembayaran': 'Belum Bayar',
      'statusDokumen': 'Kurang',
    },
    {
      'id': 'JM008',
      'namaLengkap': 'Aisyah Putri',
      'nik': '3201089900110008',
      'noHp': '08890123456',
      'noPaspor': 'H8901234',
      'alamat': 'Jl. Sultan Agung No. 11, Makassar',
      'paket': 'Haji',
      'tanggalKeberangkatan': '2025-06-20',
      'statusPembayaran': 'Lunas',
      'statusDokumen': 'Lengkap',
    },
    {
      'id': 'JM009',
      'namaLengkap': 'Fajar Hidayat',
      'nik': '3201091122330009',
      'noHp': '08901234567',
      'noPaspor': 'I9012345',
      'alamat': 'Jl. Imam Bonjol No. 19, Padang',
      'paket': 'Umrah',
      'tanggalKeberangkatan': '2025-03-30',
      'statusPembayaran': 'DP',
      'statusDokumen': 'Lengkap',
    },
    {
      'id': 'JM010',
      'namaLengkap': 'Maharani Sari',
      'nik': '3201103344550010',
      'noHp': '08112345678',
      'noPaspor': 'J0123456',
      'alamat': 'Jl. Hayam Wuruk No. 30, Denpasar',
      'paket': 'Haji',
      'tanggalKeberangkatan': '2025-07-01',
      'statusPembayaran': 'Belum Bayar',
      'statusDokumen': 'Kurang',
    },
  ];
}
