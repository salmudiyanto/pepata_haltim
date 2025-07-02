// To parse this JSON data, do
//
//     final getListRestoran = getListRestoranFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

GetListRestoran getListRestoranFromJson(String str) =>
    GetListRestoran.fromJson(json.decode(str));

String getListRestoranToJson(GetListRestoran data) =>
    json.encode(data.toJson());

class GetListRestoran {
  int responseCode;
  String responseDescription;
  List<Datum> data;

  GetListRestoran({
    required this.responseCode,
    required this.responseDescription,
    required this.data,
  });

  factory GetListRestoran.fromJson(Map<String, dynamic> json) =>
      GetListRestoran(
        responseCode: json["responseCode"],
        responseDescription: json["responseDescription"],
        data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "responseDescription": responseDescription,
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Datum {
  String npwpdDaf;
  String namaBu;
  String namaWpDaf;
  String jenisUsaha;
  String kodeUsaha;
  String kdUsaha;
  String alamatBu;

  Datum({
    required this.npwpdDaf,
    required this.namaBu,
    required this.namaWpDaf,
    required this.jenisUsaha,
    required this.kodeUsaha,
    required this.kdUsaha,
    required this.alamatBu,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        npwpdDaf: json["npwpd_daf"],
        namaBu: json["nama_bu"],
        namaWpDaf: json["nama_wp_daf"],
        jenisUsaha: json["jenis_usaha"],
        kodeUsaha: json["kode_usaha"],
        kdUsaha: json["kd_usaha"],
        alamatBu: json["alamat_bu"],
      );

  Map<String, dynamic> toJson() => {
        "npwpd_daf": npwpdDaf,
        "nama_bu": namaBu,
        "nama_wp_daf": namaWpDaf,
        "jenis_usaha": jenisUsahaValues.reverse[jenisUsaha],
        "kode_usaha": kodeUsaha,
        "kd_usaha": kdUsaha,
        "alamat_bu": alamatBu,
      };
}

enum JenisUsaha { PBJT_RESTO_KATERING, PBJT_RESTO_RUMAH_MAKAN }

final jenisUsahaValues = EnumValues({
  "PBJT_RESTO (KATERING)": JenisUsaha.PBJT_RESTO_KATERING,
  "PBJT_RESTO (RUMAH MAKAN)": JenisUsaha.PBJT_RESTO_RUMAH_MAKAN
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
