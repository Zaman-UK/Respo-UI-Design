import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/widgets.dart';

import '../../utils/routes/route_names.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
   Future.delayed(const Duration(seconds: 5),() {
     Navigator.pushReplacementNamed(context, RoutesName.login);
   });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.blue.shade900,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset(
                'Assets/images/mlogo.png',
                scale: 6,
              ),
            ),
            const SizedBox(
              height: 40,
            ),
            SizedBox(
              child: DefaultTextStyle(
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                  color: Colors.white70,
                  shadows: [
                    Shadow(
                      blurRadius: 4.0,
                      color: Colors.blueAccent,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
                child: AnimatedTextKit(
                  repeatForever: true,
                  animatedTexts: [
                    TyperAnimatedText(
                      'WELCOME TO SNGPL RECORD DIGITIZATION',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
