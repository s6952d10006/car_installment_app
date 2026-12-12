/// ผลลัพธ์การคำนวณค่างวดรถ
class CarInstallmentResult {
  const CarInstallmentResult({
    required this.downPayment,
    required this.financedAmount,
    required this.totalInterest,
    required this.monthlyPayment,
  });

  final double downPayment; // เงินดาวน์ (บาท)
  final double financedAmount; // ยอดจัด (บาท)
  final double totalInterest; // ดอกเบี้ยทั้งหมด (บาท)
  final double monthlyPayment; // ค่างวดรถ (บาท/เดือน)
}

class CarInstallmentCalculator {
  CarInstallmentCalculator._();

  /// สูตร
  /// เงินดาวน์ = ราคารถ * เงินดาวน์ (%) / 100
  /// ยอดจัด = ราคารถ - เงินดาวน์
  /// ดอกเบี้ยทั้งหมด = ยอดจัด * (ดอกเบี้ย / 100) * (ระยะเวลาผ่อน / 12)
  /// ค่างวดรถ = (ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน
  static CarInstallmentResult calculate({
    required double carPrice,
    required double downPercent,
    required int months,
    required double interestRate,
  }) {
    final downPayment = carPrice * downPercent / 100;
    final financedAmount = carPrice - downPayment;
    final totalInterest =
        financedAmount * (interestRate / 100) * (months / 12);
    final monthlyPayment = (financedAmount + totalInterest) / months;

    return CarInstallmentResult(
      downPayment: downPayment,
      financedAmount: financedAmount,
      totalInterest: totalInterest,
      monthlyPayment: monthlyPayment,
    );
  }
}
