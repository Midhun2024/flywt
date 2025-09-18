import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/flight_api_response.dart';

class ApiService {
  final String baseUrl;
  ApiService(this.baseUrl);

  Future<FlightApiResponse> fetchFlights() async {
    final res = await http.get(Uri.parse(baseUrl));
    print('Status: ${res.statusCode}');
    print('Body snippet: ${res.body.substring(0, 300)}');
    if (res.statusCode == 200) {
      return flightApiResponseFromJson(res.body);
    } else {
      throw Exception('Failed to load flights');
    }
  }
}
