import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api';

  static Future<Map> login(String email) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login'),
      body: {'email': email},
    );
    return json.decode(res.body);
  }

  static Future<Map> register(String email, String name) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register'),
      body: {'email': email, 'name': name},
    );
    return json.decode(res.body);
  }

  static Future<Map> updateUser(int id, String name, String email) async {
    final res = await http.put(
      Uri.parse('$baseUrl/user/$id'),
      body: {'name': name, 'email': email},
    );
    return json.decode(res.body);
  }

  static Future<List> getScores(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/scores/$userId'));
    return json.decode(res.body);
  }

  static Future<List> getPhases() async {
    final res = await http.get(Uri.parse('$baseUrl/phases'));
    return json.decode(res.body);
  }

  static Future<List> getThemes() async {
    final res = await http.get(Uri.parse('$baseUrl/themes'));
    return json.decode(res.body);
  }

  static Future<List> getQuestions() async {
    final res = await http.get(Uri.parse('$baseUrl/questions'));
    return json.decode(res.body);
  }

  static Future<void> submitAnswer(
    int userId,
    int questionId,
    int optionId,
  ) async {
    await http.post(
      Uri.parse('$baseUrl/answers'),
      body: {
        'user_id': userId.toString(),
        'question_id': questionId.toString(),
        'option_id': optionId.toString(),
      },
    );
  }
}
