
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:san_aa/firebase_options.dart';
import 'core/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const SanaaApp());
}

class SanaaApp extends StatelessWidget {
  const SanaaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'صنعة',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const Scaffold(
        body: Center(
          child: Text('صنعة'),
        ),
      ),
    );
  }
}
