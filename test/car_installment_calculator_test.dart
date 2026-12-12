import 'package:flutter_test/flutter_test.dart';

import 'package:car_installment_app/services/car_installment_calculator.dart';

void main() {
  test('ราคา 1,345,000 ดาวน์ 25% ผ่อน 72 เดือน ดอกเบี้ย 2.33% = 15969.07', () {
    final result = CarInstallmentCalculator.calculate(
      carPrice: 1345000,
      downPercent: 25,
      months: 72,
      interestRate: 2.33,
    );
    expect(result.monthlyPayment.toStringAsFixed(2), '15969.07');
  });
}
