import 'dart:convert';
import 'package:http/http.dart' as http;

class StudentRepository {
  final baseUrl = 'http://172.20.10.4:8000';

  Future<String> addStudent(String name, String age, String password) async {
    final response = await http.post(Uri.parse('$baseUrl/adddata'), body: {
      'name': name,
      'age': age,
      // 'password': password,+-+

    });
    if (response.statusCode == 200) {
      return "Added Successfully";
    }
    return "Failed";
  }

  Future<List> fetchStudents(String search) async {
    final response = await http.post(Uri.parse('$baseUrl/view_data'), body: {
      'search': search
    });
    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      return decoded['data'];
    } else {
      throw Exception('Failed to fetch');
    }
  }
}
