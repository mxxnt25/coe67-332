// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() => runApp(const ReadingLogApp());

class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reading log',
      theme: ThemeData(colorSchemeSeed: Colors.teal),
      home: const HomeScreen(),
    );
  }
}
