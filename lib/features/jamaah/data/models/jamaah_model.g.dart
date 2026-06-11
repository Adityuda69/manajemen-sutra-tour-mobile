// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'jamaah_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_JamaahModel _$JamaahModelFromJson(Map<String, dynamic> json) => _JamaahModel(
  id: json['id'] as String,
  namaLengkap: json['namaLengkap'] as String,
  nik: json['nik'] as String,
  noHp: json['noHp'] as String,
  noPaspor: json['noPaspor'] as String,
  alamat: json['alamat'] as String,
  paket: json['paket'] as String,
  tanggalKeberangkatan: json['tanggalKeberangkatan'] as String,
  statusPembayaran: json['statusPembayaran'] as String,
  statusDokumen: json['statusDokumen'] as String,
);

Map<String, dynamic> _$JamaahModelToJson(_JamaahModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'namaLengkap': instance.namaLengkap,
      'nik': instance.nik,
      'noHp': instance.noHp,
      'noPaspor': instance.noPaspor,
      'alamat': instance.alamat,
      'paket': instance.paket,
      'tanggalKeberangkatan': instance.tanggalKeberangkatan,
      'statusPembayaran': instance.statusPembayaran,
      'statusDokumen': instance.statusDokumen,
    };
