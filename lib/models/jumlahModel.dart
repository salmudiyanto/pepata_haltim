// To parse this JSON data, do
//
//     final getListJumlah = getListJumlahFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

GetListJumlah getListJumlahFromJson(String str) =>
    GetListJumlah.fromJson(json.decode(str));

String getListJumlahToJson(GetListJumlah data) => json.encode(data.toJson());

class GetListJumlah {
  int responseCode;
  String responseDescription;
  Data data;

  GetListJumlah({
    required this.responseCode,
    required this.responseDescription,
    required this.data,
  });

  factory GetListJumlah.fromJson(Map<String, dynamic> json) => GetListJumlah(
        responseCode: json["responseCode"],
        responseDescription: json["responseDescription"],
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "responseCode": responseCode,
        "responseDescription": responseDescription,
        "data": data.toJson(),
      };
}

class Data {
  String daftar;
  String verifikasi;
  String proses;

  Data({
    required this.daftar,
    required this.verifikasi,
    required this.proses,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        daftar: json["daftar"],
        verifikasi: json["verifikasi"],
        proses: json["proses"],
      );

  Map<String, dynamic> toJson() => {
        "daftar": daftar,
        "verifikasi": verifikasi,
        "proses": proses,
      };
}
