# Lab L4 · answers.md

ชื่อ-สกุล: จุฑาภรณ์ ซังเรือง
รหัสนักศึกษา: 67115998
ลิงก์ repo: https://github.com/mxxnt25/coe67-332/tree/lab-04/lab04_navigation

## ตาราง story → หน้าจอ → route

| Story | หน้าจอ | route (ข้อมูลบนลูกศร) |
|---|---|---|
| S1 ดูรายการ task ของฉัน | HomeScreen | หน้าแรกของแอป (`MaterialApp(home: HomeScreen())`) |
| S2 เพิ่ม task | AddScreen | Home → Add: `push` · Add → Home: `pop(Task)` |
| S3 เปิด task แล้วกด done | DetailScreen | Home → Detail: `push(task)` · Detail → Home: `pop(true)` |
| S4 กด back แล้วลิสต์ไม่หาย | (ทุกหน้า) | ปุ่ม back = `pop(null)` ลิสต์ยังอยู่ใน State ของ Home |

Home เป็นศูนย์กลาง ทุกลูกศรเริ่มจาก Home

## Q1 · Story สู่โค้ด
แต่ละหน้าจอและลูกศร ตอบ story ข้อไหน? เลือกลูกศรหนึ่งเส้นบนแผนผัง แล้วชี้บรรทัด push/pop ที่ตรงกันในโค้ดของคุณ

HomeScreen ตอบ S1 (ดูรายการ task) และเป็นจุดเริ่มของทุกลูกศร AddScreen ตอบ S2 DetailScreen ตอบ S3 ส่วน S4 คือปุ่ม back ที่ pop กลับมาแล้วลิสต์ยังอยู่ เพราะลิสต์เก็บไว้ใน State ของ Home

เลือกลูกศร S3 คือ push(task), pop(true) ฝั่ง push อยู่ที่ `home_screen.dart` บรรทัด 30 (`Navigator.push(... DetailScreen(task: t))`) ส่วนฝั่ง pop อยู่ที่ `detail_screen.dart` บรรทัด 33 (`Navigator.pop(context, true)`)

## Q2 · การไหลของข้อมูล
ทำไม Detail รับ Task ทาง constructor และ Home `await` ผลลัพธ์ แทนที่หน้าจออื่นจะแก้ลิสต์ของ Home เอง? ถ้าผู้ใช้กด back ค่าที่ได้คืออะไร และโค้ดคุณรับมืออย่างไร?

ลิสต์เป็นของ Home ที่เดียว หน้าอื่นแค่รับข้อมูลเข้าไปทาง constructor แล้วส่งผลลัพธ์กลับด้วย pop แบบนี้ Add กับ Detail ไม่ต้องรู้จักลิสต์ของ Home เลย และ `setState` ถูกเรียกใน Home ที่เดียว จอเลยวาดใหม่ถูกต้อง

ถ้ากด back ค่าที่ได้คือ `null` โค้ดเช็ก `if (!mounted || task == null) return;` ใน `_openAdd` และ `done != true` ใน `_openDetail` เลยไม่เพิ่มหรือแก้อะไร และไม่ crash

## Q3 · Lifecycle
log ของคุณแสดงลำดับอะไร (วาง log จริง) เพราะอะไร และแอปจริงควรบันทึกอะไรใน `onPause`?

```
I/flutter (15284): Detail: initState
I/flutter (15284): App: paused
I/flutter (15284): Detail: dispose
```

`initState` ขึ้นครั้งเดียวตอน push หน้า Detail พอกดปุ่ม Home แอปไปอยู่เบื้องหลัง `onPause` จึงทำงาน กลับเข้าแอปแล้ว Detail ยังอยู่ ไม่ได้สร้างใหม่ พอกด back หน้าถูก pop ออก `dispose` จึงทำงานเป็นอันสุดท้าย

แอปจริงควรบันทึกข้อมูลที่ยังไม่ได้เซฟใน `onPause` เช่นรายการ task หรือข้อความที่พิมพ์ค้างไว้ เพราะระบบอาจปิดแอปตอนอยู่เบื้องหลังได้ทุกเมื่อ

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | + → พิมพ์ “Lab report” → Enter | แถวใหม่ “Lab report” สถานะ Open | แถว “Lab report” ขึ้นใต้ “Read T4 notes” สถานะ Open |
| Boundary | + → พิมพ์แต่ช่องว่าง → Enter | อยู่หน้า Add ไม่มีอะไรเพิ่ม | ยังอยู่หน้า Add กด back แล้วลิสต์ยังมี 1 แถว |
| Failure | + → กดลูกศร back โดยไม่พิมพ์ | กลับ Home ลิสต์ไม่เปลี่ยน ไม่ crash | กลับ Home ลิสต์เหมือนเดิม ไม่ crash |
| Normal | แตะแถว → Mark done | แถวนั้นแสดง Done | แถว “Read T4 notes” แสดง Done |
| Lifecycle | เปิดแถว → ปุ่ม Home → เปิดแอปอีกครั้ง → back | initState → paused → dispose | Detail: initState → App: paused → Detail: dispose |

`flutter test`: All tests passed! (+7)

## การใช้ AI
ใช้ Claude ช่วยตั้งโปรเจกต์และ git branch, ให้โค้ดตามสไลด์ทีละขั้น, รัน test และช่วยเรียบเรียงคำตอบ
