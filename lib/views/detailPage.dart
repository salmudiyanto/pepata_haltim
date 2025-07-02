import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:file_saver/file_saver.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/models/detailModel.dart';
import 'package:pepata_haltim/models/restoranModel.dart';
import 'package:pepata_haltim/widgets/appTextField.dart';
import 'package:pepata_haltim/widgets/detailData.dart';
import 'package:pepata_haltim/widgets/input.dart';
import 'package:pepata_haltim/widgets/inputDate.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:http_parser/http_parser.dart';

class DetailPage extends StatefulWidget {
  final String idPengajuan;

  const DetailPage({super.key, required this.idPengajuan});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _statusBerkas = TextEditingController();
  final TextEditingController _namaFile = TextEditingController();
  final TextEditingController _keteranganVerifikasi = TextEditingController();
  final TextEditingController _tglSP2DController = TextEditingController();
  final TextEditingController _namaSubUnitController = TextEditingController();
  final TextEditingController _noPengantarController = TextEditingController();
  final TextEditingController _tglPengantarController = TextEditingController();
  final TextEditingController _noSP2DController = TextEditingController();
  final TextEditingController _jumlahSP2DController = TextEditingController();
  final TextEditingController _jenisController = TextEditingController();
  final TextEditingController _keteranganController = TextEditingController();
  final TextEditingController _restoController = TextEditingController();
  final TextEditingController _rincianBelanjaController =
      TextEditingController();
  final TextEditingController _persenController = TextEditingController();
  final TextEditingController _totalRincianBelanjaController =
      TextEditingController();

  late String _namaDinas = '';
  late String _tokenDinas = '';
  late String _statsBerkasView = '0';
  late String fileUrl = '';
  late String fileUrlSSPD = '';
  late String fileName = ''; // Nama file
  late String fileNameSSPD = ''; // Nama file
  bool bukaEdit = true;
  Future _dataDetail() async {
    final prefs = await SharedPreferences.getInstance();

    _namaDinas = prefs.getString('name')!;
    _tokenDinas = prefs.getString('token')!;
    _namaSubUnitController.text = _namaDinas;

    var url = "${AppConstants.alamatURL}pepata-pendataan-detail";
    var body = {'token': _tokenDinas, 'id_pengajuan': widget.idPengajuan};
    // var body = jsonEncode({});
    http.Response hasil = await http.post(
      Uri.parse(url),
      body: body,
    );
    print(hasil.body);
    if (hasil.statusCode == 200) {
      // final data = jsonDecode(hasil.body);
      setState(() {
        fileName = "SPTPD_${widget.idPengajuan}";
        fileNameSSPD = "SSPD_${widget.idPengajuan}";
        fileUrl = "${AppConstants.dokumenLink}${widget.idPengajuan}.pdf";
        fileUrlSSPD =
            "${AppConstants.dokumenLinkSSPD}${widget.idPengajuan}.pdf";
        final dataFrom = getDetailFromJson(hasil.body);
        _noPengantarController.text = dataFrom.data.noPengantar;
        _namaFile.text = dataFrom.data.dokumenPendukung;
        _tglPengantarController.text = dataFrom.data.tglPengantar;
        _noSP2DController.text = dataFrom.data.noSp2D;
        _tglSP2DController.text = dataFrom.data.tglSp2D;
        _jumlahSP2DController.text = dataFrom.data.jumlahSp2D;
        _restoController.text = dataFrom.data.namaResto;
        _jenisController.text = "Pajak Restoran";
        _rincianBelanjaController.text = dataFrom.data.rincianBelanja;
        _totalRincianBelanjaController.text = dataFrom.data.totalRincian;
        _keteranganController.text = dataFrom.data.keterangan;
        _keteranganVerifikasi.text = dataFrom.data.detailVerifikasi;
        _statsBerkasView = dataFrom.data.status;
        _kodeUsahaController.text = dataFrom.data.kodeUsaha;
        switch (dataFrom.data.status) {
          case '00':
            _statusBerkas.text = "Upload Dokumen Pendukung";
            bukaEdit = false;
            break;
          case '01':
            _statusBerkas.text = "Menunggu Perbaikan";
            bukaEdit = false;
            break;
          case '0':
            _statusBerkas.text = "Menunggu Verifikasi Akuntansi";
            break;
          case '1':
            _statusBerkas.text = "Menunggu Verifikasi Penetapan";
            break;
          case '2':
            _statusBerkas.text = "Menunggu Pembayaran";
            break;
          case '3':
            _statusBerkas.text = "Verifikasi Pembayaran";
            break;
          case '4':
            _statusBerkas.text = "Berkas Selesai";
            break;
          case '5':
            _statusBerkas.text = "Upload Ulang Bukti";
            break;
          case '-':
            _statusBerkas.text = "Berkas di Tolak";
            bukaEdit = false;

            break;
          default:
            _statusBerkas.text = "Kesalahan Berkas";
            break;
        }
        // _statusBerkas.text = dataFrom.data.status == '0' ? "Menunggu Verifikasi" : dataFrom.data.status == '1' ? "Menunggu Validasi" : ;
      });
    } else {
      MotionToast.warning(
              title: const Text("Info"),
              description: Text("Gagal Memuat Konten"))
          .show(context);
    }
  }

  Future<void> saveFile(Uint8List fileBytes, String fileName) async {
    try {
      final result = await FileSaver.instance.saveAs(
          name: fileName, bytes: fileBytes, ext: 'pdf', mimeType: MimeType.pdf);

      if (result != null) {
        print('File saved at: $result');
      } else {
        print('User cancelled the save dialog');
      }
    } catch (e) {
      print('Error saving file: $e');
    }
  }

  Future<void> downloadFile(BuildContext context) async {
    try {
      final dio = Dio();
      final response = await dio.get(
        fileUrl,
        options: Options(
          responseType:
              ResponseType.bytes, // Mendownload file dalam bentuk byte
        ),
      );

      if (response.statusCode == 200) {
        // Simpan file ke perangkat
        await saveFile(response.data, fileName);
      } else {
        print('Failed to download file');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  Future<void> downloadFile2(BuildContext context) async {
    try {
      final dio = Dio();
      final response = await dio.get(
        fileUrlSSPD,
        options: Options(
          responseType:
              ResponseType.bytes, // Mendownload file dalam bentuk byte
        ),
      );

      if (response.statusCode == 200) {
        // Simpan file ke perangkat
        await saveFile(response.data, fileNameSSPD);
      } else {
        print('Failed to download file');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  File? _image;
  bool _adaFile = false;
  File? _pdfFile;
  bool _adaFilePdf = false;

  // Fungsi untuk memilih file dari galeri atau kamera
  Future<void> _pickImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? pickedFile =
        await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
        _adaFile = true;
      });
    }
  }

  Future<void> _uploadFile() async {
    if (_image == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pilih file terlebih dahulu')),
      );
      return;
    }

    try {
      // Membuat request multipart untuk mengunggah file
      // String url =
      // "${AppConstants.alamatURL}pepata-login";
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(
            '${AppConstants.alamatURL}pepata-pendataan-bukti'), // Ganti dengan URL server Laravel Anda
      );

      request.fields.addAll({
        'token': _tokenDinas, // Ganti dengan token yang sesuai
        'id_pengajuan':
            widget.idPengajuan, // Ganti dengan kode berkas yang sesuai
      });

      // Menambahkan file ke request
      var file = await http.MultipartFile.fromPath(
        'file', // Nama field yang digunakan di form HTML Laravel
        _image!.path,
        contentType: MediaType(
            'image', 'jpeg'), // Ganti sesuai dengan jenis file yang diunggah
      );
      request.files.add(file);

      // Kirim request ke server
      var response = await request.send();

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('File berhasil diunggah')),
        );
        Navigator.pop(context);
      } else {
        print(response.statusCode);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal mengunggah file')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan saat mengunggah')),
      );
    }
  }

  Future<void> _pickPDF() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        _pdfFile = File(result.files.single.path!);
        _adaFile = true;
      });
    }
  }

  Future<void> _pickPendukung() async {
    // final ImagePicker picker = ImagePicker();
    // final XFile? pickedFile =
    //     await picker.pickImage(source: ImageSource.gallery);
    // if (pickedFile != null) {
    //   setState(() {
    //     _image = File(pickedFile.path);
    //     _adaFile = true;
    //   });
    // }

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        _pdfFile = File(result.files.single.path!);
        _adaFilePdf = true;
      });
    }
  }

  Future<void> _uploadFilePendukung() async {
    if (_pdfFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Pilih file terlebih dahulu')),
      );
      return;
    }

    try {
      // Membuat request multipart untuk mengunggah file
      // String url =
      // "${AppConstants.alamatURL}pepata-login";
      var request = http.MultipartRequest(
        'POST',
        Uri.parse(
            '${AppConstants.alamatURL}pepata-pendataan-pendukung'), // Ganti dengan URL server Laravel Anda
      );

      request.fields.addAll({
        'token': _tokenDinas, // Ganti dengan token yang sesuai
        'id_pengajuan':
            widget.idPengajuan, // Ganti dengan kode berkas yang sesuai
      });

      // Menambahkan file ke request
      var file = await http.MultipartFile.fromPath(
        'file', // Nama field yang digunakan di form HTML Laravel
        _pdfFile!.path,
        contentType: MediaType('application',
            'pdf'), // Ganti sesuai dengan jenis file yang diunggah
      );
      request.files.add(file);

      // Kirim request ke server
      var response = await request.send();

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('File berhasil diunggah')),
        );
        Navigator.pop(context);
      } else {
        print(response.statusCode);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal mengunggah file')),
        );
      }
    } catch (e) {
      print('Error: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Terjadi kesalahan saat mengunggah')),
      );
    }
  }

  bool _loading = false;
  int ubahBulat(String sebelum) {
    int sesudah = 0;
    String bersihkan = sebelum.replaceAll(",", '');
    double koma = double.parse(bersihkan);
    sesudah = koma.toInt();
    return sesudah;
  }

  double ubahPecahan(String sebelum) {
    String bersihkan = sebelum.replaceAll(",", '');
    double koma = double.parse(bersihkan);
    return koma;
  }

  var resetNol = new MoneyMaskedTextController(
      thousandSeparator: ',', decimalSeparator: '.');
  Future _simpanPendataan() async {
    MotionToast.info(
            title: const Text("Info"),
            description: const Text("Mohon Menunggu Sebentar"))
        .show(context);
    setState(() {
      _loading = true;
    });
    String url = "${AppConstants.alamatURL}pepata-pendataan-ubah";
    // resetNol.updateValue(0);
    final response = await http.post(Uri.parse(url), body: {
      'token': _tokenDinas,
      'noPengantar': _noPengantarController.text,
      'tglPengantar': _tglPengantarController.text,
      'noSP2D': _noSP2DController.text,
      'tglSP2D': _tglSP2DController.text,
      'jumlahSP2D': ubahBulat(_jumlahSP2DController.text).toString(),
      'keterangan': _keteranganController.text,
      'rincianBelanja': _rincianBelanjaController.text,
      'totalBelanja': ubahBulat(_totalRincianBelanjaController.text).toString(),
      'resto': _restoController.text,
      'kodeUsaha': _kodeUsahaController.text,
      'idPengajuan': widget.idPengajuan,
    });

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['responseCode'] == 200) {
        MotionToast.success(
                title: const Text("Sukses"),
                description: Text(data['responseDescription']))
            .show(context);
        setState(() {
          _noPengantarController.clear();
          _tglPengantarController.clear();
          _noSP2DController.clear();
          _tglSP2DController.clear();
          _jumlahSP2DController.text = resetNol.text;
          _keteranganController.clear();
          _rincianBelanjaController.clear();
          _totalRincianBelanjaController.text = resetNol.text;
          _restoController.clear();
          _kodeUsahaController.clear();
          _loading = false;
        });
        Navigator.pop(context);
      } else {
        setState(() {
          _loading = false;
        });
        MotionToast.warning(
                title: const Text("Info"),
                description: Text(data['responseDescription']))
            .show(context);
      }
    } else {
      setState(() {
        _loading = false;
        print(response.body);
      });
      MotionToast.warning(
              title: const Text("Info"),
              description:
                  const Text("Terjadi Kesalahan, data tidak tersimpan"))
          .show(context);
    }
  }

  final TextEditingController _cityTextEditingController =
      TextEditingController();
  final TextEditingController _kodeUsahaController = TextEditingController();
  List<SelectedListItem> itemsResto = [];
  List restoranJson = [];
  late String _namaDinasLogin = '';
  late String _alamatDinasLogin = '';
  late String _tokenDinasLogin = '';

  Future _dataLogin() async {
    final prefs = await SharedPreferences.getInstance();
    _namaDinasLogin = prefs.getString('name')!;
    _alamatDinasLogin = prefs.getString('alamat')!;
    _tokenDinasLogin = prefs.getString('token')!;
    _namaSubUnitController.text = _namaDinas;

    var url = "${AppConstants.alamatURL}pepata-list-restoran";
    var body = {'token': _tokenDinasLogin};
    // var body = jsonEncode({});
    http.Response hasil = await http.post(
      Uri.parse(url),
      body: body,
    );
    // print(hasil.statusCode);
    if (hasil.statusCode == 200) {
      // final data = jsonDecode(hasil.body);
      setState(() {
        final dataFrom = getListRestoranFromJson(hasil.body);
        restoranJson = dataFrom.data;
        // print(restoranJson[1]);
        List<dynamic> data = restoranJson;

        // // Map JSON data ke format (IconData, String)
        itemsResto = data.map<SelectedListItem>((item) {
          return SelectedListItem(
              // Konversi string icon ke IconData menggunakan IconData map
              name: item.namaBu,
              value: item.npwpdDaf,
              kodeUsaha: item.kodeUsaha,
              alamatBu: item.alamatBu);
        }).toList();
      });
    } else {
      MotionToast.warning(
              title: const Text("Info"),
              description: Text("Gagal Memuat Konten"))
          .show(context);
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _dataLogin().whenComplete(() {
      print("Oke");
    });
    _dataDetail();
  }

  @override
  Widget build(BuildContext context) {
    const Color muted = Color.fromRGBO(136, 152, 170, 1.0);
    const Color primary = Color.fromRGBO(94, 114, 228, 1.0);
    const Color text = Color.fromRGBO(50, 50, 93, 1.0);
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Transform.rotate(
              angle: 3.14159,
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(AppConstants.paternBg2),
                      fit: BoxFit.cover),
                ),
              ),
            ),
            ListView(
                padding: EdgeInsets.only(top: kToolbarHeight + 16),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 16, left: 24.0, right: 24.0, bottom: 32),
                    child: Card(
                        elevation: 5,
                        clipBehavior: Clip.antiAlias,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4.0),
                        ),
                        child: Column(
                          children: [
                            Form(
                              key: _formKey,
                              child: Container(
                                  width:
                                      MediaQuery.of(context).size.width * 0.9,
                                  color: Color.fromRGBO(244, 245, 247, 1),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Center(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.only(top: 24.0),
                                            child: Center(
                                              child: Text(
                                                  "Detail Pengajuan Pendataan",
                                                  style: TextStyle(
                                                      color: text,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontSize: 16)),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsets.only(bottom: 24.0),
                                            child: Center(
                                              child: Text(
                                                  _noPengantarController.text,
                                                  style: TextStyle(
                                                      color: text,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 16)),
                                            ),
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  readOnly: bukaEdit,
                                                  placeholder: "Nama Sub Unit",
                                                  prefixIcon:
                                                      const Icon(Icons.group),
                                                  controller:
                                                      _namaSubUnitController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan Nama Sub Unit '
                                                        : value.length < 4
                                                            ? 'Nama Sub Unit Salah'
                                                            : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  readOnly: bukaEdit,
                                                  placeholder: "No. Pengantar",
                                                  prefixIcon: const Icon(
                                                      Icons.file_present),
                                                  controller:
                                                      _noPengantarController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan No. Pengantar '
                                                        : value.length < 4
                                                            ? 'No. Pengantar Salah'
                                                            : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputTanggal(
                                                  placeholder:
                                                      "Tanggal Pengantar",
                                                  prefixIcon: const Icon(
                                                      Icons.calendar_today),
                                                  controller:
                                                      _tglPengantarController,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder: "No. SP2D",
                                                  readOnly: bukaEdit,
                                                  prefixIcon: const Icon(
                                                      Icons.file_present),
                                                  controller: _noSP2DController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan No. SP2D '
                                                        : value.length < 4
                                                            ? 'No. SP2D Salah'
                                                            : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputTanggal(
                                                  placeholder: "Tanggal SP2D",
                                                  controller:
                                                      _tglSP2DController,
                                                  prefixIcon: const Icon(
                                                      Icons.calendar_today),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder: "Jumlah SP2D",
                                                  keyboardType:
                                                      TextInputType.number,
                                                  readOnly: bukaEdit,
                                                  prefixIcon: const Icon(
                                                      Icons.money_sharp),
                                                  controller:
                                                      _jumlahSP2DController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan Jumlah SP2D '
                                                        : value.length < 4
                                                            ? 'Jumlah SP2D Salah'
                                                            : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder: "Jenis",
                                                  prefixIcon:
                                                      const Icon(Icons.balance),
                                                  readOnly: true,
                                                  controller: _jenisController,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: AppTextField(
                                                  textEditingController:
                                                      _cityTextEditingController,
                                                  textSimpanController:
                                                      _restoController,
                                                  textKodeUsahaController:
                                                      _kodeUsahaController,
                                                  title: _restoController.text,
                                                  hint: _restoController.text,
                                                  isCitySelected: true,
                                                  cities: itemsResto,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder: "Keterangan",
                                                  prefixIcon: const Icon(
                                                      Icons.text_fields),
                                                  readOnly: bukaEdit,
                                                  controller:
                                                      _keteranganController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan Keterangan '
                                                        : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder:
                                                      "Rincian Belanja",
                                                  prefixIcon: const Icon(
                                                      Icons.details_rounded),
                                                  readOnly: bukaEdit,
                                                  controller:
                                                      _rincianBelanjaController,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan Rincian Belanja '
                                                        : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill:
                                                      AppConstants.whiteColor,
                                                  placeholder:
                                                      "Total Rincian Belanja",
                                                  prefixIcon:
                                                      const Icon(Icons.money),
                                                  controller:
                                                      _totalRincianBelanjaController,
                                                  readOnly: bukaEdit,
                                                  onChanged: (value) => _formKey
                                                      .currentState
                                                      ?.validate(),
                                                  validator: (value) {
                                                    return value!.isEmpty
                                                        ? 'Masukkan Total Rincian Belanja '
                                                        : null;
                                                  },
                                                ),
                                              ),
                                            ],
                                          ),
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: InputDetail(
                                                  warnaFill: _statsBerkasView ==
                                                          '00'
                                                      ? AppConstants
                                                          .warningColor
                                                      : _statsBerkasView == '0'
                                                          ? AppConstants
                                                              .warningColor
                                                          : _statsBerkasView ==
                                                                  '1'
                                                              ? AppConstants
                                                                  .infoColor
                                                              : _statsBerkasView ==
                                                                      '2'
                                                                  ? AppConstants
                                                                      .infoColor
                                                                  : _statsBerkasView ==
                                                                          '3'
                                                                      ? AppConstants
                                                                          .infoColor
                                                                      : _statsBerkasView ==
                                                                              '4'
                                                                          ? AppConstants
                                                                              .successColor
                                                                          : AppConstants
                                                                              .errorColor,
                                                  placeholder: "Status Berkas",
                                                  prefixIcon:
                                                      const Icon(Icons.inbox),
                                                  controller: _statusBerkas,
                                                  readOnly: true,
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (_statsBerkasView == "01" ||
                                              _statsBerkasView == "6")
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: InputDetail(
                                                    warnaFill:
                                                        AppConstants.whiteColor,
                                                    placeholder:
                                                        "Keterangan Verifikasi",
                                                    prefixIcon:
                                                        const Icon(Icons.inbox),
                                                    controller:
                                                        _keteranganVerifikasi,
                                                    readOnly: true,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          if (_statsBerkasView == "2" ||
                                              _statsBerkasView == "3" ||
                                              _statsBerkasView == "4" ||
                                              _statsBerkasView == "5")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 16),
                                              child: Center(
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                    foregroundColor: Colors
                                                        .white, // Warna teks
                                                    backgroundColor: AppConstants
                                                        .primaryColor, // Warna latar belakang
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    downloadFile(context);
                                                  },
                                                  child: const Text(
                                                    "Download SPTPD",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (_statsBerkasView == "2" ||
                                              _statsBerkasView == "5")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 16),
                                              child: Center(
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                    foregroundColor: Colors
                                                        .white, // Warna teks
                                                    backgroundColor:
                                                        primary, // Warna latar belakang
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    _adaFile
                                                        ? _uploadFile()
                                                        : _pickImage();
                                                  },
                                                  child: Text(
                                                    _adaFile
                                                        ? "Kirim Bukti"
                                                        : "Upload Bukti",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (_statsBerkasView == "01" ||
                                              _statsBerkasView == "00")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 16),
                                              child: Center(
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                    foregroundColor: Colors
                                                        .white, // Warna teks
                                                    backgroundColor:
                                                        primary, // Warna latar belakang
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    _simpanPendataan();
                                                    // _adaFile
                                                    //     ? _uploadFile()
                                                    //     : _pickImage();
                                                  },
                                                  child: Text(
                                                    _statsBerkasView == "01"
                                                        ? "Simpan Perbaikan"
                                                        : "Simpan",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (_statsBerkasView == "4")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 16),
                                              child: Center(
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                    foregroundColor: Colors
                                                        .white, // Warna teks
                                                    backgroundColor: AppConstants
                                                        .primaryColor, // Warna latar belakang
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    downloadFile2(context);
                                                  },
                                                  child: const Text(
                                                    "Download SSPD",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          if (_statsBerkasView != "00")
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: InputDetail(
                                                    warnaFill:
                                                        AppConstants.whiteColor,
                                                    placeholder:
                                                        "Dokumen Pendukung",
                                                    prefixIcon: const Icon(Icons
                                                        .document_scanner_outlined),
                                                    controller: _namaFile,
                                                    readOnly: true,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          if (_statsBerkasView == "00" ||
                                              _statsBerkasView == "01")
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 16),
                                              child: Center(
                                                child: TextButton(
                                                  style: TextButton.styleFrom(
                                                    foregroundColor: Colors
                                                        .white, // Warna teks
                                                    backgroundColor:
                                                        primary, // Warna latar belakang
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                      horizontal: 16.0,
                                                      vertical: 12.0,
                                                    ),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              4.0),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    _adaFilePdf
                                                        ? _uploadFilePendukung()
                                                        : _pickPendukung();
                                                  },
                                                  child: Text(
                                                    _adaFilePdf
                                                        ? "Kirim Dokumen"
                                                        : "Upload Dokumen",
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 16.0,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  )),
                            )
                          ],
                        )),
                  ),
                ]),
          ],
        ),
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: Text(
            'Kembali',
            style: GoogleFonts.poppins(fontSize: 20),
          ),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              // Aksi untuk tombol kembali
              Navigator.pop(context);
            },
          ),
          backgroundColor: AppConstants.secondColor,
          elevation: 0,
        ),
      ),
    );
  }
}
