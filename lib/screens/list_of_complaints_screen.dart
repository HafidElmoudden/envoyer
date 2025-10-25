import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/fonts.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/complaints_list_view.dart';
import 'package:flutter/material.dart';

enum Tabs { open, ongoing, closed }

class ListComplaintsScreen extends StatefulWidget {
  const ListComplaintsScreen({Key? key}) : super(key: key);

  @override
  ListComplaintsScreenState createState() => ListComplaintsScreenState();
}

class ListComplaintsScreenState extends State<ListComplaintsScreen>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  late PageController pageController = PageController();

  @override
  void initState() {
    tabController = TabController(length: 3, vsync: this);
    pageController.addListener(() {
      tabController.animateTo(pageController.page!.toInt());
    });
    super.initState();
  }

  @override
  void dispose() {
    tabController.dispose();
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
        title: t(context).listComplaints,
        baseLayoutWidth: 0.95,
        child: Expanded(
          child: Column(
            children: [
              DefaultTabController(
                length: 3,
                child: TabBar(
                  controller: tabController,
                  indicatorColor: AppColor.tabBarIndicatorColor,
                  labelColor: AppColor.blackText,
                  labelStyle: TextStyle(fontWeight: AppFont.semiBold),
                  unselectedLabelColor: AppColor.lightGray,
                  indicator: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(color: AppColor.blackText, width: 3))),
                  tabs: [
                    Tab(text: t(context).open),
                    Tab(text: t(context).ongoing),
                    Tab(text: t(context).closed),
                  ],
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Complaint>>(
                  future: ComplaintsApiService.getComplaints(context, isRefresh: true),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      final List<Complaint> complaints = snapshot.data!;
                      return TabBarView(
                        controller: tabController,
                        children: [
                          ComplaintsListView(
                            tabController: tabController,
                            data: complaints
                                .where((complaint) =>
                                    complaint.status == ComplaintStatus.open)
                                .toList(),
                          ),
                          ComplaintsListView(
                            tabController: tabController,
                            data: complaints
                                .where((complaint) =>
                                    complaint.status == ComplaintStatus.ongoing)
                                .toList(),
                          ),
                          ComplaintsListView(
                            tabController: tabController,
                            data: complaints
                                .where((complaint) =>
                                    complaint.status == ComplaintStatus.closed)
                                .toList(),
                          ),
                        ],
                      );
                    } else if (snapshot.hasError) {
                      showErrorDialog(context, t(context).fetchComplaintsError);
                    }
                    return Center(
                        child: CircularProgressIndicator(
                      color: AppColor.black,
                    ));
                  },
                ),
              ),
            ],
          ),
        ));
  }
}
