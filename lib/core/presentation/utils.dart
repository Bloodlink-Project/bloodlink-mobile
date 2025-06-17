import 'package:intl/intl.dart';

int calculateAge(DateTime? birthDate) {
  if (birthDate == null) return 0;

  final today = DateTime.now();
  int age = today.year - birthDate.year;

  // Adjust age if the birthday hasn't occurred yet this year
  if (today.month < birthDate.month ||
      (today.month == birthDate.month && today.day < birthDate.day)) {
    age--;
  }

  return age;
}

String formatDate(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}

String formatDateTime(DateTime dateTime) {
  return '${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
}

String formatDonationDate(DateTime date) {
  return DateFormat('MMM d, y').format(date);
}

DateTime getNextEligibleDonationDate(DateTime lastDonationDate) {
  return lastDonationDate.add(const Duration(days: 90));
}
