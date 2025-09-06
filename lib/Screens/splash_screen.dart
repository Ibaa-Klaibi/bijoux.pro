import 'package:bijoux.pro/Screens/GetStarted.dart';
import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:google_fonts/google_fonts.dart';
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5E1D3), 
      body: Center(
        child: AnimatedTextKit(
          animatedTexts: [
            TyperAnimatedText(
              'Bijoux',
              textStyle: GoogleFonts.greatVibes(
                fontSize: 80,
                color: Color(0xFFBFA58A),
              ),
              speed: Duration(milliseconds: 100),
            ),
          ],
          totalRepeatCount: 1,
          onFinished: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => GetStarted()),
            );
          },
        ),
      ),
    );
  }
}
