import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginServices {
  static const String _baseUrl = 'https://api.wediscount.org/api/v1';

  String lastMessage = ''; // stores api last message

  Future<bool> login(String username, String password) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/Login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'userName': username,
        'password': password,
      }),
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    final data = jsonDecode(response.body);

    lastMessage = data['message'] ??
        "'Don't know the reason"; //save the exact error message

    if (response.statusCode == 200 && data['isSuccessful'] == true) {
      return true;
    } else {
      return false;
    }
  }
}
