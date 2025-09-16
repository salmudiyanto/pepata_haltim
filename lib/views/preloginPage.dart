import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pepata_haltim/routes.dart';
import 'package:url_launcher/url_launcher.dart';

class PreLoginPage extends StatefulWidget {
  const PreLoginPage({super.key});

  @override
  State<PreLoginPage> createState() => _PreLoginPageState();
}

class _PreLoginPageState extends State<PreLoginPage> {


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var sizeScreen = MediaQuery.of(context).size;
    double tinggiScreen = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(left: 0,
            top: 2,
              child: Image.asset(
              'assets/images/rectangle_back.png',
              width: sizeScreen.width,
              // height: sizeScreen.height * .5,
              // fit: BoxFit.cover,
            ),),
            Positioned(
              top: sizeScreen.height * .1,
              left: (sizeScreen.width - (sizeScreen.width * 0.7)) / 2,
              child: Image.asset(
              'assets/images/logo_transparan.png',
              width: sizeScreen.width * .7,
            ),),
            Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: sizeScreen.height * .3),
                  SizedBox(
                    width: sizeScreen.width * 0.6,
                    child: ElevatedButton(
                      onPressed: () async {
                        final Uri url = Uri.parse('http://cloud.haltimkab.net:83/pepata_umum/public/');
                        try {
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url, mode: LaunchMode.externalApplication);
                          } else {
                            // Tampilkan alasan kenapa gagal
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Tidak bisa membuka URL. Pastikan format benar dan koneksi internet aktif.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Gagal membuka URL. Error: ${e.toString()}'),
                            backgroundColor: Colors.red,
                          ),
                        );
                        // print('Error details: $e');
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Color(0xFF16387A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset('assets/images/icon_umum.png',
                          width: sizeScreen.width * .05 ,
                          height: sizeScreen.height * .05,),
                          SizedBox(width: 8,),
                          const Text(
                            'UMUM',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: sizeScreen.height * .1),
                  SizedBox(
                    width: sizeScreen.width * 0.6,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamedAndRemoveUntil(
        context, AppRoutes.loginScreen, (route) => false);
        // context, AppRoutes.preloginScreen, (route) => false);
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Color(0xFF47BFCD),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset('assets/images/icon.png',
                          width: sizeScreen.width * .05 ,
                          height: sizeScreen.height * .05,),
                          const SizedBox(width: 8,)
,                          const Text(
                            'OPD',
                            style: TextStyle(fontSize: 16, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
        ),
    );
  }

  void _toggleSignInButton() {
    // CustomSnackBar(context, const Text('Login button pressed'));
  }

}
