import 'dart:convert';

/// Top–level helper functions
FlightApiResponse flightApiResponseFromJson(String str) =>
    FlightApiResponse.fromJson(json.decode(str));

String flightApiResponseToJson(FlightApiResponse data) =>
    json.encode(data.toJson());

/// Root model
class FlightApiResponse {
  final String version;
  final String code;
  final List<String> message;
  final String sessionKey;
  final FlightData data;

  FlightApiResponse({
    required this.version,
    required this.code,
    required this.message,
    required this.sessionKey,
    required this.data,
  });

  factory FlightApiResponse.fromJson(Map<String, dynamic> json) =>
      FlightApiResponse(
        version: json["Version"] ?? '',
        code: json["Code"] ?? '',
        message: List<String>.from(json["Message"] ?? []),
        sessionKey: json["SessionKey"] ?? '',
        data: FlightData.fromJson(json["Data"]),
      );

  Map<String, dynamic> toJson() => {
    "Version": version,
    "Code": code,
    "Message": message,
    "SessionKey": sessionKey,
    "Data": data.toJson(),
  };
}

/// Data section
class FlightData {
  final int resultCount;
  final bool polStatus;
  final String currency;
  final List<String> suppliers;
  final List<FlightTrip> flightTrips;

  FlightData({
    required this.resultCount,
    required this.polStatus,
    required this.currency,
    required this.suppliers,
    required this.flightTrips,
  });

  factory FlightData.fromJson(Map<String, dynamic> json) => FlightData(
    resultCount: json["ResultCount"] ?? 0,
    polStatus: json["PolStatus"] ?? false,
    currency: json["Currency"] ?? '',
    suppliers: List<String>.from(json["Suppliers"] ?? []),
    flightTrips: (json["FlightTrips"] as List<dynamic>? ?? [])
        .map((e) => FlightTrip.fromJson(e))
        .toList(),
  );


  Map<String, dynamic> toJson() => {
    "ResultCount": resultCount,
    "PolStatus": polStatus,
    "Currency": currency,
    "Suppliers": suppliers,
    "FlightTrips": flightTrips.map((e) => e.toJson()).toList(),
  };
}

/// Single Trip
class FlightTrip {
  final String? flightTripKey;
  final FareDetails fareDetails;
  final List<AdditionalFare> additionalFares;
  final List<FlightJourney> flightJourneys;

  FlightTrip({
    this.flightTripKey,
    required this.fareDetails,
    required this.additionalFares,
    required this.flightJourneys,
  });

// FlightTrip
  factory FlightTrip.fromJson(Map<String, dynamic> json) => FlightTrip(
    flightTripKey: json["FlightTripKey"],
    fareDetails: FareDetails.fromJson(json["FareDetails"] ?? {}),
    additionalFares: (json["AdditionalFares"] as List<dynamic>? ?? [])
        .map((e) => AdditionalFare.fromJson(e))
        .toList(),
    flightJourneys: (json["FlightJourneys"] as List<dynamic>? ?? [])
        .map((e) => FlightJourney.fromJson(e))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    "FlightTripKey": flightTripKey,
    "FareDetails": fareDetails.toJson(),
    "AdditionalFares": additionalFares.map((e) => e.toJson()).toList(),
    "FlightJourneys": flightJourneys.map((e) => e.toJson()).toList(),
  };
}

/// Fare Details
class FareDetails {
  final String currency;
  final String baseFare;
  final String tax;
  final String total;

  FareDetails({
    required this.currency,
    required this.baseFare,
    required this.tax,
    required this.total,
  });

  factory FareDetails.fromJson(Map<String, dynamic> json) => FareDetails(
    currency: json["Currency"] ?? '',
    baseFare: json["BaseFare"] ?? '',
    tax: json["Tax"] ?? '',
    total: json["Total"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "Currency": currency,
    "BaseFare": baseFare,
    "Tax": tax,
    "Total": total,
  };
}

/// Extra Fare Types
class AdditionalFare {
  final String fareKey;
  final int fareType;
  final bool isRefundable;
  final FareDetails fareDetails;

  AdditionalFare({
    required this.fareKey,
    required this.fareType,
    required this.isRefundable,
    required this.fareDetails,
  });

  factory AdditionalFare.fromJson(Map<String, dynamic> json) => AdditionalFare(
    fareKey: json["FareKey"] ?? '',
    fareType: json["FareType"] ?? 0,
    isRefundable: json["IsRefundable"] ?? false,
    fareDetails: FareDetails.fromJson(json["FareDetails"]),
  );

  Map<String, dynamic> toJson() => {
    "FareKey": fareKey,
    "FareType": fareType,
    "IsRefundable": isRefundable,
    "FareDetails": fareDetails.toJson(),
  };
}

/// Journey with segments
class FlightJourney {
  final String journeyID;
  final String journeyIdentifier;
  final int totalStops;
  final List<FlightItem> flightItems;

  FlightJourney({
    required this.journeyID,
    required this.journeyIdentifier,
    required this.totalStops,
    required this.flightItems,
  });

// FlightJourney
  factory FlightJourney.fromJson(Map<String, dynamic> json) => FlightJourney(
    journeyID: json["JourneyID"] ?? '',
    journeyIdentifier: json["JourneyIdentifier"] ?? '',
    totalStops: json["TotalStops"] ?? 0,
    flightItems: (json["FlightItems"] as List<dynamic>? ?? [])
        .map((e) => FlightItem.fromJson(e))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    "JourneyID": journeyID,
    "JourneyIdentifier": journeyIdentifier,
    "TotalStops": totalStops,
    "FlightItems": flightItems.map((e) => e.toJson()).toList(),
  };
}

/// Flight Segment
class FlightItem {
  final String legID;
  final Airport departure;
  final Airport arrival;
  final FlightInfo flightInfo;

  FlightItem({
    required this.legID,
    required this.departure,
    required this.arrival,
    required this.flightInfo,
  });

  factory FlightItem.fromJson(Map<String, dynamic> json) => FlightItem(
    legID: json["LegID"] ?? '',
    departure: Airport.fromJson(json["Departure"]),
    arrival: Airport.fromJson(json["Arrival"]),
    flightInfo: FlightInfo.fromJson(json["FlightInfo"]),
  );

  Map<String, dynamic> toJson() => {
    "LegID": legID,
    "Departure": departure.toJson(),
    "Arrival": arrival.toJson(),
    "FlightInfo": flightInfo.toJson(),
  };
}

/// Airline details
class FlightInfo {
  final String code;
  final Map<String, dynamic> name;

  FlightInfo({
    required this.code,
    required this.name,
  });

  factory FlightInfo.fromJson(Map<String, dynamic> json) => FlightInfo(
    code: json["Code"] ?? '',
    name: json["Name"] ?? {},
  );

  Map<String, dynamic> toJson() => {
    "Code": code,
    "Name": name,
  };

  String get englishName => name["en"] ?? '';
}

/// Airport / City details
class Airport {
  final String airportCode;
  final DateTime dateTime;
  final String terminal;

  Airport({
    required this.airportCode,
    required this.dateTime,
    required this.terminal,
  });

  factory Airport.fromJson(Map<String, dynamic> json) => Airport(
    airportCode: json["AirportCode"] ?? '',
    dateTime: DateTime.parse(json["DateTime"]),
    terminal: json["Terminal"] ?? '',
  );

  Map<String, dynamic> toJson() => {
    "AirportCode": airportCode,
    "DateTime": dateTime.toIso8601String(),
    "Terminal": terminal,
  };
}
