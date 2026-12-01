import 'package:intl/intl.dart';

class DateFormatter {
  DateFormatter._();

  static String chatTime(DateTime dt) {
    final now = DateTime.now();
    if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
      return DateFormat('h:mm a').format(dt);
    }
    return DateFormat('dd/MM/yy').format(dt);
  }

  static String lastSeen(DateTime dt) {
    return 'Last seen ${DateFormat('MMM d, h:mm a').format(dt)}';
  }
}
