import 'dart:convert';

import 'package:drop_down_list/model/selected_list_item.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_sliding_box/flutter_sliding_box.dart';
import 'package:flutter_snake_navigationbar/flutter_snake_navigationbar.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/models/jumlahModel.dart';
import 'package:pepata_haltim/models/pendataanModel.dart';
import 'package:pepata_haltim/models/restoranModel.dart';
import 'package:pepata_haltim/routes.dart';
import 'package:pepata_haltim/views/detailPage.dart';
import 'package:pepata_haltim/widgets/appTextField.dart';
import 'package:pepata_haltim/widgets/input.dart';
import 'package:pepata_haltim/widgets/inputDate.dart';
import 'package:pepata_haltim/widgets/materialList.dart';
import 'package:pepata_haltim/widgets/materialShareIconButton.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_masked_text2/flutter_masked_text2.dart';

class HomePageSceen extends StatefulWidget {
  const HomePageSceen({super.key});

  @override
  State<HomePageSceen> createState() => _HomePageSceenState();
}

class _HomePageSceenState extends State<HomePageSceen> {
  final _formKey = GlobalKey<FormState>();

  int _selectedItemPosition = 1;
  late DateTime now;
  late String formattedDate;

  final TextEditingController _tglSP2DController = TextEditingController();
  final TextEditingController _namaSubUnitController = TextEditingController();
  final TextEditingController _noPengantarController = TextEditingController();
  final TextEditingController _tglPengantarController = TextEditingController();
  final TextEditingController _noSP2DController = TextEditingController();
  final TextEditingController _jumlahSP2DController =
      MoneyMaskedTextController(thousandSeparator: ',', decimalSeparator: '.');
  final TextEditingController _jenisController = TextEditingController();
  final TextEditingController _keteranganController = TextEditingController();
  final TextEditingController _restoController = TextEditingController();
  final TextEditingController _kodeUsahaController = TextEditingController();
  final TextEditingController _persenController =
      MoneyMaskedTextController(thousandSeparator: ',', decimalSeparator: '.');
  final TextEditingController _rincianBelanjaController =
      TextEditingController();
  final TextEditingController _totalRincianBelanjaController =
      MoneyMaskedTextController(thousandSeparator: ',', decimalSeparator: '.');
  var resetNol = new MoneyMaskedTextController(
      thousandSeparator: ',', decimalSeparator: '.');
  bool _cekBox = false;
  bool _loading = true;
  late String _namaDinas = '';
  late String _alamatDinas = '';
  late String _tokenDinas = '';
  late String _jmlDaftar = '0';
  late String _jmlProses = '0';
  late String _jmlVerifikasi = '0';
  List restoranJson = [];
  List pendataanJson = [];
  List<SelectedListItem> itemsResto = [];
  String currentVersion = "8.0.0";
  int compareVersions(String v1, String v2) {
    List<int> v1Parts = v1.split('.').map(int.parse).toList();
    List<int> v2Parts = v2.split('.').map(int.parse).toList();

    for (int i = 0; i < v1Parts.length; i++) {
      if (i >= v2Parts.length) return 1;
      if (v1Parts[i] < v2Parts[i]) return -1;
      if (v1Parts[i] > v2Parts[i]) return 1;
    }

    if (v2Parts.length > v1Parts.length) return -1;

    return 0;
  }

  Future<void> checkForUpdates() async {
    try {
      final response =
          await http.get(Uri.parse("${AppConstants.alamatURL}pepata-version"));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);
        String latestVersion = data['latest_version'];

        if (compareVersions(latestVersion, currentVersion) > 0) {
          String packageName = "com.pepata.amm";
          String url =
              "https://play.google.com/store/apps/details?id=$packageName";
          launch(url);
        } else {}
      } else {
        MotionToast.info(
                title: const Text("Danger"),
                description: const Text("Tidak ada respon dari server..."))
            .show(context);
      }
    } catch (e) {
      MotionToast.info(
              title: const Text("Danger"),
              description: const Text("Periksa jaringan anda..."))
          .show(context);
    }
  }

  final TextEditingController _cityTextEditingController =
      TextEditingController();

  Future _simpanPendataan() async {
    MotionToast.info(
            title: const Text("Info"),
            description: const Text("Mohon Menunggu Sebentar"))
        .show(context);
    setState(() {
      _loading = true;
    });
    String url = "${AppConstants.alamatURL}pepata-pendataan";
    resetNol.updateValue(0); // Replace with your Laravel API endpoint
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

  Future _listPendataan() async {
    String url =
        "${AppConstants.alamatURL}pepata-list-pendataan"; // Replace with your Laravel API endpoint
    final response =
        await http.post(Uri.parse(url), body: {"token": _tokenDinas});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['responseCode'] == 200) {
        setState(() {
          final dataFrom = getListPendataanFromJson(response.body);
          pendataanJson = dataFrom.data;
        });
      } else {
        MotionToast.warning(
                title: const Text("Info"),
                description: Text(data['responseDescription']))
            .show(context);
      }
    } else {
      MotionToast.warning(
              title: const Text("Info"),
              description: const Text("Pendataan tidak di temukan"))
          .show(context);
    }
  }

  Future _listJumlah() async {
    String url =
        "${AppConstants.alamatURL}pepata-list-jumlah"; // Replace with your Laravel API endpoint
    final response =
        await http.post(Uri.parse(url), body: {"token": _tokenDinas});

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['responseCode'] == 200) {
        setState(() {
          final dataFrom = getListJumlahFromJson(response.body);
          _jmlDaftar = dataFrom.data.daftar;
          _jmlVerifikasi = dataFrom.data.verifikasi;
          _jmlProses = dataFrom.data.proses;
        });
      } else {
        MotionToast.warning(
                title: const Text("Info"),
                description: Text(data['responseDescription']))
            .show(context);
      }
    } else {
      MotionToast.warning(
              title: const Text("Info"),
              description: const Text("Pendataan tidak di temukan"))
          .show(context);
    }
  }

  Future _dataLogin() async {
    final prefs = await SharedPreferences.getInstance();
    _namaDinas = prefs.getString('name')!;
    _alamatDinas = prefs.getString('alamat')!;
    _tokenDinas = prefs.getString('token')!;
    _namaSubUnitController.text = _namaDinas;

    var url = "${AppConstants.alamatURL}pepata-list-restoran";
    var body = {'token': _tokenDinas};
    // var body = jsonEncode({});
    http.Response hasil = await http.post(
      Uri.parse(url),
      body: body,
    );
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

  List<Map<String, String>> restorans = [];
  TextEditingController selectedController = TextEditingController();

  // void parseJson() {
  //   final decodedJson = restoranJson;
  //   // final List<dynamic> data = decodedJson['data'];
  //   restorans = data.map((item) {
  //     return {
  //       "npwpd_daf": item['npwpd_daf'].toString(),
  //       "nama_bu": item['nama_bu'].toString(),
  //     };
  //   }).toList();
  // }

  @override
  void initState() {
    // TODO: implement initState
    checkForUpdates();

    super.initState();
    now = DateTime.now();
    _dataLogin().whenComplete(() {
      _listJumlah();
      _listPendataan().whenComplete(() {
        _loading = false;
      });
    });
    formattedDate = DateFormat('EEEE, dd MMMM yyyy', 'id_ID').format(now);
    _jenisController.text = "Pajak Restoran (Katering)";
    // parseJson();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _tglSP2DController.dispose();
    _namaSubUnitController.dispose();
    _noPengantarController.dispose();
    _tglPengantarController.dispose();
    _noSP2DController.dispose();
    _jumlahSP2DController.dispose();
    _jenisController.dispose();
    _keteranganController.dispose();
    _rincianBelanjaController.dispose();
    _totalRincianBelanjaController.dispose();
    _cityTextEditingController.dispose();
    _restoController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double maxHeightBox = MediaQuery.of(context).size.height;
    double minHeightBox = MediaQuery.of(context).size.height * 0.6;
    var screenSize = MediaQuery.of(context).size;
    List _halaman = [
      _pengajuan(maxHeightBox, minHeightBox, screenSize),
      _dashboard(maxHeightBox, minHeightBox, screenSize),
      _profile(maxHeightBox, minHeightBox, screenSize)
    ];
    return Scaffold(
      // backgroundColor: Colors.blueGrey,
      bottomNavigationBar: SnakeNavigationBar.color(
        backgroundColor: AppConstants.grayColor,
        behaviour: SnakeBarBehaviour.floating,
        snakeShape: SnakeShape.circle,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        padding: const EdgeInsets.all(1),
        snakeViewColor: AppConstants.primaryColor,
        selectedItemColor: AppConstants.secondColor,
        unselectedItemColor: AppConstants.whiteColor,
        showUnselectedLabels: true,
        showSelectedLabels: false,
        currentIndex: _selectedItemPosition,
        onTap: (index) => setState(() => _selectedItemPosition = index),
        items: const [
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.pencilSquare), label: 'Pengajuan'),
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.homeUser), label: 'Menu'),
          BottomNavigationBarItem(
              icon: FaIcon(FontAwesomeIcons.circleUser), label: 'Profile'),
        ],
      ),
      body: _loading
          ? Center(
              child: Column(
                children: <Widget>[
                  LoadingAnimationWidget.twistingDots(
                    leftDotColor: AppConstants.primaryColor,
                    rightDotColor: AppConstants.secondColor,
                    size: 100,
                  ),
                  const Text("Mohon Tunggu..."),
                ],
              ),
            )
          : _halaman[_selectedItemPosition],
    );
  }

  SafeArea _dashboard(
      double maxHeightBox, double minHeightBox, Size screenSize) {
    return SafeArea(
      child: Center(
          child: SlidingBox(
        collapsed: true,
        maxHeight: maxHeightBox,
        minHeight: minHeightBox,
        color: Colors.white,
        draggableIconBackColor: Colors.transparent,
        body: _body(),
        backdrop: Backdrop(
          fading: true,
          body: Stack(
            children: <Widget>[
              Transform.rotate(
                angle: 3.14159,
                child: Container(
                  height: screenSize.height,
                  width: screenSize.width,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                    image: AssetImage(AppConstants.paternBg2),
                    fit: BoxFit.cover, // Sesuaikan dengan kebutuhan Anda
                  )),
                ),
              ),
              menuAtas(screenSize),
            ],
          ),
        ),
      )),
    );
  }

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

  SafeArea _pengajuan(
      double maxHeightBox, double minHeightBox, Size screenSize) {
    const Color muted = Color.fromRGBO(136, 152, 170, 1.0);
    const Color primary = Color.fromRGBO(94, 114, 228, 1.0);
    const Color text = Color.fromRGBO(50, 50, 93, 1.0);
    return SafeArea(
      child: Stack(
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
          ListView(children: [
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
                            width: MediaQuery.of(context).size.width * 0.9,
                            color: Color.fromRGBO(244, 245, 247, 1),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Center(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.only(
                                          top: 24.0, bottom: 24.0),
                                      child: Center(
                                        child: Text("Pengajuan Pendataan",
                                            style: TextStyle(
                                                color: text,
                                                fontWeight: FontWeight.w400,
                                                fontSize: 16)),
                                      ),
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            readOnly: true,
                                            placeholder: "Nama Sub Unit",
                                            prefixIcon: const Icon(Icons.group),
                                            controller: _namaSubUnitController,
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            readOnly: false,
                                            placeholder: "No. Pengantar",
                                            prefixIcon:
                                                const Icon(Icons.file_present),
                                            controller: _noPengantarController,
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: InputTanggal(
                                            placeholder: "Tanggal Pengantar",
                                            prefixIcon: const Icon(
                                                Icons.calendar_today),
                                            controller: _tglPengantarController,
                                            onChanged: (value) => _formKey
                                                .currentState
                                                ?.validate(),
                                            validator: (value) {
                                              return value!.isEmpty
                                                  ? 'Masukkan Tgl Pengantar'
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder: "No. SP2D",
                                            readOnly: false,
                                            prefixIcon:
                                                const Icon(Icons.file_present),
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: InputTanggal(
                                            placeholder: "Tanggal SP2D",
                                            controller: _tglSP2DController,
                                            prefixIcon: const Icon(
                                                Icons.calendar_today),
                                            onChanged: (value) => _formKey
                                                .currentState
                                                ?.validate(),
                                            validator: (value) {
                                              return value!.isEmpty
                                                  ? 'Masukkan Tgl SP2D'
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder: "Jumlah SP2D",
                                            readOnly: false,
                                            keyboardType: TextInputType.number,
                                            prefixIcon:
                                                const Icon(Icons.money_sharp),
                                            controller: _jumlahSP2DController,
                                            onChanged: (value) => _formKey
                                                .currentState
                                                ?.validate(),
                                            validator: (value) {
                                              String ubahCek =
                                                  value.toString()!;
                                              String newCek =
                                                  ubahCek.replaceAll(',', '');
                                              return value!.isEmpty
                                                  ? 'Masukkan Jumlah SP2D '
                                                  : double.parse(newCek) < 1
                                                      ? 'Jumlah SP2D tidak boleh 0'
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: AppTextField(
                                            textEditingController:
                                                _cityTextEditingController,
                                            textSimpanController:
                                                _restoController,
                                            textKodeUsahaController:
                                                _kodeUsahaController,
                                            title: "Nama Usaha",
                                            hint: "Nama Usaha",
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder: "Keterangan",
                                            prefixIcon:
                                                const Icon(Icons.text_fields),
                                            readOnly: false,
                                            controller: _keteranganController,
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder: "Rincian Belanja",
                                            prefixIcon: const Icon(
                                                Icons.details_rounded),
                                            readOnly: false,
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder:
                                                "Total Rincian Belanja",
                                            prefixIcon: const Icon(Icons.money),
                                            keyboardType: TextInputType.number,
                                            controller:
                                                _totalRincianBelanjaController,
                                            readOnly: false,
                                            onChanged: (value) {
                                              _formKey.currentState?.validate();
                                              setState(() {
                                                double pokok = ubahPecahan(
                                                    _totalRincianBelanjaController
                                                        .text);
                                                if (pokok > 0) {
                                                  double hitung = pokok * 0.1;
                                                  var formatNilai =
                                                      new MoneyMaskedTextController(
                                                          thousandSeparator:
                                                              ',',
                                                          decimalSeparator:
                                                              '.');
                                                  formatNilai
                                                      .updateValue(hitung);
                                                  _persenController.text =
                                                      formatNilai.text;
                                                } else {
                                                  var formatNilai =
                                                      new MoneyMaskedTextController(
                                                          thousandSeparator:
                                                              ',',
                                                          decimalSeparator:
                                                              '.');
                                                  formatNilai.updateValue(0);
                                                  _persenController.text =
                                                      formatNilai.text;
                                                }
                                              });
                                            },
                                            validator: (value) {
                                              String ubahCek =
                                                  value.toString()!;
                                              String newCek =
                                                  ubahCek.replaceAll(',', '');
                                              return value!.isEmpty
                                                  ? 'Masukkan Total Rincian Belanja '
                                                  : double.parse(newCek) < 1
                                                      ? 'Jumlah SP2D tidak boleh 0'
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
                                          padding: const EdgeInsets.all(8.0),
                                          child: Input(
                                            placeholder: "Pengenaan 10%",
                                            prefixIcon: const Icon(Icons.money),
                                            controller: _persenController,
                                            readOnly: true,
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Padding(
                                    //   padding: const EdgeInsets.only(
                                    //       left: 8.0, top: 0, bottom: 16),
                                    //   child: Row(
                                    //     mainAxisAlignment:
                                    //         MainAxisAlignment.start,
                                    //     children: [
                                    //       Checkbox(
                                    //           activeColor: primary,
                                    //           onChanged: (value) {
                                    //             setState(() {
                                    //               _cekBox = value!;
                                    //             });
                                    //           },
                                    //           value: _cekBox),
                                    //       const Text(
                                    //           "Saya menjamin keaslian \ndata saya",
                                    //           style: TextStyle(
                                    //               color: muted,
                                    //               fontWeight: FontWeight.w200)),
                                    //     ],
                                    //   ),
                                    // ),
                                    Padding(
                                      padding: const EdgeInsets.only(top: 16),
                                      child: Center(
                                        child: TextButton(
                                          style: TextButton.styleFrom(
                                            foregroundColor:
                                                Colors.white, // Warna teks
                                            backgroundColor:
                                                primary, // Warna latar belakang
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16.0,
                                              vertical: 12.0,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(4.0),
                                            ),
                                          ),
                                          onPressed: _formKey.currentState
                                                      ?.validate() ??
                                                  false
                                              ? () {
                                                  _simpanPendataan()
                                                      .whenComplete(() {
                                                    _listPendataan();
                                                    _listJumlah();
                                                  });
                                                }
                                              : null,
                                          child: const Text(
                                            "SIMPAN",
                                            style: TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    )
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
    );
  }

  SafeArea _profile(double maxHeightBox, double minHeightBox, Size screenSize) {
    const Color white = Color(0xFFFFFFFF);
    const Color initial = Color.fromRGBO(23, 43, 77, 1.0);
    const Color info = Color.fromRGBO(17, 205, 239, 1.0);

    return SafeArea(
      child: Stack(
        children: <Widget>[
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                  alignment: Alignment.topCenter,
                  image: AssetImage(AppConstants.paternBg2),
                  fit: BoxFit.fitWidth),
            ),
          ),
          ListView(children: [
            Padding(
              padding:
                  const EdgeInsets.only(left: 16.0, right: 16.0, top: 150.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(children: <Widget>[
                    Container(
                      decoration: BoxDecoration(
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 7,
                            offset: Offset(0, 3), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Card(
                          semanticContainer: true,
                          clipBehavior: Clip.antiAliasWithSaveLayer,
                          elevation: .0,
                          shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0))),
                          child: Padding(
                            padding:
                                const EdgeInsets.only(top: 85.0, bottom: 20.0),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          // Container(
                                          //   decoration: BoxDecoration(
                                          //     color: info,
                                          //     borderRadius:
                                          //         BorderRadius.circular(3.0),
                                          //     boxShadow: [
                                          //       BoxShadow(
                                          //         color: Colors.grey
                                          //             .withOpacity(0.3),
                                          //         spreadRadius: 1,
                                          //         blurRadius: 7,
                                          //         offset: Offset(0,
                                          //             3), // changes position of shadow
                                          //       ),
                                          //     ],
                                          //   ),
                                          //   child: Text(
                                          //     "GANTI PASSWORD",
                                          //     style: TextStyle(
                                          //         color: white,
                                          //         fontSize: 12.0,
                                          //         fontWeight: FontWeight.bold),
                                          //   ),
                                          //   padding: EdgeInsets.symmetric(
                                          //       horizontal: 8.0, vertical: 8.0),
                                          // ),
                                          // SizedBox(
                                          //   width: 30.0,
                                          // ),
                                          GestureDetector(
                                            onTap: () async {
                                              final prefs =
                                                  await SharedPreferences
                                                      .getInstance();
                                              await prefs.clear();
                                              SystemNavigator.pop();
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: initial,
                                                borderRadius:
                                                    BorderRadius.circular(3.0),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.grey
                                                        .withOpacity(0.3),
                                                    spreadRadius: 1,
                                                    blurRadius: 7,
                                                    offset: Offset(0,
                                                        3), // changes position of shadow
                                                  ),
                                                ],
                                              ),
                                              child: Text(
                                                "LOGOUT",
                                                style: TextStyle(
                                                    color: white,
                                                    fontSize: 12.0,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 8.0,
                                                  vertical: 8.0),
                                            ),
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 40.0),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Column(
                                            children: [
                                              Text(_jmlDaftar,
                                                  style: const TextStyle(
                                                      color: Color.fromRGBO(
                                                          82, 95, 127, 1),
                                                      fontSize: 20.0,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              const Text("Pengajuan",
                                                  style: TextStyle(
                                                      color: Color.fromRGBO(
                                                          50, 50, 93, 1),
                                                      fontSize: 12.0))
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text(_jmlProses,
                                                  style: const TextStyle(
                                                      color: Color.fromRGBO(
                                                          82, 95, 127, 1),
                                                      fontSize: 20.0,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              const Text("Di Proses",
                                                  style: TextStyle(
                                                      color: Color.fromRGBO(
                                                          50, 50, 93, 1),
                                                      fontSize: 12.0))
                                            ],
                                          ),
                                          Column(
                                            children: [
                                              Text(_jmlVerifikasi,
                                                  style: const TextStyle(
                                                      color: Color.fromRGBO(
                                                          82, 95, 127, 1),
                                                      fontSize: 20.0,
                                                      fontWeight:
                                                          FontWeight.bold)),
                                              const Text("Terverifikasi",
                                                  style: TextStyle(
                                                      color: Color.fromRGBO(
                                                          50, 50, 93, 1),
                                                      fontSize: 12.0))
                                            ],
                                          )
                                        ],
                                      ),
                                      SizedBox(height: 40.0),
                                      Align(
                                        child: Text(_namaDinas,
                                            style: const TextStyle(
                                                color: Color.fromRGBO(
                                                    50, 50, 93, 1),
                                                fontSize: 28.0)),
                                      ),
                                      const SizedBox(height: 10.0),
                                      const Divider(
                                        height: 40.0,
                                        thickness: 1.5,
                                        indent: 32.0,
                                        endIndent: 32.0,
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 32.0, right: 32.0),
                                        child: Align(
                                          child: Text(_alamatDinas,
                                              textAlign: TextAlign.center,
                                              style: const TextStyle(
                                                  color: Color.fromRGBO(
                                                      82, 95, 127, 1),
                                                  fontSize: 17.0,
                                                  fontWeight: FontWeight.w200)),
                                        ),
                                      ),
                                      SizedBox(height: 15.0),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )),
                    ),
                    FractionalTranslation(
                        translation: Offset(0.0, -0.5),
                        child: Align(
                          child: CircleAvatar(
                            backgroundImage: NetworkImage(
                                "http://cloud.haltimkab.net:83/pepata/public/haltim.png"),
                            radius: 65.0,
                            // maxRadius: 200.0,
                          ),
                          alignment: FractionalOffset(0.5, 0.0),
                        ))
                  ]),
                ],
              ),
            ),
          ]),
        ],
      ),
    );
  }

  Container menuAtas(Size screenSize) {
    return Container(
      margin: EdgeInsets.only(
          left: 10,
          right: 10,
          top: screenSize.height * .05,
          bottom: screenSize.height * .05),
      child: Row(
        children: <Widget>[
          Container(
            width: screenSize.width * .65,
            // height: screenSize.height * .9,
            decoration: const BoxDecoration(
              color: AppConstants.secondGrayColorTrans,
              borderRadius: BorderRadius.all(
                Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    "Selamat Datang, \n$_namaDinas",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    _alamatDinas,
                    style: TextStyle(fontSize: 12),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    formattedDate.toString(),
                    style: TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            // color: Colors.amber,
            width: screenSize.width * .29,
            child: Center(
                child: Container(
              width: screenSize.width * .2,
              height: screenSize.height * .1,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                image: DecorationImage(
                    image: AssetImage('assets/images/logo.png'),
                    fit: BoxFit.cover),
              ),
            )),
          )
        ],
      ),
    );
  }

  _body() {
    // final List<Map<String, String>> items = List.generate(
    //   10,
    //   (index) => {
    //     "title": "Pajak Restoran Ke-$index",
    //     "description": "User FullName-$index",
    //   },
    // );
    return Column(
      children: [
        Container(
          width: MediaQuery.of(context).size.width,
          height: 100,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: Colors.black.withAlpha(30),
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              MaterialShareIconButton(
                isi: Text(
                  _jmlDaftar,
                  style: TextStyle(color: AppConstants.whiteColor),
                ),
                judul: const Text("Daftar"),
                warna: AppConstants.primaryColor,
                onPressed: () {},
              ),
              MaterialShareIconButton(
                isi: Text(_jmlVerifikasi),
                judul: const Text("Verifikasi"),
                warna: AppConstants.secondGrayColor,
                onPressed: () {},
              ),
              MaterialShareIconButton(
                isi: Text(_jmlProses),
                judul: const Text("Proses"),
                warna: AppConstants.secondColor,
                onPressed: () {},
              ),
            ],
          ),
        ),
        // Batasi tinggi ListView.builder secara eksplisit
        Padding(
          padding: const EdgeInsets.all(5),
          child: Container(
            padding: const EdgeInsets.only(bottom: 20),
            height:
                MediaQuery.of(context).size.height - 200, // Sesuaikan tinggi
            child: ListView.builder(
              itemCount: pendataanJson.length,
              itemBuilder: (context, index) {
                final item = pendataanJson[index];
                return MaterialListItem(
                  title: Text(
                    item.noPengantar,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                    ),
                  ),
                  description: Text(
                    item.noSp2D,
                    style: TextStyle(
                      color: Colors.black.withAlpha(120),
                      fontSize: 13,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DetailPage(
                                idPengajuan: item.idPengajuan,
                              )),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
