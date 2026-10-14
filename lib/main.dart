import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:lavishly/core/services/api_services/shared_preferences_helper.dart';
import 'package:get_storage/get_storage.dart';
import 'package:lavishly/my_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // FlutterFire CLI generate করা file

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Global HTTP overrides for Let's Encrypt / Staging SSL compatibility
  HttpOverrides.global = MyHttpOverrides();

  // ✅ Dotenv
  await dotenv.load(fileName: ".env");

  // ✅ Firebase Initialization
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ✅ Stripe Key
  Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY'] ?? '';

  // ✅ SharedPreferences
  await SharedPreferencesHelper.init();

  // ✅ GetStorage
  await GetStorage.init();

  // ✅ Run App
  runApp(const MyApp());
}
