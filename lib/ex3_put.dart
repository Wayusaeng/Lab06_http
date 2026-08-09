import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String base = 'https://jsonplaceholder.typicode.com';

class PutExamplePage extends StatelessWidget {
  const PutExamplePage({super.key});
  
  Future<bool> updateUser(int id, String name) async {
    final res = await http.put(
      Uri.parse('$base/users/$id'), 
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'id': id, 'name': name}),
    );
    
    if (res.statusCode == 200) {
      return true; 
    }
    
    throw Exception('แก้ไขไม่สำเร็จ (${res.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ตัวอย่าง 3: PUT แก้ไขข้อมูล')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              debugPrint('กำลังส่งคำขอแก้ไขข้อมูล...');
              final success = await updateUser(1, 'Wayu Saengthianngam');
              
              if (success) {
                debugPrint('อัปเดตข้อมูลสำเร็จเรียบร้อย!');
              }
            } catch (e) {
              debugPrint('เกิดข้อผิดพลาด: $e');
            }
          },
          child: const Text('ทดสอบแก้ไขข้อมูล (PUT)'),
        ),
      ),
    );
  }
}