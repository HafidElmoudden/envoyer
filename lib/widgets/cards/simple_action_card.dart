import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/confirm_dialog.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/succes_dialog.dart';
import 'package:envoyer/widgets/Texts/second_text.dart';
import 'package:flutter/material.dart';
import '../../constants/routes.dart';

class SimpleActionCard extends StatelessWidget {
  const SimpleActionCard(
      {super.key, required this.title, this.onTap, this.data});
  final String title;
  final Function? onTap;
  final Complaint? data;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
          color: AppColor.appCardBackground,
          borderRadius: BorderRadius.circular(Config.appCardRadius),
          border: Border.all(
              width: 0.5, color: const Color.fromRGBO(196, 192, 201, 0.6))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child: SecondaryText(
              text: title,
              color: AppColor.blackText,
              isEllipsis: true,
            ),
          ),
          SizedBox(
            width: 60,
            child: Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              GestureDetector(
                onTap: () {
                  showConfirmDialog(
                      context,
                      t(context).deleteComplaintConfirmation,
                      t(context).deleteComplaintMessage, () {
                    ComplaintsApiService.deleteComplaint(context, data!.id!).then(
                      (value) {
                        if (value.status == ResponseStatus.success) {
                          showSuccessDialog(context, value.message!);
                        } else {
                          showErrorDialog(context, value.message!);
                        }
                      },
                    );
                  }, confirmButtonColor: Colors.red);
                },
                child: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.cardActionBackground),
                  child:
                      Icon(Icons.delete, size: 15, color: AppColor.blackText),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pushNamed(Routes.complaintDetailsScreen,
                      arguments: data);
                },
                child: Container(
                  width: 25,
                  height: 25,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.cardActionBackground),
                  child: Icon(
                    Icons.chevron_right,
                    color: AppColor.blackText,
                  ),
                ),
              ),
            ]),
          )
        ]),
      ),
    );
  }
}
