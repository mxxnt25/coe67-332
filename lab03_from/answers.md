# Lab L3 · answers.md

ชื่อ-สกุล: จุฑาภรณ์ ซังเรือง
รหัสนักศึกษา: 67115998
ลิงก์ repo: https://github.com/mxxnt25/coe67-332/tree/main/lab03_from

## Q1 · Requirement → โค้ด
เลือก AC หนึ่งข้อจาก AC3–AC5 ชี้บรรทัดใน `validators.dart` ที่ทำให้ผ่าน และบอกว่า test ใด (ชื่อ test หรือแถวในตาราง) ตรวจ AC นั้น ถ้า requirement เปลี่ยนเป็น “รหัส 8 หลักพอดี” ต้องแก้ตรงไหน?

เลือก AC3 อยู่ใน validators.dart บรรทัด 24 (เช็กว่าเป็นตัวเลขล้วน) กับบรรทัด 25 (เช็กว่ายาว 7–10 หลัก) test ที่ตรวจคือ `AC3: 6 and 11 digits are rejected, 7 and 10 are OK` และแถว AC3 ในตาราง

ถ้าเปลี่ยนเป็น 8 หลักพอดี ก็แก้บรรทัด 25 เป็น `text.length != 8` แล้วแก้ test ให้ตรงกัน

## Q2 · Event flow
ไล่ตั้งแต่กด Register จนเห็น SnackBar มีอะไรทำงานตามลำดับ? ทำไม `_count++` ต้องอยู่ใน `setState` แต่การแสดง SnackBar ไม่ต้อง?

กด Register แล้ว `_register()` ทำงาน มันจะ `validate()` ทุกช่องก่อน ถ้ามีช่องผิดก็ขึ้นตัวแดงแล้วหยุด ถ้าถูกหมดก็เพิ่มตัวนับใน `setState` โชว์ SnackBar แล้วล้างทุกช่อง

`_count++` ต้องอยู่ใน `setState` เพราะถ้าไม่บอก Flutter จอก็ไม่วาดใหม่ เลขจะค้างอยู่ที่เดิม ส่วน SnackBar ไม่ต้อง เพราะ `ScaffoldMessenger` จัดการโชว์ให้เองอยู่แล้ว

## Q3 · ลำดับการตรวจและค่าขอบ
ทำไม `validateStudentId` ตรวจ ว่าง → ตัวเลข → ความยาว ตามลำดับนี้? เลือกค่าขอบ 2 ค่าของ Year และ 2 ค่าของ Student ID ที่คุณทดสอบ แล้วบอกว่าทำไมเลือกค่านั้น

เช็กว่าว่างไหมก่อน แล้วค่อยเช็กว่าเป็นตัวเลขไหม แล้วค่อยเช็กความยาว จะได้บอกปัญหาได้ตรงจุด เช่น `66a2345` ยาว 7 ตัวพอดี ถ้าเช็กความยาวก่อนจะผ่านไป ทั้งที่จริงมีตัวอักษรปนอยู่

ค่าขอบที่ลอง
- Year: 0 (ไม่ผ่าน) กับ 8 (ผ่าน)
- Student ID: 661234 หรือ 6 หลัก (ไม่ผ่าน) กับ 6612345 หรือ 7 หลัก (ผ่าน)

เลือกเพราะอยู่ตรงเส้นแบ่งพอดี ถ้าเขียนเงื่อนไขผิดนิดเดียว ค่าพวกนี้จะพังก่อน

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
