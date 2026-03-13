import 'package:flutter/material.dart';
import 'core/di/injection.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Barcha dependency lar ro'yxatga olinadi
  await configureDependencies();

  runApp(const MyApp());
}
