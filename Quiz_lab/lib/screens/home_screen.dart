// 67115998 จุฑาภรณ์ ซังเรือง · COE67-332 Quiz W6 บันทึกการอ่าน
import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: เจ้าของ list หนังสือ (เก็บไว้ที่นี่ที่เดียว)
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _shelf = [];

  int get _finishedCount => _shelf.where((b) => b.finished).length;

  // Home → Add: push แล้วรอ Book ที่ AddScreen pop กลับมา (กด Back ได้ null)
  Future<void> _openAdd() async {
    final newBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || newBook == null) return;
    setState(() => _shelf.add(newBook));
  }

  // Home → Detail: ส่ง Book ทาง constructor แล้วรอ true (กด Back ได้ null)
  Future<void> _openDetail(Book b) async {
    final done = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: b)),
    );
    if (!mounted || done != true) return;
    setState(() => b.finished = true);
  }

  Widget _bookRow(Book b) {
    return InkWell(
      onTap: () => _openDetail(b),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            CircleAvatar(child: Text('${b.pages}')),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                b.title,
                style: TextStyle(
                  decoration: b.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(b.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text('อ่านจบ $_finishedCount/${_shelf.length} เล่ม'),
          ),
          Expanded(
            child: _shelf.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
                : ListView(children: [for (final b in _shelf) _bookRow(b)]),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAdd,
        child: const Icon(Icons.add),
      ),
    );
  }
}
