import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/cards/simple_action_card.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:flutter/material.dart';

class ComplaintsListView extends StatelessWidget {
  const ComplaintsListView(
      {super.key,
      required this.data,
      required this.tabController});
  final List<Complaint> data;
  final TabController tabController;


  @override
  Widget build(BuildContext context) {
    return data.isEmpty ? Center(
            child: SecondaryText(text: t(context).noComplaintsSectionFound, color: AppColor.blackText)) : ListView.separated(
      itemCount: data.length,
      separatorBuilder: (BuildContext context, int index) => const SizedBox(
        height: 18,
      ),
      itemBuilder: (BuildContext context, int index) {
        // Add a space at the ListView start.
        if (index == 0) {
          return Column(
            children: [
              const SizedBox(
                height: 18,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Config.cardsListViewPadding),
                child: SimpleActionCard(title: data[index].title ?? "", data: data[index]),
              )
            ],
          );
        }

        // Add a space at the ListView bottom.
        if (index == data.length - 1) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: Config.cardsListViewPadding),
                child: SimpleActionCard(title: data[index].title ?? "", data: data[index]),
              ),
              const SizedBox(
                height: 30,
              ),
            ],
          );
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: Config.cardsListViewPadding),
          child: SimpleActionCard(title: data[index].title ?? "", data: data[index]),
        );
      },
    );
  }
}
