import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String base = 'https://jsonplaceholder.typicode.com';

class GetExamplePage extends StatelessWidget {
  const GetExamplePage({super.key});


  Future<List<dynamic>> getUsers() async {
    final res = await http
        .get(Uri.parse('$base/users'))
        .timeout(const Duration(seconds: 10));
        
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as List<dynamic>; 
    }
    
    throw Exception('โหลดผู้ใช้ไม่สำเร็จ (${res.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ตัวอย่าง 1: GET รายการผู้ใช้')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              final users = await getUsers();
              print('ดึงข้อมูลสำเร็จ! พบผู้ใช้จำนวน ${users.length} คน');
              print('ตัวอย่างชื่อผู้ใช้คนแรก: ${users[0]['name']}');
            } catch (e) {
              print('เกิดข้อผิดพลาด: $e');
            }
          },
          child: const Text('ทดสอบดึงข้อมูล (GET)'),
        ),
      ),
    );
  }
}