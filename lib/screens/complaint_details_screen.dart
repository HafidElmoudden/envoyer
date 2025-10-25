import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';

class ComplaintDetailsScreen extends StatelessWidget {
  ComplaintDetailsScreen({super.key});
  final PageController pageController = PageController();
  @override
  Widget build(BuildContext context) {
    final routes = ModalRoute.of(context)?.settings.arguments as Complaint;
    final width = MediaQuery.of(context).size.width;
    return BaseLayout(
      title: routes.title!,
      baseLayoutWidth: 1,
      slider: Container(
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(10),
                bottomRight: Radius.circular(10))),
        height: 300,
        width: double.infinity,
        child: PageView.builder(
            controller: pageController,
            itemCount: routes.images!.length,
            itemBuilder: (context, index) {
              return Image.network(
                routes.images![index],
                fit: BoxFit.cover,
              );
            }),
      ),
      child: Expanded(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: SizedBox(
            width: width * Config.baseLayoutWidthPercentage,
            child: Column(
              children: [
                FutureBuilder(
                  future: placemarkFromCoordinates(
                      routes.position!.latitude, routes.position!.longitude),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasData) {
                      return CustomTextField(
                        label: t(context).position,
                        value:
                            "${snapshot.data?[0].country}, ${snapshot.data?[0].street}",
                        readOnly: true,
                      );
                    } else {
                      return CustomTextField(
                        label: t(context).position,
                        value:
                            "${routes.position!.latitude}, ${routes.position!.longitude}",
                        readOnly: true,
                      );
                    }
                  },
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).title,
                  value: routes.title,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).description,
                  value: routes.description,
                  isMultiLines: true,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).address,
                  value: routes.address,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).category,
                  value: routes.category,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).subCategory,
                  value: routes.subCategory,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).priority,
                  value: routes.priority?.value,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
