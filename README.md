# Car Installments (คำนวณงวดรถ)

ต้องใช้ Flutter 3.47 ขึ้นไป (ใช้แพ็กเกจ material_ui)

## วิธีรัน
```
flutter pub get
flutter run
```

## โครงสร้าง
- `lib/views/splash_screen_ui.dart` แสดง 3 วินาที แล้วไป CarInputUi (ย้อนกลับไม่ได้)
- `lib/views/car_input_ui.dart` ฟอร์มกรอกข้อมูล, ปุ่มคำนวณ, ปุ่มยกเลิก, แสดงผล
- `lib/services/car_installment_calculator.dart` สูตรคำนวณ
