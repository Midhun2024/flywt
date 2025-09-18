import '../models/flight_api_response.dart';
import '../services/api_service.dart';
import '../services/db_service.dart';

class FlightRepository {
  final ApiService apiService;
  final DBService dbService = DBService();

  FlightRepository(this.apiService);

  Future<FlightApiResponse> getFlights() async {
    // 1. Check local DB
    final cached = await dbService.getFlightJson();
    if (cached != null) {
      return flightApiResponseFromJson(cached);
    }

    // 2. Else fetch from API and store
    final response = await apiService.fetchFlights();
    await dbService.insertFlightJson(flightApiResponseToJson(response));
    return response;
  }
}
