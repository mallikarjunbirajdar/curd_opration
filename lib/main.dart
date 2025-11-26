import 'package:curd_opration/todi_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyBWJJjm2oHPv8kQjswQzUlh240XTxcahII',
        appId: '1:999688711728:web:f1234567890abcdef12345',
        messagingSenderId: '999688711728',
        projectId: 'curdwithflutter-eeaf4',
        storageBucket: 'curdwithflutter-eeaf4.firebasestorage.app',
        authDomain: 'curdwithflutter-eeaf4.firebaseapp.com',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: TodoUi(),
    );
  }
}
