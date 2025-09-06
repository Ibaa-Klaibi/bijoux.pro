import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});
  final String appName = "Bijoux";
  final String version = "1.0.0";
  final String developers = "Eng. Ibaa Jawad Klaibi";
  final String releaseDate = "August 2025"; 
  final String githubUrl = "https://github.com/Ibaa-Klaibi";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5E1D3), // بيج ناعم
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 50),
              Center(
                child: Text(
                  appName,
                  style: GoogleFonts.farsan(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown[700],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              
              
              const SizedBox(height: 20),
              Text(
                "Version: $version",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Developer: $developers",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Release Date: $releaseDate",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                "Thank you for using our app!",
                style: GoogleFonts.farsan(
                  fontSize: 16,
                  color: Colors.brown[500],
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {
                },
                child: Text(
                  " $githubUrl",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color.fromARGB(255, 101, 103, 104),
                    decoration: TextDecoration.underline,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

