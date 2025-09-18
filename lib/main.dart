import 'package:flutter/material.dart';
import 'package:flywt/views/splashScreen.dart';
import 'package:provider/provider.dart';

import 'services/api_service.dart';
import 'repository/flight_repository.dart';
import 'viewmodels/flight_view_model.dart';
import 'views/flight_screen.dart';

void main() {
  final api = ApiService('http://103.214.233.90/result.json');
  final repo = FlightRepository(api);
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final FlightRepository repo;
  const MyApp({super.key, required this.repo});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => FlightViewModel(repo)..loadFlights(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flight App',
        theme: ThemeData(useMaterial3: true),
        home:  SplashScreen(),
      ),
    );
  }
}
