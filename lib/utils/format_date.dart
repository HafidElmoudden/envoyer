import 'package:intl/intl.dart';

String formatDate(String stringDate) {
  List<String> splittedDate = stringDate.split('/');

  int day = int.parse(splittedDate[1]);
  int month = int.parse(splittedDate[0]);
  int year = int.parse(splittedDate[2]);

  DateTime date = DateTime(year, month, day);

  String formattedDate = DateFormat("MMMM d, yyyy").format(date);

  return formattedDate;
}