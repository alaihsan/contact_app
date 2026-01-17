import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:contact_app/providers/contact_provider.dart';
import 'package:contact_app/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MultiProvider digunakan agar bisa menambah provider lain dengan mudah nanti
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ContactProvider()),
      ],
      child: MaterialApp(
        title: 'Buku Kontak',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          scaffoldBackgroundColor: Colors.white,
          // Mengatur font default jika diinginkan
          fontFamily: 'SanFrancisco', // Pastikan font disetup di pubspec jika ada
        ),
        // Mulai dari Splash Screen
        home: const SplashScreen(),
      ),
    );
  }
}