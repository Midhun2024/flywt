
import 'package:intl/intl.dart';

/// Convert a DateTime to 24-hour time like "21:30"
String formatFlightTime(DateTime dt) {
  return DateFormat('HH:mm').format(dt);
}
