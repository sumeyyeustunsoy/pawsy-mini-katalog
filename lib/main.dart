import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/pawsy_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Open the platform-backed store before any view model starts reading or
  // writing favorites and cart contents.
  await SharedPreferences.getInstance();
  runApp(const PawsyApp());
}
