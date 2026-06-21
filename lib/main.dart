import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // WAJIB: Ganti nilai string di bawah ini dengan kredensial Web App Firebase Anda sendiri!
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyBeoStpeeGEcHiXiANBy8v8EwpbnvLyLuY", 
        authDomain: "flutter-f724e.firebaseapp.com", 
        projectId: "flutter-f724e",
        storageBucket: "flutter-f724e.firebasestorage.app",
        messagingSenderId: "900935493195",
        appId: "1:900935493195:web:6f06ed46398a4db2f3cfce"
      ),
    );
    print("Firebase sukses terhubung!");
  } catch (e) {
    print("Error Firebase init: $e");
  }

  runApp(const SpaceNewsApp());
}

class SpaceNewsApp extends StatelessWidget {
  const SpaceNewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SpaceNews Core',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}