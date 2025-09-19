import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flywt/views/flight_screen.dart';

class SplashScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background GIF
          Image.asset(
            "assets/splashbg/plane.gif", // <-- your gif
            fit: BoxFit.cover,
          ),

          // Foreground UI
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // SVG Logo at top
              Padding(
                padding: const EdgeInsets.only(top: 130.0),
                child: SvgPicture.asset(
                  "assets/icons/logo.svg",
                  width: 150, // adjust size
                ),
              ),

              // Bottom content
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "DISCOVER THE WORLD WITH THE BEST FLIGHTS",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        shadows: [
                          Shadow(
                            offset: Offset(1, 1),
                            blurRadius: 3,
                            color: Colors.black54,
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 250,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => FlightScreen()),
                        );
                      },
                      child: const Text(
                        "CONTINUE",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 60),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
