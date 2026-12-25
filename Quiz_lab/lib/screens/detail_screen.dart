// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'package:flutter/material.dart';

import '../models/book.dart';

/// Detail: รับ Book ทาง constructor · ปุ่ม "อ่านจบแล้ว" pop true กลับไปให้ Home
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('${book.pages} หน้า'),
            Text(book.finished ? 'สถานะ: อ่านจบแล้ว' : 'สถานะ: กำลังอ่าน'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
