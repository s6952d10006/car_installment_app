import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const CarInstallmentApp());
}

class CarInstallmentApp extends StatelessWidget {
  const CarInstallmentApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Car Installments',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: AppColors.navy,
        scaffoldBackgroundColor: AppColors.background,
        textTheme: GoogleFonts.kanitTextTheme(),
      ),
      // เริ่มแอปที่หน้า SplashScreenUi
      home: const SplashScreenUi(),
    );
  }
}
