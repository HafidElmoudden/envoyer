import 'package:envoyer/models/complaint.dart';
import 'package:flutter/material.dart';



class ComplaintProvider extends ChangeNotifier {
  final Complaint _savedComplaint = Complaint();
  Complaint get savedComplaint => _savedComplaint;
  
  void saveComplaintState(Complaint complaint) {
    if(complaint.title != null) {
      _savedComplaint.title = complaint.title;
    }
    if(complaint.description != null) {
      _savedComplaint.description = complaint.description;
    }
    if(complaint.address != null) {
      _savedComplaint.address = complaint.address;
    }
    if(complaint.category != null) {
      _savedComplaint.category = complaint.category;
    }
    if(complaint.subCategory != null) {
      _savedComplaint.subCategory = complaint.subCategory;
    }
    if(complaint.priority != null) {
      _savedComplaint.priority = complaint.priority;
    }
    if(complaint.images != null) {
      _savedComplaint.images = complaint.images;
    }
  }

  void updateComplaintState({ title, description, address, category, subCategory, priority, images, isEmptyImages }) {
    if(title != null) {
      _savedComplaint.title = title;
    }
    if(description != null) {
      _savedComplaint.description = description;
    }
    if(address != null) {
      _savedComplaint.address = address;
    }
    if(category != null) {
      _savedComplaint.category = category;
    }
    if(subCategory != null) {
      _savedComplaint.subCategory = subCategory;
    }
    if(priority != null) {
      _savedComplaint.priority = priority;
    }
    if(images != null) {
      _savedComplaint.images = images;
    }
    if(images == null && isEmptyImages != null && isEmptyImages) {
      _savedComplaint.images = null;
    }
    notifyListeners();
  }
}