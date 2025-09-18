import 'package:flutter/foundation.dart';
import '../models/flight_api_response.dart';
import '../repository/flight_repository.dart';

enum FlightState { idle, loading, loaded, error }

class FlightViewModel extends ChangeNotifier {
  final FlightRepository repository;
  FlightViewModel(this.repository);

  FlightState _state = FlightState.idle;
  FlightState get state => _state;

  FlightApiResponse? _data;
  FlightApiResponse? get data => _data;

  String? _error;
  String? get error => _error;

  // --- Filters ---
  Set<String> _selectedAirlines = {}; // store selected airlines
  Map<String, String> _sortOptions = {}; // store last sorting options

  Future<void> loadFlights() async {
    _state = FlightState.loading;
    notifyListeners();

    try {
      _data = await repository.getFlights();
      _selectedAirlines.clear();
      _sortOptions.clear();
      _state = FlightState.loaded;
    } catch (e) {
      _error = e.toString();
      _state = FlightState.error;
    }
    notifyListeners();
  }

  // --- FILTERED LIST (always applied on _data) ---
  List<FlightTrip> get filteredTrips {
    if (_data == null) return [];

    var trips = List<FlightTrip>.from(_data!.data.flightTrips);

    // apply airline filter
    if (_selectedAirlines.isNotEmpty) {
      trips = trips.where((trip) {
        final airline = trip.flightJourneys.first.flightItems.first.flightInfo.englishName;
        return _selectedAirlines.contains(airline);
      }).toList();
    }

    // apply sorting if chosen
    if (_sortOptions.isNotEmpty) {
      trips.sort((a, b) {
        int result = 0;

        if (_sortOptions["airline"] != null) {
          result = _sortOptions["airline"] == "asc"
              ? a.flightJourneys.first.flightItems.first.flightInfo.englishName
              .compareTo(b.flightJourneys.first.flightItems.first.flightInfo.englishName)
              : b.flightJourneys.first.flightItems.first.flightInfo.englishName
              .compareTo(a.flightJourneys.first.flightItems.first.flightInfo.englishName);
          if (result != 0) return result;
        }

        if (_sortOptions["duration"] != null) {
          result = _sortOptions["duration"] == "asc"
              ? _getDurationInMinutes(a).compareTo(_getDurationInMinutes(b))
              : _getDurationInMinutes(b).compareTo(_getDurationInMinutes(a));
          if (result != 0) return result;
        }

        if (_sortOptions["price"] != null) {
          final priceA = double.tryParse(a.fareDetails.total) ?? 0;
          final priceB = double.tryParse(b.fareDetails.total) ?? 0;
          result = _sortOptions["price"] == "asc"
              ? priceA.compareTo(priceB)
              : priceB.compareTo(priceA);
        }

        return result;
      });
    }

    return trips;
  }

  // --- Apply filters ---
  void applyAirlineFilter(Set<String> airlines) {
    _selectedAirlines = airlines;
    notifyListeners();
  }

  void resetFilters() {
    _selectedAirlines.clear();
    notifyListeners();
  }

  // --- Apply sorting ---
  void applySorting(Map<String, String> sortOptions) {
    _sortOptions = sortOptions;
    notifyListeners();
  }

  // --- Helpers ---
  int _getDurationInMinutes(FlightTrip trip) {
    final firstDep = trip.flightJourneys.first.flightItems.first.departure.dateTime;
    final lastArr = trip.flightJourneys.last.flightItems.last.arrival.dateTime;
    return lastArr.difference(firstDep).inMinutes;
  }
}
