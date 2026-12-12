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

## สูตรคำนวณ
เงินดาวน์ = ราคารถ * เงินดาวน์ (%) / 100
<br>
ยอดจัด = ราคารถ - เงินดาวน์
<br>
ดอกเบี้ยทั้งหมด = ยอดจัด * (ดอกเบี้ย (ร้อยละต่อปี) / 100 ) * (ระยะเวลาผ่อน (เดือน) / 12)
<br>
ค่างวดรถ = ( ยอดจัด + ดอกเบี้ยทั้งหมด) / ระยะเวลาผ่อน (เดือน)

## Screenshots

<kbd>
   <img width="300" alt="localhost_60373_(iPhone 16 Pro Max)" src="https://github.com/user-attachments/assets/eb4f845d-c73a-4a09-8b78-f032f8846cb1" />

</kbd>
&nbsp; &nbsp; &nbsp; &nbsp;
<kbd>
   <img width="300" alt="localhost_60373_(iPhone 16 Pro Max) (1)" src="https://github.com/user-attachments/assets/f6e2bec9-a145-410f-8bb0-186719dfe0ca" />
</kbd>
<br><br>

<kbd>
   <img width="300" alt="localhost_60373_(iPhone 16 Pro Max) (2)" src="https://github.com/user-attachments/assets/b784a0b6-4d33-430c-a443-55d71abf0afe" />

</kbd>
&nbsp; &nbsp; &nbsp; &nbsp;
<kbd>
  <img width="300" alt="localhost_60373_(iPhone 16 Pro Max) (3)" src="https://github.com/user-attachments/assets/068f6eac-598e-4a29-a772-42fde66b4a29" />

</kbd>
