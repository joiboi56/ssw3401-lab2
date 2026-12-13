/// Turns a DateTime into friendly text, e.g. "13 Dec 2026, 3:05 PM".
String formatDate(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12; // 24h -> 12h clock
  final minute = d.minute.toString().padLeft(2, '0'); // 5 -> "05"
  final period = d.hour < 12 ? 'AM' : 'PM';
  return '${d.day} ${months[d.month - 1]} ${d.year}, $hour:$minute $period';
}
