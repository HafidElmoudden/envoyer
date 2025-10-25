import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:flutter/material.dart';

class HomeSearchDelegate extends SearchDelegate<Complaint?> {
  @override
  List<Widget>? buildActions(BuildContext context) => [IconButton(onPressed: () {
    if(query.isEmpty) {
      close(context, null);
    } else {
      query = "";
    }
  }, icon: const Icon(Icons.clear))];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(onPressed: () {
    close(context, null);
  }, icon: const Icon(Icons.arrow_back));

@override
  Widget buildResults(BuildContext context) {
    return FutureBuilder<List<Complaint>>(
      future: ComplaintsApiService.getUncompleteComplaint(context),
      builder: (context, snapshot) {

        if(snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator( color: AppColor.black));
        }
        else if (snapshot.hasData) {
          final complaints = snapshot.data!;
          final filteredComplaints = complaints.where((complaint) =>
              complaint.title!.toLowerCase().contains(query));

          return ListView.builder(
            itemCount: filteredComplaints.length,
            itemBuilder: (context, index) {
              final complaint = filteredComplaints.elementAt(index);
              return ListTile(
                title: Text(complaint.title!),
                onTap: () {
                  close(context, complaint);
                },
              );
            },
          );
        } else if (snapshot.hasError) {
          print(snapshot.stackTrace);
          showErrorDialog(context, t(context).fetchComplaintsError);
          return const SizedBox();
        } else {
          return Center(child: CircularProgressIndicator( color: AppColor.black));
        }
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return FutureBuilder<List<Complaint>>(
      future: ComplaintsApiService.getUncompleteComplaint(context),
      builder: (context, snapshot) {
        
        if(snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator( color: AppColor.black));
        }
        else if (snapshot.hasData) {
          final complaints = snapshot.data!;
          final filteredComplaints = complaints.where((complaint) =>
              complaint.title!.toLowerCase().contains(query));

          return ListView.builder(
            itemCount: filteredComplaints.length,
            itemBuilder: (context, index) {
              final complaint = filteredComplaints.elementAt(index);
              return ListTile(
                title: Text(complaint.title!),
                onTap: () {
                  showResults(context);
                  close(context, complaint);
                },
              );
            },
          );
        } else if (snapshot.hasError) {
          print(snapshot.stackTrace);
          showErrorDialog(context, t(context).fetchComplaintsError);
          return const SizedBox();
        } else {
          return Center(child: CircularProgressIndicator( color: AppColor.black));
        }
      },
    );
  }

}