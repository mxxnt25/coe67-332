// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// Add: ฟอร์ม 2 ช่อง กดบันทึกแล้ว pop Book กลับไปให้ Home
/// หน้านี้ไม่แตะ list ของ Home เลย แค่ส่งผลลัพธ์กลับ
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _bookForm = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _pageCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _pageCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_bookForm.currentState!.validate()) return; // มีช่องผิด อยู่หน้านี้ต่อ
    final book = Book(_nameCtrl.text.trim(), int.parse(_pageCtrl.text.trim()));
    Navigator.pop(context, book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Form(
        key: _bookForm,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(limitsText(), style: Theme.of(context).textTheme.bodySmall),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
              validator: validateTitle,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _pageCtrl,
              decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
              keyboardType: TextInputType.number,
              validator: validatePages,
            ),
            const SizedBox(height: 24),
            FilledButton(onPressed: _save, child: const Text('บันทึก')),
          ],
        ),
      ),
    );
  }
}
