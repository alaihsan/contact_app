import 'dart:async';
import 'package:flutter/material.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Timer 3 Detik
    Timer(const Duration(seconds: 3), () {
      // Pindah ke Home dan hapus Splash dari back stack
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Icon Kontak Sederhana
            const Icon(
              Icons.contact_phone, 
              size: 80, 
              color: Colors.blueAccent
            ),
            const SizedBox(height: 20),
            // Teks sesuai request
            const Text(
              "Buku Kontak",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "by Miftah Firdaus",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 50),
            // Loading indicator kecil
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}