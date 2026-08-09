import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String base = 'https://jsonplaceholder.typicode.com';

class PostExamplePage extends StatelessWidget {
  const PostExamplePage({super.key});

  Future<Map<String, dynamic>> addUser(String name, String email) async {
    final res = await http.post(
      Uri.parse('$base/users'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email}),
    );
    
    if (res.statusCode == 201) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    }
    
    throw Exception('สร้างไม่สำเร็จ (${res.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ตัวอย่าง 2: POST สร้างผู้ใช้')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final newUser = await addUser('Wayu Cyclone', 'wayucyclone@example.com');
              print('สร้างผู้ใช้สำเร็จ!');
              print('เซิร์ฟเวอร์ตอบกลับ ID ใหม่คือ: ${newUser['id']}');
            } catch (e) {
              print('เกิดข้อผิดพลาด: $e');
            }
          },
          child: const Text('ทดสอบส่งข้อมูล (POST)'),
        ),
      ),
    );
  }
}