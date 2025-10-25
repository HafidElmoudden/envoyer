import 'package:envoyer/models/complaint.dart';
import 'package:flutter/material.dart';

class FilterProvider extends ChangeNotifier {
  List<ComplaintStatus> statusFilters = [];
  List<ComplaintPriority> priorityFilters = [];
  
  void toggleStatusFilter(ComplaintStatus status) {
    if(statusFilters.contains(status)) {
      statusFilters.remove(status);
    } else {
      statusFilters.add(status);
    }
    notifyListeners();
  }

  void togglePriorityFilter(ComplaintPriority status) {
    if(priorityFilters.contains(status)) {
      priorityFilters.remove(status);
    } else {
      priorityFilters.add(status);
    }
    notifyListeners();
  }

  void clearAllFilters() {
    statusFilters = [];
    priorityFilters = [];
    notifyListeners();
  }
}