import 'dart:convert';

import 'package:envoyer/constants/api.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;

class ComplaintsApiService {
  static List<Complaint> _cachedComplaints = [];
  static bool isComplaintAdded = false;
  static final List<Complaint> data = [
    Complaint(
        id: 1,
        position: LatLng(30.426509666575054, -9.595893031597182),
        title: "title 1",
        description: "description 1",
        address: "address 1",
        category: "category 1",
        subCategory: "subCategory 1",
        priority: ComplaintPriority.genant,
        images: [],
        status: ComplaintStatus.open),
    Complaint(
        id: 2,
        position: LatLng(30.394110083884367, -9.592503923114206),
        title: "title 2",
        description: "description 2",
        address: "address 2",
        category: "category 2",
        subCategory: "subCategory 2",
        priority: ComplaintPriority.tresGenant,
        images: [],
        status: ComplaintStatus.ongoing),
    Complaint(
        id: 3,
        position: LatLng(30.410036677888115, -9.577458586763376),
        title: "title 3",
        description: "description 3",
        address: "address 3",
        category: "category 3",
        subCategory: "subCategory 3",
        priority: ComplaintPriority.urgent,
        images: [],
        status: ComplaintStatus.closed),
    Complaint(
        id: 4,
        position: LatLng(30.417380482975613, -9.553383720636461),
        title: "title 4",
        description: "description 4",
        address: "address 4",
        category: "category 4",
        subCategory: "subCategory 4",
        priority: ComplaintPriority.genant,
        images: [],
        status: ComplaintStatus.open),
    Complaint(
        id: 5,
        position: LatLng(30.425920168210265, -9.61978778053943),
        title: "title 5",
        description: "description 5",
        address: "address 5",
        category: "category 5",
        subCategory: "subCategory 5",
        priority: ComplaintPriority.tresGenant,
        images: [],
        status: ComplaintStatus.ongoing),
  ];

  /// The only purpose of this is to be used in the search delegate
  /// because in search delegate we don't care about all the abandoned data.
  static Future<List<Complaint>> getUncompleteComplaint(
      BuildContext context) async {
    Response complaintResponse =
        await http.get(Uri.parse('$baseUrl/users/354/complaints'), headers: {
      'Authorization': 'Bearer $token',
    });

    List<dynamic> complaintData = jsonDecode(complaintResponse.body)["data"];
    List<Future<Complaint>> complaintFutures =
        complaintData.map((complaint) async {
      return Complaint(
        id: complaint["id"],
        position: LatLng(complaint["latitude"], complaint["longiture"]),
        title: complaint["title"],
        description: complaint["description"],
        address: complaint["adresse"],
        priority: ComplaintPriority.genant,
      );
    }).toList();

    return await Future.wait(complaintFutures);
  }

  static Future<List<Complaint>> getComplaints(BuildContext context,
      {List<ComplaintStatus>? statusFilters,
      List<ComplaintPriority>? priorityFilters,
      bool isRefresh = false}) async {
    List<Complaint> complaints = [];
    if (_cachedComplaints.isEmpty || isComplaintAdded || isRefresh) {
      Response complaintResponse =
          await http.get(Uri.parse('$baseUrl/users/354/complaints'), headers: {
        'Authorization': 'Bearer $token',
      });
      Response statusesResponse =
          await http.get(Uri.parse('$baseUrl/statuses'));
      Response categoryResponse =
          await http.get(Uri.parse('$baseUrl/categories'), headers: {
        'Authorization': 'Bearer $token',
      });

      List<dynamic> complaintData = jsonDecode(complaintResponse.body)["data"];
      List<Future<Complaint>> complaintFutures =
          complaintData.map((complaint) async {
        final categoryId = complaint["id"];
        final subCategoryResponse = await http
            //TODO: Change 1 to the actual category id
            .get(Uri.parse('$baseUrl/categories/1/sub-categories'), headers: {
          'Authorization': 'Bearer $token',
        });
        final subCategory =
            (jsonDecode(subCategoryResponse.body)["data"] as List).firstWhere(
                (subCategory) => subCategory["id"] == complaint["categoryId"]);
        final complaintImagesResponse = await http.get(
            Uri.parse(
              '$baseUrl/complaints/19/photos',
            ),
            headers: {
              'Authorization': 'Bearer $token',
            });

        return Complaint(
          thumbnailUrls:
              (jsonDecode(complaintImagesResponse.body)["data"] as List)
                  .map((image) => image["thumbnailUrl"])
                  .toList(),
          images: (jsonDecode(complaintImagesResponse.body)["data"] as List)
              .map((image) => image["url"])
              .toList(),
          id: complaint["id"],
          position: LatLng(complaint["latitude"], complaint["longiture"]),
          title: complaint["title"],
          description: complaint["description"],
          address: complaint["adresse"],
          category: (jsonDecode(categoryResponse.body)["data"] as List)
              .firstWhere((category) => category["id"] == categoryId)["name"],
          subCategory: subCategory["name"],
          priority: ComplaintPriority.genant,
          status: complaintStatusFromText(
              (jsonDecode(statusesResponse.body)["data"] as List).firstWhere(
                  (status) => status["id"] == complaint["statusId"])["name"]),
        );
      }).toList();

      complaints = await Future.wait(complaintFutures);

      isComplaintAdded = false;
      _cachedComplaints = complaints;
    } else {
      complaints = _cachedComplaints;
    }

    if (statusFilters != null && statusFilters.isNotEmpty) {
      complaints = complaints
          .where((complaint) => statusFilters.contains(complaint.status))
          .toList();
    }

    if (priorityFilters != null && priorityFilters.isNotEmpty) {
      complaints = complaints
          .where((complaint) => priorityFilters.contains(complaint.priority))
          .toList();
    }

    return complaints;
  }

  static Future<ApiBaseResponse> deleteComplaint(
      BuildContext context, int complaintId) async {
    Response response =
        //TODO: Change 19 to the actual complaint id
        await http.delete(
            Uri.parse(
              "$baseUrl/complaints/19",
            ),
            headers: {
          'Authorization': 'Bearer $token',
        });

    if (response.statusCode == 204) {
      return ApiBaseResponse(ResponseStatus.success,
          message: t(context).deleteComplaintSuccess);
    } else {
      return ApiBaseResponse(ResponseStatus.error,
          message: t(context).deleteComplaintError);
    }
  }

  static Future<ApiBaseResponse> addComplaint(
      BuildContext context, Complaint complaint) async {
    final double latitude = complaint.position?.latitude ?? 0.0;
    final double longitude = complaint.position?.longitude ?? 0.0;

    Response response = await http.post(
      Uri.parse("$baseUrl/complaints"),
      headers: {
        'Authorization': 'Bearer $token',
      },
      body: {
        'id': complaint.id?.toString() ?? '0',
        'title': complaint.title ?? '',
        'description': complaint.description ?? '',
        'adresse': complaint.address ?? '',
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'categoryId': complaint.categoryId?.toString() ?? '0',
        'statusId': complaint.statusId?.toString() ?? '0',
        'priority': complaint.priorityId?.toString() ?? '0',
      },
    );

    if (response.statusCode == 201) {
      isComplaintAdded = true;
      return ApiBaseResponse(
        ResponseStatus.success,
        message: t(context).addComplaintSuccess,
      );
    } else {
      return ApiBaseResponse(
        ResponseStatus.error,
        message: t(context).addComplaintError,
      );
    }
  }
}
