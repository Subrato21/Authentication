import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:hive_flutter/hive_flutter.dart'; //  CHANGED: Import Hive

class LoginServices {
  static const String _baseUrl = 'https://api.wediscount.org/api/v1';
  String lastMessage = '';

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
    lastMessage = data['message'] ?? "'Don't know the reason";

    if (response.statusCode == 200 && data['isSuccessful'] == true) {
      //  CHANGED: Save accessToken in Hive
      var box = Hive.box('authBox');
      box.put('accessToken', data['accessToken']);
      return true;
    } else {
      return false;
    }
  }

  //  CHANGED: Logout method
  Future<void> logout() async {
    var box = Hive.box('authBox');
    await box.delete('accessToken'); // remove token on logout
  }
}
