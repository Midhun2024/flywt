import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FlightCard extends StatelessWidget {
  final String logoUrl;
  final String airlineName;
  final String airlineCode;
  final String departureTime;
  final String arrivalTime;
  final String departureCode;
  final String arrivalCode;
  final String price;

  const FlightCard({
    super.key,
    required this.logoUrl,
    required this.airlineName,
    required this.airlineCode,
    required this.departureTime,
    required this.arrivalTime,
    required this.departureCode,
    required this.arrivalCode,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Outbound flight
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: _buildFlightSegment(
              logoUrl: logoUrl,
              airlineName: airlineName,
              departureTime: departureTime,
              arrivalTime: arrivalTime,
              departureCode: departureCode,
              arrivalCode: arrivalCode,
              isOutbound: true,
            ),
          ),
          // Dotted separator
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: List.generate(
                30,
                    (index) => Expanded(
                  child: Container(
                    height: 1,
                    margin: EdgeInsets.only(right: index < 29 ? 3 : 0),
                    color: Colors.grey[300],
                  ),
                ),
              ),
            ),
          ),
          // Return flight
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            child: _buildFlightSegment(
              logoUrl: logoUrl,
              airlineName: airlineName,
              departureTime: departureTime,
              arrivalTime: arrivalTime,
              departureCode: arrivalCode, // Swapped for return
              arrivalCode: departureCode, // Swapped for return
              isOutbound: false,
            ),
          ),
          // Curved dotted separator before bottom section
          Container(
            height: 20,
            child: Stack(
              children: [
                // Main card background continuation
                Container(
                  height: 10,
                  color: Colors.white,
                ),
                // Bottom section background
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 10,
                    color: Colors.grey[50],
                  ),
                ),
                // Left semicircle cut - bigger and more visible
                Positioned(
                  left: -12,
                  top: -2,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8E8E8), // More visible grey
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.grey[200]!,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
                // Right semicircle cut - bigger and more visible
                Positioned(
                  right: -12,
                  top: -2,
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      color: Color(0xFFE8E8E8), // More visible grey
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.grey[200]!,
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
                // Dotted line
                Positioned(
                  top: 9,
                  left: 20,
                  right: 20,
                  child: Row(
                    children: List.generate(
                      25,
                          (index) => Expanded(
                        child: Container(
                          height: 1,
                          margin: EdgeInsets.only(right: index < 24 ? 2 : 0),
                          color: Colors.grey[300],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Bottom section with price
          Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Non Refundable',
                  style: TextStyle(
                    color: Color(0xFFFF6B6B),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  price,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFlightSegment({
    required String logoUrl,
    required String airlineName,
    required String departureTime,
    required String arrivalTime,
    required String departureCode,
    required String arrivalCode,
    required bool isOutbound,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Airline logo - positioned lower to align with flight details
        Container(
          width: 60,
          height: 60,
          margin: const EdgeInsets.only(top: 10), // Push logo down
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey[200]!, width: 0.5),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              logoUrl,
              width: 60,
              height: 60,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey[100],
                child: const Icon(Icons.flight, size: 30, color: Colors.grey),
              ),
            ),
          ),
        ),
        const SizedBox(width: 20), // Increased spacing
        // Flight details
        Expanded(
          child: Column(
            children: [
              // Departure and Arrival labels
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Departure',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Text(
                    'Arrival',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[400],
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Times and airports with flight path
              Row(
                children: [
                  // Departure column
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          departureTime,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          departureCode,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Flight path in the middle - more spacing
                  Expanded(
                    flex: 3,
                    child: Column(
                      children: [
                        // Connection city
                        Text(
                          'RUH',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[400],
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        const SizedBox(height: 4),
                        // Flight line with plane icon at the end (no end point)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Color(0xFFF7931E),
                                shape: BoxShape.circle,
                              ),
                            ),
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 6), // More spacing
                                child: Row(
                                  children: List.generate(
                                    12, // Fewer dots to give more space
                                        (index) => Expanded(
                                      child: Container(
                                        height: 1.5,
                                        margin: EdgeInsets.only(right: index < 11 ? 2 : 0),
                                        color: const Color(0xFF4747478F),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Only plane icon, no end point circle
                            SvgPicture.asset(
                              'assets/icons/flighticon.svg',
                              width: 16,
                              height: 16,
                              colorFilter: const ColorFilter.mode(
                                Color(0xFFF7931E),
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        // Duration
                        Text(
                          '06H:0M',
                          style: TextStyle(
                            fontSize: 10,
                            color: Colors.grey[400],
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Arrival column
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          arrivalTime,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          arrivalCode,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}