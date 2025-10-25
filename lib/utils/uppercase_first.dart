extension StringExtension on String {
    String uppercaseFirst() {
      return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
    }
}