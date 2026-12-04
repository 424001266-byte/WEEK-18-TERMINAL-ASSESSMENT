/// Helper utility functions for formatting Philippine Peso currency and dates
class AppFormatters {
  /// Formats numeric double into PHP currency string (e.g., ₱1,500)
  static String formatPeso(double amount) {
    String raw = amount.toStringAsFixed(0);
    return '₱${raw.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}';
  }

  /// Formats DateTime into readable uppercase string (e.g., DEC 11, 2026)
  static String formatDate(DateTime date) {
    const months = [
      'JAN', 'FEB', 'MAR', 'APR', 'MAY', 'JUN',
      'JUL', 'AUG', 'SEP', 'OCT', 'NOV', 'DEC'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
