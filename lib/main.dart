import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Aqui inicializamos o Firebase com as chaves que você acabou de pegar!
  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyBC_y50eJlAqjEevSA-pyNivzvfYSrFcW0",
      authDomain: "semsairdamesa-bc8f9.firebaseapp.com",
      projectId: "semsairdamesa-bc8f9",
      storageBucket: "semsairdamesa-bc8f9.firebasestorage.app",
      messagingSenderId: "412811040161",
      appId: "1:412811040161:web:ed783868252131e46727e0",
    ),
  );
  
  runApp(const XinguFoodApp());
}

class XinguFoodApp extends StatelessWidget {
  const XinguFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XinguFood',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.grey,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 184, 7, 7),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      // 
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          if (snapshot.hasData) {
            return const HomeScreen(); // 
          }
          return const LoginScreen(); // 
        },
      ),
    );
  }
}