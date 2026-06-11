enum PaketJamaah { haji, umrah }

enum StatusPembayaran { lunas, dp, belumBayar }

enum StatusDokumen { lengkap, pending, kurang }

extension PaketJamaahExt on PaketJamaah {
  String get label => switch (this) {
    PaketJamaah.haji => 'Haji',
    PaketJamaah.umrah => 'Umrah',
  };

  static PaketJamaah fromString(String s) => switch (s.toLowerCase()) {
    'haji' => PaketJamaah.haji,
    _ => PaketJamaah.umrah,
  };
}

extension StatusPembayaranExt on StatusPembayaran {
  String get label => switch (this) {
    StatusPembayaran.lunas => 'Lunas',
    StatusPembayaran.dp => 'DP',
    StatusPembayaran.belumBayar => 'Belum Bayar',
  };

  static StatusPembayaran fromString(String s) => switch (s.toLowerCase()) {
    'lunas' => StatusPembayaran.lunas,
    'dp' => StatusPembayaran.dp,
    _ => StatusPembayaran.belumBayar,
  };
}

extension StatusDokumenExt on StatusDokumen {
  String get label => switch (this) {
    StatusDokumen.lengkap => 'Lengkap',
    StatusDokumen.pending => 'Pending',
    StatusDokumen.kurang => 'Kurang',
  };

  static StatusDokumen fromString(String s) => switch (s.toLowerCase()) {
    'lengkap' => StatusDokumen.lengkap,
    'pending' => StatusDokumen.pending,
    _ => StatusDokumen.kurang,
  };
}

class Jamaah {
  const Jamaah({
    required this.id,
    required this.namaLengkap,
    required this.nik,
    required this.noHp,
    required this.noPaspor,
    required this.alamat,
    required this.paket,
    required this.tanggalKeberangkatan,
    required this.statusPembayaran,
    required this.statusDokumen,
  });

  final String id;
  final String namaLengkap;
  final String nik;
  final String noHp;
  final String noPaspor;
  final String alamat;
  final PaketJamaah paket;
  final DateTime tanggalKeberangkatan;
  final StatusPembayaran statusPembayaran;
  final StatusDokumen statusDokumen;

  Jamaah copyWith({
    String? id,
    String? namaLengkap,
    String? nik,
    String? noHp,
    String? noPaspor,
    String? alamat,
    PaketJamaah? paket,
    DateTime? tanggalKeberangkatan,
    StatusPembayaran? statusPembayaran,
    StatusDokumen? statusDokumen,
  }) {
    return Jamaah(
      id: id ?? this.id,
      namaLengkap: namaLengkap ?? this.namaLengkap,
      nik: nik ?? this.nik,
      noHp: noHp ?? this.noHp,
      noPaspor: noPaspor ?? this.noPaspor,
      alamat: alamat ?? this.alamat,
      paket: paket ?? this.paket,
      tanggalKeberangkatan: tanggalKeberangkatan ?? this.tanggalKeberangkatan,
      statusPembayaran: statusPembayaran ?? this.statusPembayaran,
      statusDokumen: statusDokumen ?? this.statusDokumen,
    );
  }
}
