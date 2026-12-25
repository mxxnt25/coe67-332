// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/screens/add_screen.dart';
import 'package:quiz_w6_reading_log/validators.dart';

Future<void> addBook(WidgetTester t, String name, String pages) async {
  await t.tap(find.byIcon(Icons.add));
  await t.pumpAndSettle();
  await t.enterText(find.byType(TextFormField).at(0), name);
  await t.enterText(find.byType(TextFormField).at(1), pages);
  await t.tap(find.text('บันทึก'));
  await t.pumpAndSettle();
}

void main() {
  testWidgets('AppBar shows the student ID', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.textContaining(studentId), findsOneWidget);
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
  });

  test('limits for 67115998', () {
    expect(minTitle, 5);
    expect(maxPages, 700);
  });

  test('validateTitle edges', () {
    expect(validateTitle(''), isNotNull);
    expect(validateTitle('abcd'), isNotNull); // minTitle - 1
    expect(validateTitle('  abcde  '), isNull); // minTitle with spaces
  });

  test('validatePages edges', () {
    expect(validatePages(''), isNotNull);
    expect(validatePages('abc'), isNotNull);
    expect(validatePages('0'), isNotNull);
    expect(validatePages('1'), isNull);
    expect(validatePages('700'), isNull);
    expect(validatePages('701'), isNotNull);
  });

  testWidgets('invalid form stays on Add and shows both errors', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'ab', '900');
    expect(find.byType(AddScreen), findsOneWidget);
    expect(find.text('ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–700'), findsOneWidget);
  });

  testWidgets('back from Add adds nothing', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await t.tap(find.byIcon(Icons.add));
    await t.pumpAndSettle();
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
  });

  testWidgets('add, long title, mark finished', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    await addBook(t, 'Clean Code', '464');
    await addBook(t, 'ก' * 80, '120');
    expect(t.takeException(), isNull); // no overflow
    expect(find.text('อ่านจบ 0/2 เล่ม'), findsOneWidget);

    await t.tap(find.text('Clean Code'));
    await t.pumpAndSettle();
    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 1/2 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);

    // back from Detail does not finish the book
    await t.tap(find.text('ก' * 80));
    await t.pumpAndSettle();
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 1/2 เล่ม'), findsOneWidget);
  });
}
