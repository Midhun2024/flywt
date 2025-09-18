import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/flight_api_response.dart'; // import your model

class FlightAppBar extends StatelessWidget implements PreferredSizeWidget {
  final FlightTrip trip;
  final VoidCallback? onEdit;

  const FlightAppBar({
    super.key,
    required this.trip,
    this.onEdit,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    // take first departure
    final fromCode = trip.flightJourneys.first.flightItems.first.departure.airportCode;

    // take last arrival
    final toCode = trip.flightJourneys.first.flightItems.last.arrival.airportCode;

    return AppBar(
      backgroundColor: const Color(0xff0c5fa7),
      elevation: 0,
      leading: const Icon(Icons.arrow_back, color: Colors.white),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            fromCode,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                ...List.generate(
                  6,
                      (index) => Container(
                    width: 3,
                    height: 1,
                    margin: const EdgeInsets.only(right: 2),
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 4),
                SvgPicture.asset(
                  'assets/icons/flighticon.svg',
                  width: 18,
                  height: 18,
                  color: Colors.white,
                ),
                const SizedBox(width: 4),
                ...List.generate(
                  6,
                      (index) => Container(
                    width: 3,
                    height: 1,
                    margin: const EdgeInsets.only(left: 2),
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Text(
            toCode,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: SvgPicture.asset(
            'assets/icons/edit.svg',
            width: 20,
            height: 20,
            color: Colors.white,
          ),
          onPressed: onEdit,
        ),
      ],

    );
  }

}
