class DateFormatter {
  static const List<String> _monthsIndonesian = [
    'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
    'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];

  // Format tanggal Indonesia lengkap (01 Januari 2024)
  static String formatDateIndonesian(DateTime date) {
    String day = date.day.toString().padLeft(2, '0');
    String month = _monthsIndonesian[date.month - 1];
    String year = date.year.toString();
    return '$day $month $year';
  }

  // Format tanggal singkat (01/01/2024)
  static String formatDateShort(DateTime date) {
    String day = date.day.toString().padLeft(2, '0');
    String month = date.month.toString().padLeft(2, '0');
    String year = date.year.toString();
    return '$day/$month/$year';
  }

  // Format waktu (14:30)
  static String formatTime(DateTime date) {
    String hour = date.hour.toString().padLeft(2, '0');
    String minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  // Format tanggal dan waktu lengkap (01/01/2024 14:30)
  static String formatDateTime(DateTime date) {
    return '${formatDateShort(date)} ${formatTime(date)}';
  }

  // Format tanggal dan waktu dengan WIB (01/01/2024 14:30 WIB)
  static String formatDateTimeWIB(DateTime date) {
    return '${formatDateTime(date)} WIB';
  }

  // Format relatif waktu (2 jam yang lalu, 1 hari yang lalu)
  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) {
      return 'Baru saja';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} menit yang lalu';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} jam yang lalu';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} hari yang lalu';
    } else {
      return formatDateShort(date);
    }
  }
}