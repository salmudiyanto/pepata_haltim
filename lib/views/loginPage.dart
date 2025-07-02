import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:motion_toast/motion_toast.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/routes.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController loginEmailController = TextEditingController();
  TextEditingController loginPasswordController = TextEditingController();

  final FocusNode focusNodeEmail = FocusNode();
  final FocusNode focusNodePassword = FocusNode();

  bool _loading = false;

  bool _obscureTextPassword = true;

  Future _simpanLogin(
      String name, String token, String email, String alamat) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('token', token);
    await prefs.setString('email', email);
    await prefs.setString('alamat', alamat);
    await prefs.setBool('loginPepata', true);
  }

  Future _prosesLogin() async {
    MotionToast.info(
            title: const Text("Info"),
            description: const Text("Menunggu Login"))
        .show(context);
    setState(() {
      _loading = true;
    });
    try {
      String url =
          "${AppConstants.alamatURL}pepata-login"; // Replace with your Laravel API endpoint
      final response = await http.post(Uri.parse(url), body: {
        "email": loginEmailController.text,
        "password": loginPasswordController.text
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['responseCode'] == 200) {
          MotionToast.success(
                  title: const Text("Sukses"),
                  description: Text(data['responseDescription']))
              .show(context);
          _simpanLogin(data['data']['name'], data['data']['token'],
                  data['data']['email'], data['data']['alamat'])
              .whenComplete(() => Navigator.pushNamedAndRemoveUntil(
                  context, AppRoutes.homeScreen, (route) => false));
        } else {
          setState(() {
            loginEmailController.clear();
            loginPasswordController.clear();
            _loading = false;
          });
          MotionToast.warning(
                  title: const Text("Info"),
                  description: Text(data['responseDescription']))
              .show(context);
        }
      } else if (response.statusCode == 401) {
        setState(() {
          loginEmailController.clear();
          loginPasswordController.clear();
          _loading = false;
        });
        MotionToast.warning(
                title: const Text("Info"),
                description: const Text("Email atau Password Salah"))
            .show(context);
      } else {
        setState(() {
          loginEmailController.clear();
          loginPasswordController.clear();
          _loading = false;
        });
        MotionToast.warning(
                title: const Text("Info"),
                description: const Text(
                    "Tidak dapat terhubung dengan server, hubungi admin"))
            .show(context);
      }
    } catch (e) {
      setState(() {
        loginEmailController.clear();
        loginPasswordController.clear();
        _loading = false;
      });
      MotionToast.warning(
              title: const Text("Peringatan"),
              description: const Text("Tidak dapat terhubung dengan server"))
          .show(context);
      print(e);
    }
  }

  // Navigator
  //     .pushNamedAndRemoveUntil(
  //         context,
  //         AppRoutes.homeScreen,
  //         (route) => false)

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    focusNodeEmail.dispose();
    focusNodePassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var sizeScreen = MediaQuery.of(context).size;
    double tinggiScreen = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Container(
            width: sizeScreen.width,
            height: sizeScreen.height,
            decoration: const BoxDecoration(
              image: DecorationImage(
                  alignment: Alignment.topCenter,
                  image: AssetImage(AppConstants.paternBg2),
                  fit: BoxFit.fitHeight),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.only(top: tinggiScreen * .2),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20.0),
                    child: Image(
                      height: MediaQuery.of(context).size.height > 800
                          ? 191.0
                          : 150,
                      fit: BoxFit.fill,
                      image: const AssetImage(AppConstants.logo),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: ConstrainedBox(
                    constraints: BoxConstraints.expand(),
                    child: Container(
                      padding: const EdgeInsets.only(top: 23.0),
                      child: Column(
                        children: <Widget>[
                          _loading
                              ? Center(
                                  child: Column(
                                    children: <Widget>[
                                      LoadingAnimationWidget.twistingDots(
                                        leftDotColor: AppConstants.primaryColor,
                                        rightDotColor: AppConstants.secondColor,
                                        size: 100,
                                      ),
                                      const Text("Menunggu Login.."),
                                    ],
                                  ),
                                )
                              : Stack(
                                  alignment: Alignment.topCenter,
                                  children: <Widget>[
                                    Card(
                                      elevation: 10.0,
                                      color: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      child: Container(
                                        width: 300.0,
                                        height: 190.0,
                                        child: Column(
                                          children: <Widget>[
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 20.0,
                                                  bottom: 20.0,
                                                  left: 25.0,
                                                  right: 25.0),
                                              child: TextField(
                                                focusNode: focusNodeEmail,
                                                controller:
                                                    loginEmailController,
                                                keyboardType:
                                                    TextInputType.emailAddress,
                                                style: const TextStyle(
                                                    fontFamily:
                                                        'WorkSansSemiBold',
                                                    fontSize: 16.0,
                                                    color: Colors.black),
                                                decoration:
                                                    const InputDecoration(
                                                  border: InputBorder.none,
                                                  icon: Icon(
                                                    FontAwesomeIcons.envelope,
                                                    color: Colors.black,
                                                    size: 22.0,
                                                  ),
                                                  hintText: 'Alamat Email',
                                                  hintStyle: TextStyle(
                                                      fontFamily:
                                                          'WorkSansSemiBold',
                                                      fontSize: 17.0),
                                                ),
                                                onSubmitted: (_) {
                                                  focusNodePassword
                                                      .requestFocus();
                                                },
                                              ),
                                            ),
                                            Container(
                                              width: 250.0,
                                              height: 1.0,
                                              color: Colors.grey[400],
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 20.0,
                                                  bottom: 20.0,
                                                  left: 25.0,
                                                  right: 25.0),
                                              child: TextField(
                                                focusNode: focusNodePassword,
                                                controller:
                                                    loginPasswordController,
                                                obscureText:
                                                    _obscureTextPassword,
                                                style: const TextStyle(
                                                    fontFamily:
                                                        'WorkSansSemiBold',
                                                    fontSize: 16.0,
                                                    color: Colors.black),
                                                decoration: InputDecoration(
                                                  border: InputBorder.none,
                                                  icon: const Icon(
                                                    FontAwesomeIcons.lock,
                                                    size: 22.0,
                                                    color: Colors.black,
                                                  ),
                                                  hintText: 'Password',
                                                  hintStyle: const TextStyle(
                                                      fontFamily:
                                                          'WorkSansSemiBold',
                                                      fontSize: 17.0),
                                                  suffixIcon: GestureDetector(
                                                    onTap: _toggleLogin,
                                                    child: Icon(
                                                      _obscureTextPassword
                                                          ? FontAwesomeIcons.eye
                                                          : FontAwesomeIcons
                                                              .eyeSlash,
                                                      size: 15.0,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                onSubmitted: (_) {
                                                  _toggleSignInButton();
                                                },
                                                textInputAction:
                                                    TextInputAction.go,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(top: 170.0),
                                      decoration: const BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                              Radius.circular(5.0)),
                                          color: AppConstants.secondColor),
                                      child: MaterialButton(
                                        highlightColor: Colors.transparent,
                                        splashColor: AppConstants.grayColor,
                                        child: const Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 10.0, horizontal: 42.0),
                                          child: Text(
                                            'LOGIN',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 25.0,
                                                fontFamily: 'WorkSansBold'),
                                          ),
                                        ),
                                        onPressed: () => {
                                          // Navigator
                                          //     .pushNamedAndRemoveUntil(
                                          //         context,
                                          //         AppRoutes.homeScreen,
                                          //         (route) => false)
                                          loginEmailController.text.isEmpty ||
                                                  loginPasswordController
                                                      .text.isEmpty
                                              ? MotionToast.error(
                                                      title:
                                                          const Text("Error"),
                                                      description: const Text(
                                                          "Email dan Password harus di isi"))
                                                  .show(context)
                                              : _prosesLogin()
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                          // Padding(
                          //   padding: const EdgeInsets.only(top: 10.0),
                          //   child: TextButton(
                          //     onPressed: () {},
                          //     child: const Text(
                          //       'Lupa Password?',
                          //       style: TextStyle(
                          //           decoration: TextDecoration.underline,
                          //           color: Colors.black,
                          //           fontSize: 16.0,
                          //           fontFamily: 'WorkSansMedium'),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _toggleSignInButton() {
    // CustomSnackBar(context, const Text('Login button pressed'));
  }

  void _toggleLogin() {
    setState(() {
      _obscureTextPassword = !_obscureTextPassword;
    });
  }
}
