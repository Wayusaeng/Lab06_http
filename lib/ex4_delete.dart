import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String base = 'https://jsonplaceholder.typicode.com';

class DeleteExamplePage extends StatefulWidget {
  const DeleteExamplePage({super.key});

  @override
  State<DeleteExamplePage> createState() => _DeleteExamplePageState();
}

class _DeleteExamplePageState extends State<DeleteExamplePage> {
  Future<void> confirmDelete(BuildContext context, int id) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ยืนยันการลบ?'),
        content: Text('คุณต้องการลบผู้ใช้ ID: $id ใช่หรือไม่?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false), 
            child: const Text('ยกเลิก'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true), 
            child: const Text('ลบ', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (ok != true) return;
    final res = await http.delete(Uri.parse('$base/users/$id'));

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(res.statusCode == 200 ? 'ลบสำเร็จ' : 'ลบไม่สำเร็จ'),
          backgroundColor: res.statusCode == 200 ? Colors.green : Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ตัวอย่าง 4: DELETE พร้อมยืนยัน')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade100),
          onPressed: () {
            confirmDelete(context, 1);
          },
          child: const Text('ทดสอบลบข้อมูล (DELETE)'),
        ),
      ),
    );
  }
}