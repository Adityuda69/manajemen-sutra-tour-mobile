import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/jamaah.dart';

part 'jamaah_model.freezed.dart';
part 'jamaah_model.g.dart';

@freezed
abstract class JamaahModel with _$JamaahModel {
  const factory JamaahModel({
    required String id,
    required String namaLengkap,
    required String nik,
    required String noHp,
    required String noPaspor,
    required String alamat,
    required String paket,
    required String tanggalKeberangkatan,
    required String statusPembayaran,
    required String statusDokumen,
  }) = _JamaahModel;

  factory JamaahModel.fromJson(Map<String, dynamic> json) =>
      _$JamaahModelFromJson(json);
}

extension JamaahModelMapper on JamaahModel {
  Jamaah toEntity() => Jamaah(
    id: id,
    namaLengkap: namaLengkap,
    nik: nik,
    noHp: noHp,
    noPaspor: noPaspor,
    alamat: alamat,
    paket: PaketJamaahExt.fromString(paket),
    tanggalKeberangkatan: DateTime.parse(tanggalKeberangkatan),
    statusPembayaran: StatusPembayaranExt.fromString(statusPembayaran),
    statusDokumen: StatusDokumenExt.fromString(statusDokumen),
  );
}

extension JamaahMapper on Jamaah {
  JamaahModel toModel() => JamaahModel(
    id: id,
    namaLengkap: namaLengkap,
    nik: nik,
    noHp: noHp,
    noPaspor: noPaspor,
    alamat: alamat,
    paket: paket.label,
    tanggalKeberangkatan: tanggalKeberangkatan.toIso8601String().substring(
      0,
      10,
    ),
    statusPembayaran: statusPembayaran.label,
    statusDokumen: statusDokumen.label,
  );
}
