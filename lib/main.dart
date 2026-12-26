import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/splash_screen.dart';
import 'state/enquiry_model.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const AaskaApp());
}

class AaskaApp extends StatefulWidget {
  const AaskaApp({super.key});

  @override
  State<AaskaApp> createState() => _AaskaAppState();
}

class _AaskaAppState extends State<AaskaApp> {
  final _enquiry = EnquiryModel();

  @override
  void dispose() {
    _enquiry.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return EnquiryScope(
      model: _enquiry,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'AASKA SANITATION',
        theme: AppTheme.light,
        home: const SplashScreen(),
      ),
    );
  }
}
