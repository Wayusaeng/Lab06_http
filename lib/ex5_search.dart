import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String base = 'https://jsonplaceholder.typicode.com';

class SearchExamplePage extends StatelessWidget {
  const SearchExamplePage({super.key});
  Future<List<dynamic>> search(String q, {int limit = 5}) async {
    final uri = Uri.parse('$base/posts').replace(
      queryParameters: {
        'q': q,
        '_limit': '$limit', 
      },
    );
    
    final res = await http.get(uri);
    
    if (res.statusCode == 200) {
      return jsonDecode(res.body) as List<dynamic>;
    }
    
    throw Exception('ค้นหาไม่สำเร็จ (${res.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ตัวอย่าง 5: ค้นหาด้วย Query')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            try {
              debugPrint('กำลังค้นหาโพสต์...');
              final results = await search('sunt', limit: 3);
              
              debugPrint('ค้นหาสำเร็จ! พบ ${results.length} รายการ');
              for (var i = 0; i < results.length; i++) {
                debugPrint('รายการที่ ${i+1}: ${results[i]['title']}');
              }
            } catch (e) {
              debugPrint('เกิดข้อผิดพลาด: $e');
            }
          },
          child: const Text('ทดสอบระบบค้นหา (GET + Query)'),
        ),
      ),
    );
  }
}