import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:get_storage/get_storage.dart';
import 'package:frankieuka/my_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart'; // FlutterFire CLI generate করা file

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ Firebase Initialization
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // ✅ Stripe Key
  Stripe.publishableKey =
      "pk_test_51OYi0mGgnidvUUjmfk325iULHGDch0ElKwm4xQ1oGlhWTepamMOsFVMxMUwwc8kkEYc2ECZkty05nyto3AE5uNg300KfTp6YQS";

  // ✅ SharedPreferences
  await SharedPreferencesHelper.init();

  // ✅ GetStorage
  await GetStorage.init();

  // ✅ Dotenv
  await dotenv.load(fileName: ".env");

  // ✅ Run App
  runApp(const MyApp());
}
