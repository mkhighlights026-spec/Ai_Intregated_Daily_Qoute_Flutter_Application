import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<Map<String, String>> getQuote() async {
    final url = Uri.parse("https://zenquotes.io/api/random");

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return {
        "quote": data[0]["q"],
        "author": data[0]["a"],
      };
    } else {
      return {
        "quote": "Failed to load quote",
        "author": "System",
      };
    }
  }
}
