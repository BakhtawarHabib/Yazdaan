import 'package:intl/intl.dart';

String convertTo12HourFormat(String time24) {
  try {
    final DateFormat dateFormat24 = DateFormat.Hm(); // 24-hour format
    final DateFormat dateFormat12 = DateFormat.jm(); // 12-hour format
    final DateTime dateTime = dateFormat24.parse(time24);
    return dateFormat12.format(dateTime);
  } catch (e) {
    return "Invalid time format";
  }
}
