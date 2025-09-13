import 'package:intl/intl.dart';

String formatRupiah(num number) {
  final formatter =
      NumberFormat.currency(locale: 'id_ID', symbol: '', decimalDigits: 0);
  return formatter.format(number);
}

String getLabel(DateTime date) {
  final now = DateTime.now();
  final todayStr = DateFormat('yyyy-MM-dd').format(now);
  final yesterdayStr =
      DateFormat('yyyy-MM-dd').format(now.subtract(const Duration(days: 1)));
  final dateStr = DateFormat('yyyy-MM-dd').format(date);

  if (dateStr == todayStr) return 'Hari ini';
  if (dateStr == yesterdayStr) return 'Kemarin';
  return DateFormat('d MMMM yyyy', 'id_ID').format(date);
}

String splitTitle(String title) {
  final words = title.split(' ');
  if (words.length > 1) {
    return '${words.first}\n${words.sublist(1).join(' ')}';
  }
  return title;
}
