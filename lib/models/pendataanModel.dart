// To parse this JSON data, do
//
//     final getListPendataan = getListPendataanFromJson(jsonString);

import 'package:meta/meta.dart';
import 'dart:convert';

GetListPendataan getListPendataanFromJson(String str) =>
    GetListPendataan.fromJson(json.decode(str));

String getListPendataanToJson(GetListPendataan data) =>
    json.encode(data.toJson());

class GetListPendataan {
  int responseCode;
  String responseDescription;
  List<Datum> data;

  GetListPendataan({
    required this.responseCode,
    required this.responseDescription,
    required this.data,
  });

  factory GetListPendataan.fromJson(Map<String, dynamic> json) =>
      GetListPendataan(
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
  String idPengajuan;
  String idUser;
  String noPengantar;
  String tglPengantar;
  String noSp2D;
  String tglSp2D;
  String jumlahSp2D;
  String jenis;
  String keterangan;
  String tanggalInput;
  String tanggalVerifikasi;
  String tanggalValidasi;
  String tanggalBayar;
  String npwpdRestoran;
  String rincianBelanja;
  String totalRincian;
  String status;
  String buktiBayar;

  Datum({
    required this.idPengajuan,
    required this.idUser,
    required this.noPengantar,
    required this.tglPengantar,
    required this.noSp2D,
    required this.tglSp2D,
    required this.jumlahSp2D,
    required this.jenis,
    required this.keterangan,
    required this.tanggalInput,
    required this.tanggalVerifikasi,
    required this.tanggalValidasi,
    required this.tanggalBayar,
    required this.npwpdRestoran,
    required this.rincianBelanja,
    required this.totalRincian,
    required this.status,
    required this.buktiBayar,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        idPengajuan: json["id_pengajuan"],
        idUser: json["id_user"],
        noPengantar: json["no_pengantar"],
        tglPengantar: json["tgl_pengantar"],
        noSp2D: json["no_sp2d"],
        tglSp2D: json["tgl_sp2d"],
        jumlahSp2D: json["jumlah_sp2d"],
        jenis: json["jenis"],
        keterangan: json["keterangan"],
        tanggalInput: json["tanggal_input"],
        tanggalVerifikasi: json["tanggal_verifikasi"],
        tanggalValidasi: json["tanggal_validasi"],
        tanggalBayar: json["tanggal_bayar"],
        npwpdRestoran: json["npwpd_restoran"],
        rincianBelanja: json["rincian_belanja"],
        totalRincian: json["total_rincian"],
        status: json["status"],
        buktiBayar: json["bukti_bayar"],
      );

  Map<String, dynamic> toJson() => {
        "id_pengajuan": idPengajuan,
        "id_user": idUser,
        "no_pengantar": noPengantar,
        "tgl_pengantar": tglPengantar,
        "no_sp2d": noSp2D,
        "tgl_sp2d": tglSp2D,
        "jumlah_sp2d": jumlahSp2D,
        "jenis": jenis,
        "keterangan": keterangan,
        "tanggal_input": tanggalInput,
        "tanggal_verifikasi": tanggalVerifikasi,
        "tanggal_validasi": tanggalValidasi,
        "tanggal_bayar": tanggalBayar,
        "npwpd_restoran": npwpdRestoran,
        "rincian_belanja": rincianBelanja,
        "total_rincian": totalRincian,
        "status": status,
        "bukti_bayar": buktiBayar,
      };
}
