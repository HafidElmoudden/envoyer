import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/confirm_dialog.dart';
import 'package:envoyer/utils/dp_from_pixel.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/succes_dialog.dart';
import 'package:envoyer/utils/uppercase_first.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/texts/span_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

Color getComplaintMarkerColor(ComplaintStatus status) {
  switch (status) {
    case ComplaintStatus.open:
      return Colors.green;
    case ComplaintStatus.ongoing:
      return Colors.orange;
    case ComplaintStatus.closed:
      return Colors.red;
  }
}

class ComplaintMarker extends Marker {
  ComplaintMarker({required Complaint complaint})
      : assert(complaint.position != null && complaint.status != null),
        super(
          point: complaint.position!,
          rotate: true,
          builder: (BuildContext ctx) => GestureDetector(
            onTap: () {
              showModalBottomSheet(
                backgroundColor: AppColor.bottomSheetBackgroundColor,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10)),
                ),
                context: ctx,
                builder: (BuildContext context) {
                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: getDpFromPixel(200, context),
                                height: getDpFromPixel(170, context),
                                decoration: BoxDecoration(
                                  color: getComplaintMarkerColor(
                                      complaint.status!),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(10.0),
                                  child: Image.network(
                                    complaint.images?.first,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    complaint.title!,
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: AppColor.blackText,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  SpanText(
                                      text: "${t(context).status}: ",
                                      highlightText: complaint.status
                                          .toString()
                                          .split('.')
                                          .last
                                          .uppercaseFirst(),
                                      hightlightColor: getComplaintMarkerColor(
                                          complaint.status!)),
                                ],
                              )
                            ],
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("${t(context).description}: ",
                                  style: TextStyle(
                                      fontSize: AppFont.secondFontSize,
                                      color: AppFont.secondColor)),
                              const SizedBox(height: 10),
                              Text(complaint.description!,
                                  softWrap: true,
                                  style: TextStyle(
                                      fontSize: AppFont.smallFontSize,
                                      color: AppColor.blackText),
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 5),
                            ],
                          ),
                          const SizedBox(height: 20),
                          CustomButton(
                            variant: ButtonVariants.primary,
                            title: t(context).seeComplaintsDetails,
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                  Routes.complaintDetailsScreen,
                                  arguments: complaint);
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomButton(
                            variant: ButtonVariants.secondary,
                            title: t(context).deleteComplaint,
                            onTap: () {
                              showConfirmDialog(
                                  context,
                                  t(context).deleteComplaintConfirmation,
                                  t(context).deleteComplaintMessage, () {
                                ComplaintsApiService.deleteComplaint(context,
                                        complaint.id!)
                                    .then(
                                  (value) {
                                    if (value.status ==
                                        ResponseStatus.success) {
                                      showSuccessDialog(
                                          context, value.message!);
                                    } else {
                                      showErrorDialog(context, value.message!);
                                    }
                                  },
                                );
                              }, confirmButtonColor: Colors.red);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: Icon(Icons.location_on,
                shadows: const [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.black,
                    offset: Offset(0, 0),
                  ),
                ],
                size: 30.0,
                color: getComplaintMarkerColor(complaint.status!)),
          ),
        );
}
