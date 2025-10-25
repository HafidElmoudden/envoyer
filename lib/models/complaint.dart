import 'package:latlong2/latlong.dart';

enum ComplaintStatus { open, ongoing, closed }

enum ComplaintPriority { urgent, genant, tresGenant }

extension StatusValueGetter on ComplaintStatus {
  String get value {
    switch (this) {
      case ComplaintStatus.open:
        return 'Open';
      case ComplaintStatus.ongoing:
        return 'Ongoing';
      case ComplaintStatus.closed:
        return 'Closed';
    }
  }
}

extension PriorityValueGetter on ComplaintPriority {
  String get value {
    switch (this) {
      case ComplaintPriority.urgent:
        return 'Urgent';
      case ComplaintPriority.genant:
        return 'Genant';
      case ComplaintPriority.tresGenant:
        return 'Très Génant';
    }
  }
}

String complaintPriorityToText(ComplaintPriority text) {
  switch (text) {
    case ComplaintPriority.urgent:
      return 'Urgent';
    case ComplaintPriority.genant:
      return 'Genant';
    case ComplaintPriority.tresGenant:
      return 'Très Génant';
  }
}

String complaintStatusToText(ComplaintStatus text) {
  switch (text) {
    case ComplaintStatus.open:
      return 'Open';
    case ComplaintStatus.ongoing:
      return 'Ongoing';
    case ComplaintStatus.closed:
      return 'Closed';
  }
}

ComplaintPriority complaintPriorityFromText(String text) {
  switch (text.toLowerCase()) {
    case 'urgent':
      return ComplaintPriority.urgent;
    case 'genant':
      return ComplaintPriority.genant;
    case 'très Génant':
      return ComplaintPriority.tresGenant;
    default:
      throw ArgumentError(
          "The text passed as an argument doesn't correspond to any ComplaintPriority: $text");
  }
}

ComplaintStatus complaintStatusFromText(String text) {
  switch (text.toLowerCase()) {
    case 'open':
      return ComplaintStatus.open;
    case 'ongoing':
      return ComplaintStatus.ongoing;
    case 'closed':
      return ComplaintStatus.closed;
    default:
      throw ArgumentError(
          "The text passed as an argument doesn't correspond to any ComplaintStatus: $text");
  }
}

class Complaint<T> {
  Complaint(
      {this.id,
      this.position,
      this.thumbnailUrls,
      this.title,
      this.description,
      this.address,
      this.category,
      this.subCategory,
      this.priority,
      this.images,
      this.status,
      this.categoryId,
      this.statusId,
      this.priorityId,
      });
  int? id;
  LatLng? position;
  String? title;
  String? description;
  String? address;
  String? category;
  String? subCategory;
  ComplaintPriority? priority;
  List<T>? images;
  List? thumbnailUrls;
  ComplaintStatus? status;
  int? categoryId;
  int? statusId;
  int? priorityId;
}
