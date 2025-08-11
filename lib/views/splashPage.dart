import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:pepata_haltim/const.dart';
import 'package:pepata_haltim/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:splash_view/source/presentation/pages/pages.dart';
import 'package:splash_view/source/presentation/presentation.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    var screenSize = MediaQuery.of(context).size;

    return SplashView(
      backgroundColor: AppConstants.whiteColor,
      logo: Image.asset(AppConstants.logo),
      done: Done(IntroPage()),
    );
  }
}

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  final introKey = GlobalKey<IntroductionScreenState>();
  ceklogin() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('loginPepata') == true) {
      Navigator.pushNamedAndRemoveUntil(
          context, AppRoutes.homeScreen, (route) => false);
    }
  }

  void _onIntroEnd(context) {
    Navigator.pushNamedAndRemoveUntil(
        // context, AppRoutes.loginScreen, (route) => false);
        context, AppRoutes.preloginScreen, (route) => false);
  }

  Widget _buildImage(String assetName, [double width = 350]) {
    return Image.asset('assets/$assetName', width: width);
  }

  Widget _buildFullscreenImage() {
    return Image.asset(
      AppConstants.paternBg2,
      fit: BoxFit.cover,
      height: double.infinity,
      width: double.infinity,
      alignment: Alignment.center,
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    ceklogin();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const bodyStyle = TextStyle(fontSize: 19.0);
    const pageDecoration = PageDecoration(
      titleTextStyle: TextStyle(fontSize: 28.0, fontWeight: FontWeight.w700),
      bodyTextStyle: bodyStyle,
      bodyPadding: EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 16.0),
      pageColor: Colors.white,
      imagePadding: EdgeInsets.zero,
    );
    return IntroductionScreen(
      key: introKey,
      globalBackgroundColor: Colors.white,
      allowImplicitScrolling: true,
      autoScrollDuration: 3000,
      infiniteAutoScroll: true,
      globalFooter: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
              backgroundColor: AppConstants.secondGrayColor),
          child: const Text(
            'Lanjut ke halaman Login!',
            style: TextStyle(fontSize: 16.0, fontWeight: FontWeight.bold),
          ),
          onPressed: () => _onIntroEnd(context),
        ),
      ),
      pages: [
        PageViewModel(
          title: 'Deskripsi',
          body:
              "Aplikasi Pepata Haltim (Pelayanan Pajak dengan Digitalisasi) adalah aplikasi berbasis android, Sebagai bentuk inovasi pelayanan yang cepat, akurat dan terintegrasi dengan menghubungkan layanan antara wajib pajak dengan pengelola secara real time.",
          image: _buildImage('images/monitoring.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Fitur",
          body:
              "Aplikasi Pepata Haltim ini mempunyai fitur-fitur antara lain, menu pendaftaran dan pendataan wajib pajak,monitoring berkas pelayanan, download SPTPD dan SSPD dan utility lainnya.",
          image: _buildImage('images/download.png'),
          decoration: pageDecoration,
        ),
        PageViewModel(
          title: "Masuk",
          body: "Silahkan Login berdasarkan user yang telah didaftarkan.",
          image: _buildImage('images/auth.png'),
          decoration: pageDecoration,
        ),
      ],
      onDone: () => _onIntroEnd(context),
      onSkip: () => _onIntroEnd(context), // You can override onSkip callback
      showSkipButton: true,
      skipOrBackFlex: 0,
      nextFlex: 0,
      showBackButton: false,
      //rtl: true, // Display as right-to-left
      back: const Icon(Icons.arrow_back),
      skip: const Text('Skip',
          style: TextStyle(
              fontWeight: FontWeight.w600, color: AppConstants.secondColor)),
      next: const Icon(
        Icons.arrow_forward,
        color: AppConstants.secondColor,
      ),
      done: const Text('Done',
          style: TextStyle(
              fontWeight: FontWeight.w600, color: AppConstants.secondColor)),
      curve: Curves.fastLinearToSlowEaseIn,
      controlsMargin: const EdgeInsets.all(16),
      controlsPadding: kIsWeb
          ? const EdgeInsets.all(12.0)
          : const EdgeInsets.fromLTRB(8.0, 4.0, 8.0, 4.0),
      dotsDecorator: const DotsDecorator(
        size: Size(10.0, 10.0),
        color: AppConstants.secondColor,
        activeSize: Size(22.0, 10.0),
        activeShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(25.0)),
        ),
      ),
      dotsContainerDecorator: const ShapeDecoration(
        color: AppConstants.secondGrayColorTrans,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
      ),
    );
  }
}
