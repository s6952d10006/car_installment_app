import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../app_colors.dart';
import 'car_input_ui.dart';

// ===== แก้ไขข้อความท้ายหน้า Splash ตรงนี้ =====
const String kCreatedBy = 'Created by Armmy MeowKingKai';
const String kUniversity = 'Southeast Asia University';
// ============================================

class SplashScreenUi extends StatefulWidget {
  const SplashScreenUi({super.key});

  @override
  State<SplashScreenUi> createState() => _SplashScreenUiState();
}

class _SplashScreenUiState extends State<SplashScreenUi> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // แสดง 3 วินาที แล้วเปิด CarInputUi แบบย้อนกลับไม่ได้ (pushReplacement)
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const CarInputUi()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.navy,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Image.asset(
                        'assets/images/car_icon.png',
                        width: 275,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.directions_car,
                          size: 160,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'คำนวณงวดรถ',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'CAR INSTALLMENTS',
                        style: TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const SizedBox(
                        width: 52,
                        height: 52,
                        child: CircularProgressIndicator(
                          strokeWidth: 4,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Text(
                kCreatedBy,
                style: TextStyle(fontSize: 16, color: AppColors.footer),
              ),
              const SizedBox(height: 4),
              const Text(
                kUniversity,
                style: TextStyle(fontSize: 16, color: AppColors.footer),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
