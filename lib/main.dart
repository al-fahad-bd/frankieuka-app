import 'package:flutter/material.dart';
import 'package:frankieuka/core/services/api_services/shared_preferences_helper.dart';
import 'package:get_storage/get_storage.dart';
import 'package:frankieuka/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferencesHelper.init();
  await GetStorage.init();
  runApp(const MyApp());
}
