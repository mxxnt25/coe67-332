// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'config.dart';

/// ชื่อหนังสือ: ต้องมี และยาวอย่างน้อย minTitle ตัวอักษรหลังตัดช่องว่างหน้าหลัง
String? validateTitle(String? v) {
  final name = (v ?? '').trim();
  if (name.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
  if (name.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  return null;
}

/// จำนวนหน้า: จำนวนเต็มตั้งแต่ 1 ถึง maxPages
String? validatePages(String? v) {
  final raw = (v ?? '').trim();
  if (raw.isEmpty) return 'กรุณากรอกจำนวนหน้า';
  final pageCount = int.tryParse(raw);
  if (pageCount == null) return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  if (pageCount < 1 || pageCount > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

/// ข้อความบอกเงื่อนไข แสดงใต้หัวฟอร์มในหน้าเพิ่มหนังสือ
String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
