import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  static const appName = "PEPATA HALTIM";
  static final navigationKey = GlobalKey<NavigatorState>();
  static const whiteColor = Color(0xFFFFFFFF);
  static const primaryColor = Color(0xFF173878);
  static const secondColor = Color(0xFF47becd);
  static const grayColor = Color(0xFF969EAB);
  static const secondGrayColor = Color(0xFFBED6DF);
  static const secondGrayColorTrans = Color(0x99BED6DF);
  static const Color infoColor = Color.fromRGBO(17, 205, 239, 1.0);
  static const Color errorColor = Color.fromRGBO(245, 54, 92, 1.0);
  static const Color successColor = Color.fromRGBO(45, 206, 137, 1.0);
  static const Color warningColor = Color.fromRGBO(251, 99, 64, 1.0);
  static const String logo = "assets/images/logo.png";
  static const String paternBg = "assets/images/patterns.jpg";
  static const String paternBg2 = 'assets/images/bg_atas.jpg';
  static final RegExp emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.([a-zA-Z]{2,})+",
  );

  static final RegExp passwordRegex = RegExp(
    r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$#!%*?&_])[A-Za-z\d@#$!%*?&_].{7,}$',
  );

  // static const String alamatURL =
  //     "http://cloud.haltimkab.net:83/pepata/public/api/";
  // static const String dokumenLink =
  //     "http://cloud.haltimkab.net:83/pepata/public/sptpd/";
  // static const String dokumenLinkSSPD =
  //     "http://cloud.haltimkab.net:83/pepata/public/sspd/";

  static const String alamatURL =
      "http://192.168.1.9:8080/pepata-haltim_web/public/api/";
  static const String dokumenLink =
      "http://192.168.1.9:8080/pepata-haltim_web/public/sptpd/";
  static const String dokumenLinkSSPD =
      "http://192.168.1.9:8080/pepata-haltim_web/public/sspd/";
}

class SizeConfig {
  static late MediaQueryData _mediaQueryData;
  static late double screenWidth;
  static late double screenHeight;
  static late double blockSizeHorizontal;
  static late double blockSizeVertical;

  static late double _safeAreaHorizontal;
  static late double _safeAreaVertical;
  static late double safeBlockHorizontal;
  static late double safeBlockVertical;

  void init(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
    screenWidth = _mediaQueryData.size.width;
    screenHeight = _mediaQueryData.size.height;
    blockSizeHorizontal = screenWidth / 100;
    blockSizeVertical = screenHeight / 100;

    _safeAreaHorizontal =
        _mediaQueryData.padding.left + _mediaQueryData.padding.right;
    _safeAreaVertical =
        _mediaQueryData.padding.top + _mediaQueryData.padding.bottom;
    safeBlockHorizontal = (screenWidth - _safeAreaHorizontal) / 100;
    safeBlockVertical = (screenHeight - _safeAreaVertical) / 100;
  }
}
