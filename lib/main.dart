import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:get_storage/get_storage.dart';
import 'package:frankieuka/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  Stripe.publishableKey = "pk_test_51OYi0mGgnidvUUjmfk325iULHGDch0ElKwm4xQ1oGlhWTepamMOsFVMxMUwwc8kkEYc2ECZkty05nyto3AE5uNg300KfTp6YQS";
  
  await SharedPreferencesHelper.init();
  await GetStorage.init();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}
