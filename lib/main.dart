import 'package:flutter/material.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/routes.dart';
import 'package:pepata_haltim/views/homePage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:pepata_haltim/views/loginPage.dart';
import 'package:pepata_haltim/views/preloginPage.dart';
import 'package:pepata_haltim/views/splashPage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(),
      title: AppConstants.appName,
      initialRoute: '/splash-screen',
      navigatorKey: AppConstants.navigationKey,
      routes: {
        AppRoutes.homeScreen: (context) => const HomePageSceen(),
        AppRoutes.loginScreen: (context) => const LoginScreen(),
        AppRoutes.preloginScreen: (context) => const PreLoginPage(),
        AppRoutes.splashScreen: (context) => const SplashPage(),
      },
    );
  }
}
