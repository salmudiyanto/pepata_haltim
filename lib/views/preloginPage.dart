import 'dart:convert';

import 'package:flutter/material.dart';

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
                  const SizedBox(height: 180),
                  SizedBox(
                    width: sizeScreen.width * 0.6,
                    child: ElevatedButton(
                      onPressed: () {
                        // Arahkan ke halaman login admin
                        print('Login Admin');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'UMUM',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(height: 80),
                  SizedBox(
                    width: sizeScreen.width * 0.6,
                    child: ElevatedButton(
                      onPressed: () {
                        // Arahkan ke halaman login admin
                        print('Login Admin');
                      },
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'OPD',
                        style: TextStyle(fontSize: 16, color: Colors.white),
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
