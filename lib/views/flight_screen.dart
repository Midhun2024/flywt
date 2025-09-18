import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../viewmodels/flight_view_model.dart';
import 'package:flywt/utils/url_helpers.dart';
import 'package:flywt/utils/time_formatter.dart';
import 'sort_sheet.dart';
import 'filter_sheet.dart';
import 'flight_app_bar.dart';
import 'flight_card.dart';

class FlightScreen extends StatelessWidget {
  const FlightScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FlightViewModel>();

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fa),
      body: Builder(
        builder: (_) {
          if (vm.state == FlightState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (vm.state == FlightState.error) {
            return Center(child: Text('Error: ${vm.error}'));
          }

          final trips = vm.filteredTrips;
          if (trips.isEmpty) {
            return const Center(child: Text('No flights found.'));
          }

          final firstTrip = trips.first;

          return Scaffold(
            backgroundColor: const Color(0xfff5f7fa),
            appBar: FlightAppBar(
              trip: firstTrip, // ✅ now trips is defined
              onEdit: () {
                // handle edit button
              },
            ),
            body: Stack(
              children: [
                Column(
                  children: [
                    // ✅ Dynamic Header Section
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: const BoxDecoration(
                        color: Color(0xff0c5fa7),
                      ),
                      child: Builder(
                        builder: (context) {
                          final resultCount =
                              vm.data?.data.resultCount ?? trips.length;

                          // departure date from first flight
                          String dateText = "";
                          if (trips.isNotEmpty) {
                            final depDate = trips.first.flightJourneys.first
                                .flightItems.first.departure.dateTime;
                            dateText =
                            "${depDate.day} ${_monthName(depDate.month)}";
                          }

                          // TODO: Replace with traveller count from your search form
                          const travellers = 2;

                          return Text(
                            "$dateText  |  $travellers Travellers  |  $resultCount Flights",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                            ),
                            textAlign: TextAlign.center,
                          );
                        },
                      ),
                    ),

                    // ✅ Flight List
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100), // Added bottom padding for floating buttons
                        itemCount: trips.length,
                        itemBuilder: (context, index) {
                          final trip = trips[index];
                          final item = trip.flightJourneys.first.flightItems.first;

                          final airlineName = item.flightInfo.englishName;
                          final airlineCode = item.flightInfo.code;
                          final logoUrl = airlineLogoUrl(airlineCode);

                          final depTime = formatFlightTime(item.departure.dateTime);
                          final arrTime = formatFlightTime(item.arrival.dateTime);

                          return Column(
                            children: [
                              FlightCard(
                                logoUrl: logoUrl,
                                airlineName: airlineName,
                                airlineCode: airlineCode,
                                departureTime: depTime,
                                arrivalTime: arrTime,
                                departureCode: item.departure.airportCode,
                                arrivalCode: item.arrival.airportCode,
                                price: '${trip.fareDetails.total} ${trip.fareDetails.currency}',
                              ),
                              const SizedBox(height: 16),
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),

                // ✅ Floating Bottom Buttons
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: _buildFloatingBottomButtons(context, vm),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFloatingBottomButtons(BuildContext context, FlightViewModel vm) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: SafeArea(
        child: Center(
          child: Container(
            decoration: BoxDecoration(
              color: const Color(0xfff7931e),
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Sort Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          bottomLeft: Radius.circular(8),
                        ),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      'assets/icons/sort.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                    label: const Text(
                      'Sort',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () async {
                      final result =
                      await showModalBottomSheet<Map<String, String>>(
                        context: context,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.vertical(top: Radius.circular(16)),
                        ),
                        builder: (_) => const SortSheet(),
                      );

                      if (result != null && context.mounted) {
                        context.read<FlightViewModel>().applySorting(result);
                      }
                    },
                  ),

                  // White divider line
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    width: 2,
                    color: Colors.white.withOpacity(0.4),
                  ),

                  // Filter Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(8),
                          bottomRight: Radius.circular(8),
                        ),
                      ),
                    ),
                    icon: SvgPicture.asset(
                      'assets/icons/filtter.svg',
                      width: 18,
                      height: 18,
                      colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                    ),
                    label: const Text(
                      'Filter',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    onPressed: () async {
                      final result = await showModalBottomSheet<Set<String>>(
                        context: context,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.vertical(top: Radius.circular(16)),
                        ),
                        builder: (_) => FilterSheet(
                          airlines: vm.filteredTrips
                              .map((t) => t.flightJourneys
                              .first.flightItems.first.flightInfo.englishName)
                              .toSet()
                              .toList(),
                        ),
                      );

                      if (result != null && context.mounted) {
                        context
                            .read<FlightViewModel>()
                            .applyAirlineFilter(result);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper to display month names
String _monthName(int month) {
  const months = [
    "Jan", "Feb", "Mar", "Apr", "May", "Jun",
    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
  ];
  return months[month - 1];
}