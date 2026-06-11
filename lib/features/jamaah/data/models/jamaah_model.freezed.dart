// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'jamaah_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$JamaahModel {

 String get id; String get namaLengkap; String get nik; String get noHp; String get noPaspor; String get alamat; String get paket; String get tanggalKeberangkatan; String get statusPembayaran; String get statusDokumen;
/// Create a copy of JamaahModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JamaahModelCopyWith<JamaahModel> get copyWith => _$JamaahModelCopyWithImpl<JamaahModel>(this as JamaahModel, _$identity);

  /// Serializes this JamaahModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JamaahModel&&(identical(other.id, id) || other.id == id)&&(identical(other.namaLengkap, namaLengkap) || other.namaLengkap == namaLengkap)&&(identical(other.nik, nik) || other.nik == nik)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.noPaspor, noPaspor) || other.noPaspor == noPaspor)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.paket, paket) || other.paket == paket)&&(identical(other.tanggalKeberangkatan, tanggalKeberangkatan) || other.tanggalKeberangkatan == tanggalKeberangkatan)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.statusDokumen, statusDokumen) || other.statusDokumen == statusDokumen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,namaLengkap,nik,noHp,noPaspor,alamat,paket,tanggalKeberangkatan,statusPembayaran,statusDokumen);

@override
String toString() {
  return 'JamaahModel(id: $id, namaLengkap: $namaLengkap, nik: $nik, noHp: $noHp, noPaspor: $noPaspor, alamat: $alamat, paket: $paket, tanggalKeberangkatan: $tanggalKeberangkatan, statusPembayaran: $statusPembayaran, statusDokumen: $statusDokumen)';
}


}

/// @nodoc
abstract mixin class $JamaahModelCopyWith<$Res>  {
  factory $JamaahModelCopyWith(JamaahModel value, $Res Function(JamaahModel) _then) = _$JamaahModelCopyWithImpl;
@useResult
$Res call({
 String id, String namaLengkap, String nik, String noHp, String noPaspor, String alamat, String paket, String tanggalKeberangkatan, String statusPembayaran, String statusDokumen
});




}
/// @nodoc
class _$JamaahModelCopyWithImpl<$Res>
    implements $JamaahModelCopyWith<$Res> {
  _$JamaahModelCopyWithImpl(this._self, this._then);

  final JamaahModel _self;
  final $Res Function(JamaahModel) _then;

/// Create a copy of JamaahModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? namaLengkap = null,Object? nik = null,Object? noHp = null,Object? noPaspor = null,Object? alamat = null,Object? paket = null,Object? tanggalKeberangkatan = null,Object? statusPembayaran = null,Object? statusDokumen = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,namaLengkap: null == namaLengkap ? _self.namaLengkap : namaLengkap // ignore: cast_nullable_to_non_nullable
as String,nik: null == nik ? _self.nik : nik // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,noPaspor: null == noPaspor ? _self.noPaspor : noPaspor // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,paket: null == paket ? _self.paket : paket // ignore: cast_nullable_to_non_nullable
as String,tanggalKeberangkatan: null == tanggalKeberangkatan ? _self.tanggalKeberangkatan : tanggalKeberangkatan // ignore: cast_nullable_to_non_nullable
as String,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,statusDokumen: null == statusDokumen ? _self.statusDokumen : statusDokumen // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [JamaahModel].
extension JamaahModelPatterns on JamaahModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JamaahModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JamaahModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JamaahModel value)  $default,){
final _that = this;
switch (_that) {
case _JamaahModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JamaahModel value)?  $default,){
final _that = this;
switch (_that) {
case _JamaahModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String namaLengkap,  String nik,  String noHp,  String noPaspor,  String alamat,  String paket,  String tanggalKeberangkatan,  String statusPembayaran,  String statusDokumen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JamaahModel() when $default != null:
return $default(_that.id,_that.namaLengkap,_that.nik,_that.noHp,_that.noPaspor,_that.alamat,_that.paket,_that.tanggalKeberangkatan,_that.statusPembayaran,_that.statusDokumen);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String namaLengkap,  String nik,  String noHp,  String noPaspor,  String alamat,  String paket,  String tanggalKeberangkatan,  String statusPembayaran,  String statusDokumen)  $default,) {final _that = this;
switch (_that) {
case _JamaahModel():
return $default(_that.id,_that.namaLengkap,_that.nik,_that.noHp,_that.noPaspor,_that.alamat,_that.paket,_that.tanggalKeberangkatan,_that.statusPembayaran,_that.statusDokumen);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String namaLengkap,  String nik,  String noHp,  String noPaspor,  String alamat,  String paket,  String tanggalKeberangkatan,  String statusPembayaran,  String statusDokumen)?  $default,) {final _that = this;
switch (_that) {
case _JamaahModel() when $default != null:
return $default(_that.id,_that.namaLengkap,_that.nik,_that.noHp,_that.noPaspor,_that.alamat,_that.paket,_that.tanggalKeberangkatan,_that.statusPembayaran,_that.statusDokumen);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _JamaahModel implements JamaahModel {
  const _JamaahModel({required this.id, required this.namaLengkap, required this.nik, required this.noHp, required this.noPaspor, required this.alamat, required this.paket, required this.tanggalKeberangkatan, required this.statusPembayaran, required this.statusDokumen});
  factory _JamaahModel.fromJson(Map<String, dynamic> json) => _$JamaahModelFromJson(json);

@override final  String id;
@override final  String namaLengkap;
@override final  String nik;
@override final  String noHp;
@override final  String noPaspor;
@override final  String alamat;
@override final  String paket;
@override final  String tanggalKeberangkatan;
@override final  String statusPembayaran;
@override final  String statusDokumen;

/// Create a copy of JamaahModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JamaahModelCopyWith<_JamaahModel> get copyWith => __$JamaahModelCopyWithImpl<_JamaahModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$JamaahModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _JamaahModel&&(identical(other.id, id) || other.id == id)&&(identical(other.namaLengkap, namaLengkap) || other.namaLengkap == namaLengkap)&&(identical(other.nik, nik) || other.nik == nik)&&(identical(other.noHp, noHp) || other.noHp == noHp)&&(identical(other.noPaspor, noPaspor) || other.noPaspor == noPaspor)&&(identical(other.alamat, alamat) || other.alamat == alamat)&&(identical(other.paket, paket) || other.paket == paket)&&(identical(other.tanggalKeberangkatan, tanggalKeberangkatan) || other.tanggalKeberangkatan == tanggalKeberangkatan)&&(identical(other.statusPembayaran, statusPembayaran) || other.statusPembayaran == statusPembayaran)&&(identical(other.statusDokumen, statusDokumen) || other.statusDokumen == statusDokumen));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,namaLengkap,nik,noHp,noPaspor,alamat,paket,tanggalKeberangkatan,statusPembayaran,statusDokumen);

@override
String toString() {
  return 'JamaahModel(id: $id, namaLengkap: $namaLengkap, nik: $nik, noHp: $noHp, noPaspor: $noPaspor, alamat: $alamat, paket: $paket, tanggalKeberangkatan: $tanggalKeberangkatan, statusPembayaran: $statusPembayaran, statusDokumen: $statusDokumen)';
}


}

/// @nodoc
abstract mixin class _$JamaahModelCopyWith<$Res> implements $JamaahModelCopyWith<$Res> {
  factory _$JamaahModelCopyWith(_JamaahModel value, $Res Function(_JamaahModel) _then) = __$JamaahModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String namaLengkap, String nik, String noHp, String noPaspor, String alamat, String paket, String tanggalKeberangkatan, String statusPembayaran, String statusDokumen
});




}
/// @nodoc
class __$JamaahModelCopyWithImpl<$Res>
    implements _$JamaahModelCopyWith<$Res> {
  __$JamaahModelCopyWithImpl(this._self, this._then);

  final _JamaahModel _self;
  final $Res Function(_JamaahModel) _then;

/// Create a copy of JamaahModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? namaLengkap = null,Object? nik = null,Object? noHp = null,Object? noPaspor = null,Object? alamat = null,Object? paket = null,Object? tanggalKeberangkatan = null,Object? statusPembayaran = null,Object? statusDokumen = null,}) {
  return _then(_JamaahModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,namaLengkap: null == namaLengkap ? _self.namaLengkap : namaLengkap // ignore: cast_nullable_to_non_nullable
as String,nik: null == nik ? _self.nik : nik // ignore: cast_nullable_to_non_nullable
as String,noHp: null == noHp ? _self.noHp : noHp // ignore: cast_nullable_to_non_nullable
as String,noPaspor: null == noPaspor ? _self.noPaspor : noPaspor // ignore: cast_nullable_to_non_nullable
as String,alamat: null == alamat ? _self.alamat : alamat // ignore: cast_nullable_to_non_nullable
as String,paket: null == paket ? _self.paket : paket // ignore: cast_nullable_to_non_nullable
as String,tanggalKeberangkatan: null == tanggalKeberangkatan ? _self.tanggalKeberangkatan : tanggalKeberangkatan // ignore: cast_nullable_to_non_nullable
as String,statusPembayaran: null == statusPembayaran ? _self.statusPembayaran : statusPembayaran // ignore: cast_nullable_to_non_nullable
as String,statusDokumen: null == statusDokumen ? _self.statusDokumen : statusDokumen // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
