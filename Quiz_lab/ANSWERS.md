# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: จุฑาภรณ์ ซังเรือง
รหัสนักศึกษา: 67115998
minTitle = 5 · maxPages = 700

## A1 · validation (Q1)

`lib/validators.dart:5-10`

```dart
String? validateTitle(String? v) {
  final name = (v ?? '').trim();
  if (name.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (name.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}
```

- ถูกปฏิเสธ: `"abcd"` (ยาว 4) ขึ้น error "ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร" (screenshots/s2_error.png)
- ผ่านพอดีขอบ: `"  abcde  "` (ยาว 5 หลัง trim)

ช่องว่างหน้าหลังไม่ทำให้ผลผิด เพราะบรรทัด 6 เรียก `trim()` ตัดช่องว่างทิ้งก่อน แล้วค่อยนับความยาวที่บรรทัด 8 `"  abcde  "` จึงถูกนับเป็น 5 ตัวพอดี ส่วนชื่อที่มีแต่ช่องว่างจะกลายเป็นข้อความว่างและโดนบรรทัด 7 ตอนบันทึกก็ trim ซ้ำที่ `lib/screens/add_screen.dart:30` ชื่อที่เก็บจึงไม่มีช่องว่างติดมา

## A2 · setState (Q1)

`lib/screens/home_screen.dart:39` `setState(() => b.finished = true);`

ลองเปลี่ยนเป็น `b.finished = true;` เฉย ๆ แล้วรัน พอกดอ่านจบแล้วกลับมาที่ Home จอเหมือนเดิมทุกอย่าง ตัวนับยังเป็น "อ่านจบ 0/1 เล่ม" ชื่อไม่ขีดฆ่า ไอคอนยังเป็นหนังสือ ทั้งที่ค่า `finished` เปลี่ยนเป็น true แล้ว (เปิดหน้า Detail อีกครั้งจะเห็นสถานะ "อ่านจบแล้ว") เพราะไม่มีใครบอก Flutter ว่าข้อมูลเปลี่ยน จึงไม่เรียก `build()` ใหม่ ใส่ setState กลับคืนแล้วก่อนส่ง

## A3 · รับผลลัพธ์จาก Add (Q2)

`lib/screens/home_screen.dart:23-30`

```dart
Future<void> _openAdd() async {
  final newBook = await Navigator.push<Book>(
    context,
    MaterialPageRoute(builder: (_) => const AddScreen()),
  );
  if (!mounted || newBook == null) return;
  setState(() => _shelf.add(newBook));
}
```

กด Back ที่หน้าเพิ่มหนังสือได้ `null` เพราะเป็นการ pop โดยไม่ส่งค่า บรรทัด 28 เจอ null แล้ว return เลย จึงไม่มีอะไรเพิ่มลง list

ต้องตรวจ mounted หลัง await เพราะระหว่างรอ AddScreen หน้า Home อาจถูกปิดไปแล้ว ถ้าเรียก `setState` บน State ที่ dispose ไปแล้วจะเกิด error `setState() called after dispose()`

## A4 · ข้อมูลระหว่างหน้า (Q2)

- Home ส่ง Book เล่มที่แตะไปให้ DetailScreen ผ่าน constructor `DetailScreen(book: b)` (`lib/screens/home_screen.dart:36`) และ Detail รับไว้ใน `final Book book;` (`lib/screens/detail_screen.dart:10`)
- DetailScreen ส่ง `true` กลับด้วย `Navigator.pop(context, true)` (`lib/screens/detail_screen.dart:27`) Home เช็ก `done != true` ที่ `home_screen.dart:38` ก่อนตั้งค่าที่บรรทัด 39
- list อยู่ใน State ของ Home ที่เดียว `final List<Book> _shelf = [];` (`lib/screens/home_screen.dart:18`) เพราะ Home เป็นหน้าที่แสดง list และอยู่ตลอด ส่วน AddScreen ถูก pop แล้ว State ก็หายไป ถ้าเก็บ list ไว้ที่นั่นข้อมูลจะหายทุกครั้งที่ปิดหน้า AddScreen จึงแค่ส่ง Book กลับให้ Home เพิ่มเอง
- controller ถูก dispose ใน `dispose()` ของ `_AddScreenState` (`lib/screens/add_screen.dart:22-26`) คือ `_nameCtrl.dispose()` บรรทัด 23 และ `_pageCtrl.dispose()` บรรทัด 24

## การใช้ AI และแหล่งข้อมูล

ใช้ Claude (Claude Code) ช่วยตั้งโปรเจกต์ เขียนโค้ด P1–P6 เขียน widget test และเรียบเรียงคำตอบ ดูแบบจากโค้ด Lab L3 (Form + validator) และ Lab L4 (push/pop + mounted)

หลังได้คำตอบ รัน `flutter analyze` และ `flutter test` ผ่านทั้งหมด ลองแอปบน emulator ตามภาพตัวอย่าง และลองลบ setState จริงในข้อ A2 แล้วใส่กลับ
