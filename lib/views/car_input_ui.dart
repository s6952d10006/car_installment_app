import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../app_colors.dart';
import '../services/car_installment_calculator.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  static const List<int> _monthOptions = [24, 36, 48, 60, 72, 84];
  static const int _defaultMonths = 24;

  final _priceController = TextEditingController();
  final _downController = TextEditingController();
  final _interestController = TextEditingController();
  final _scrollController = ScrollController();

  int _selectedMonths = _defaultMonths;
  double? _monthlyPayment; // null = ยังไม่แสดงผลลัพธ์

  @override
  void dispose() {
    _priceController.dispose();
    _downController.dispose();
    _interestController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// ปุ่ม "คำนวณ": ตรวจข้อมูลก่อน ถ้าครบจึงคำนวณและแสดงผลด้านล่าง
  void _calculate() {
    FocusScope.of(context).unfocus();

    final price = double.tryParse(_priceController.text.trim());
    final down = double.tryParse(_downController.text.trim());
    final interest = double.tryParse(_interestController.text.trim());

    if (price == null || price <= 0) {
      _showWarning('กรุณาป้อนราคารถ');
      return;
    }
    if (down == null) {
      _showWarning('กรุณาป้อนจำนวนเงินดาวน์');
      return;
    }
    if (down < 0 || down > 100) {
      _showWarning('เงินดาวน์ต้องอยู่ระหว่าง 0 - 100 เปอร์เซ็นต์');
      return;
    }
    if (interest == null) {
      _showWarning('กรุณาป้อนดอกเบี้ย');
      return;
    }

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    final result = CarInstallmentCalculator.calculate(
      carPrice: price,
      downPercent: down,
      months: _selectedMonths,
      interestRate: interest,
    );
    setState(() => _monthlyPayment = result.monthlyPayment);

    // เลื่อนลงไปให้เห็นผลลัพธ์
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOut,
      );
    });
  }

  /// ปุ่ม "ยกเลิก": ล้างข้อมูลและกลับเป็นค่าเริ่มต้นเหมือนตอนเปิดหน้าจอ
  void _reset() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    _priceController.clear();
    _downController.clear();
    _interestController.clear();
    setState(() {
      _selectedMonths = _defaultMonths;
      _monthlyPayment = null;
    });
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
  }

  void _showWarning(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.fixed,
          duration: const Duration(seconds: 3),
          content: Text(
            message,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        centerTitle: true,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const Text(
          'คำนวณงวดรถ',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w300),
        ),
      ),
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          controller: _scrollController,
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'คำนวณงวดรถ',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Center(
                child: Image.asset(
                  'assets/images/car_icon.png',
                  width: 180,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.directions_car, size: 100),
                ),
              ),
              const SizedBox(height: 24),
              _label('ราคารถ (บาท)'),
              _numberField(_priceController, 'เช่น 1,299,990.00  879,000.00'),
              const SizedBox(height: 16),
              _label('จำนวนเงินดาวน์ (%)'),
              _numberField(_downController, 'เช่น 15, 20'),
              const SizedBox(height: 16),
              _label('ระยะเวลาผ่อน (เดือน)'),
              const SizedBox(height: 8),
              _monthSelector(),
              const SizedBox(height: 16),
              _label('ดอกเบี้ย (ร้อยละต่อปี)'),
              _numberField(
                _interestController,
                'เช่น 1.99, 2.89',
                action: TextInputAction.done,
                onSubmitted: _calculate,
              ),
              const SizedBox(height: 28),
              _actionButton('คำนวณ', AppColors.navy, _calculate),
              const SizedBox(height: 12),
              _actionButton('ยกเลิก', AppColors.orange, _reset),
              if (_monthlyPayment != null) ...[
                const SizedBox(height: 32),
                const Text(
                  'ผลค่างวดรถ',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 34, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 20),
                _resultCard(_monthlyPayment!),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      );

  Widget _numberField(
    TextEditingController controller,
    String hint, {
    TextInputAction action = TextInputAction.next,
    VoidCallback? onSubmitted,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.black, width: 1.2),
    );
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: action,
      onSubmitted: (_) => onSubmitted?.call(),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*')),
      ],
      style: const TextStyle(fontSize: 18),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(fontSize: 18, color: Color(0xFF49454F)),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppColors.navy, width: 2),
        ),
      ),
    );
  }

  Widget _monthSelector() {
    return GridView.count(
      crossAxisCount: 3,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 16,
      childAspectRatio: 2.6,
      children: [
        for (final m in _monthOptions)
          _MonthChip(
            months: m,
            selected: m == _selectedMonths,
            onTap: () => setState(() => _selectedMonths = m),
          ),
      ],
    );
  }

  Widget _actionButton(String label, Color color, VoidCallback onPressed) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _resultCard(double monthly) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.navy,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          const Text(
            'ค่างวดรถ',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              monthly.toStringAsFixed(2),
              style: const TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'บาท/เดือน',
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _MonthChip extends StatelessWidget {
  const _MonthChip({
    required this.months,
    required this.selected,
    required this.onTap,
  });

  final int months;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.navy : AppColors.chip,
      elevation: 2,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Center(
          child: Text(
            '$months',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.white : AppColors.chipText,
            ),
          ),
        ),
      ),
    );
  }
}
