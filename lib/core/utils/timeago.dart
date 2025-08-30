import 'package:timeago/timeago.dart' as timeago;
import 'package:intl/intl.dart';

class EnNumericMessages implements timeago.LookupMessages {
  @override
  String prefixAgo() => '';
  @override
  String prefixFromNow() => '';
  @override
  String suffixAgo() => '';
  @override
  String suffixFromNow() => 'from now';
  @override
  String lessThanOneMinute(int seconds) => 'just now';
  @override
  String aboutAMinute(int minutes) => '1 minute ago';
  @override
  String minutes(int minutes) => '$minutes minutes ago';
  @override
  String aboutAnHour(int minutes) => '1 hour ago';
  @override
  String hours(int hours) => '$hours hours ago';
  @override
  String aDay(int hours) => '1 day ago';
  @override
  String days(int days) => '$days days ago';
  @override
  String aboutAMonth(int days) => '1 month ago';
  @override
  String months(int months) => '$months months ago';
  @override
  String aboutAYear(int year) => '1 year ago';
  @override
  String years(int years) => '$years years ago';
  @override
  String wordSeparator() => ' ';
}

String formatMessageTime(DateTime messageTime) {
  final now = DateTime.now();
  final difference = now.difference(messageTime);

  if (difference.inDays > 2) {
    return DateFormat('dd/MM/yy').format(messageTime);
  } else {
    return timeago.format(messageTime, locale: 'en_numeric');
  }
}

// String getFormattedDateSeparator(DateTime date) {
//   final now = DateTime.now();
//   final today = DateTime(now.year, now.month, now.day);
//   final yesterday = today.subtract(Duration(days: 1));

//   if (date == today) return 'Today';
//   if (date == yesterday) return 'Yesterday';
//   return DateFormat('dd/MM/yy').format(date);
// }

// bool isSameDay(DateTime a, DateTime b) {
//   return a.year == b.year && a.month == b.month && a.day == b.day;
// }

String getFormattedDateSeparator(DateTime date) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final yesterday = today.subtract(const Duration(days: 1));

  final compareDate = DateTime(date.year, date.month, date.day);

  if (compareDate == today) {
    return 'Today';
  } else if (compareDate == yesterday) {
    return 'Yesterday';
  } else {
    return DateFormat('dd MMM yyyy').format(date); 
  }
}
bool isSameDay(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}
