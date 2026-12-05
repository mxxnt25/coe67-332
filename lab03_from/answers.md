# Lab L3 · answers.md

ชื่อ-สกุล: จุฑาภรณ์ ซังเรือง
รหัสนักศึกษา: 67115998
ลิงก์ repo: https://github.com/mxxnt25/coe67-332

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?

เลือก AC3 (รหัสนักศึกษา) โค้ดอยู่ใน `validators.dart`
- บรรทัด 24 `if (!_digits.hasMatch(text)) return 'Digits only';` ใช้กันกรณีมีตัวอักษรปน
- บรรทัด 25 `if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';` ใช้กันกรณีความยาวไม่ถึงหรือเกิน

test ที่ตรวจข้อนี้มี 3 ตัว
- `AC3: student ID with a letter is Digits only`
- `AC3: 6 and 11 digits are rejected, 7 and 10 are OK`
- `AC3: student ID errors` (ใน register_page_test)

และตรงกับแถว AC3 ทั้งสองแถวในตาราง

ถ้าเปลี่ยนเป็น 8 หลักพอดี ให้แก้บรรทัด 25 เป็น `if (text.length != 8) return 'Must be 8 digits';` แล้วแก้ test ให้ตรงด้วย เช่น 7 กับ 9 หลักต้องไม่ผ่าน 8 หลักต้องผ่าน

## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?

ลำดับการทำงาน
1. กด Register แล้ว `onPressed` จะเรียก `_register()`
2. `_formKey.currentState!.validate()` ไล่เรียก validator ของทุกช่อง ถ้ามีช่องไหนผิดจะขึ้นข้อความแดงแล้วหยุดตรงนี้
3. ถ้าถูกหมด จะอ่านชื่อกับรหัสแล้ว `trim()`
4. `setState(() => _count++)` เพิ่มตัวนับ แล้วให้ Flutter วาดหน้าใหม่
5. `ScaffoldMessenger` โชว์ SnackBar "Registered: ชื่อ (รหัส)"
6. ล้างข้อความทุกช่อง

`_count` เป็นข้อมูลของหน้านี้เอง ถ้าเพิ่มค่าเฉยๆ ไม่ผ่าน `setState` ตัวเลขข้างในจะเปลี่ยน แต่จอยังโชว์เลขเดิม เพราะ Flutter ไม่รู้ว่าต้องวาดใหม่ ส่วน SnackBar ไม่ได้เป็นข้อมูลของหน้า `ScaffoldMessenger` จัดการโชว์และซ่อนเองอยู่แล้ว เลยไม่ต้องใช้ `setState`

## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น

ตรวจจากปัญหาใหญ่ไปเล็ก จะได้บอกผู้ใช้ตรงจุด
- ถ้าช่องว่าง ก็บอกว่า Required ไปเลย
- ถ้ามีตัวอักษรปน ต้องบอก Digits only ก่อน เพราะเรื่องความยาวยังไม่สำคัญตอนนั้น เช่น `66a2345` ยาว 7 ตัวพอดี ถ้าเช็กความยาวก่อนจะผ่านไปแล้วบอกผิดเรื่อง

ค่าขอบที่เลือก
- Year: **0** (ต่ำกว่าขั้นต่ำ 1 ไปหนึ่ง ต้องไม่ผ่าน) และ **8** (ค่าสูงสุดที่ยังผ่าน)
- Student ID: **661234** (6 หลัก สั้นกว่าขั้นต่ำไปหนึ่ง ต้องไม่ผ่าน) และ **6612345** (7 หลักพอดี ต้องผ่าน)

เลือกค่าพวกนี้เพราะอยู่ตรงเส้นแบ่งพอดี ถ้าเขียน `<` กับ `<=` สลับกัน ค่าตรงขอบจะเป็นตัวที่ผิดก่อน

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| AC1 | ทุกช่องว่าง กด Register | “Required” 4 ช่อง ไม่มี SnackBar | Required 4 ช่อง ไม่มี SnackBar |
| AC2 | Name “  Nok  ” ช่องอื่นถูก | SnackBar “Registered: Nok (6612345)” | SnackBar “Registered: Nok (6612345)” ชื่อถูกตัดช่องว่างแล้ว |
| AC3 | Student ID “66a2345” | “Digits only” | Digits only |
| AC3 | Student ID “661234” (6 หลัก) | “Must be 7–10 digits” | Must be 7–10 digits |
| AC4 | Email “nok@mail” | “Invalid email” | Invalid email |
| AC5 | Year 0 แล้ว 9 | “Must be 1–8” ทั้งสองค่า | Must be 1–8 ทั้งสองค่า |
| AC5 | Year 1 แล้ว 8 | ผ่าน ไม่มี error | ผ่าน ไม่มี error |
| AC6 | กรอกถูกทุกช่อง กด Register | SnackBar ช่องว่างหมด “Registered: 1” | SnackBar “Registered: Juthaphon (67115998)” ช่องว่างหมด “Registered: 1” (ภาพ S2) |

`flutter test`: All tests passed! (+13)

## การใช้ AI
ใช้ Claude ช่วยตั้งโปรเจกต์และ git, แก้ build Android, ให้โค้ดตามสไลด์ทีละขั้น, รัน test และช่วยเรียบเรียงคำตอบ
