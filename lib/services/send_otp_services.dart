import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class SendOtpServices {
  static const String _baseUrl = 'https://api.wediscount.org/api/v1';

  String lastMessage = '';

  Future<bool> sendOTP(String username, String otp) async {
    try {
      final uri = Uri.parse("$_baseUrl/VerifyContact").replace(
        queryParameters: {
          "userName": username,
          "otp": otp,
        },
      );

      final response = await http.post(
        uri,
        headers: {'Content-Type': 'application/json'},
      );

      print("Status Code: ${response.statusCode}");
      print("Response Body: ${response.body}");

      final data = jsonDecode(response.body);

      lastMessage = data['message'] ?? "Unknown error";

      if (response.statusCode == 200 && data['hasSucceeded'] == true) {
        return true;
      } else {
        return false;
      }
    } on SocketException {
      lastMessage = "No Internet connection";
      return false;
    } on FormatException {
      lastMessage = "Bad response format";
      return false;
    } catch (e) {
      lastMessage = "Unexpected error: $e";
      return false;
    }
  }
}
