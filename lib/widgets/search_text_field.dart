import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/images.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/widgets/notification.dart';
import 'package:envoyer/widgets/search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../constants/configs.dart';
import '../utils/applocalizations.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({super.key, required this.moveToPosition});
  final Function moveToPosition;
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 8.0),
      child: Material(
        borderRadius: BorderRadius.circular(Config.searchInputRadius),
        elevation: 1.5,
        color: AppColor.searchInputBackground,
        child: SizedBox(
          width: width * Config.searchInputWidthPercentage,
          height: Config.searchInputHeight,
          child: TextField(
              cursorColor: Colors.black,
              cursorHeight: 15,
              onTap: () async {
                final result = await showSearch(context: context, delegate: HomeSearchDelegate());
                if (result != null) {
                  moveToPosition(result.position, 15.0);
                }
              },
              readOnly: true,
              autofocus: false,
              decoration: InputDecoration(
                // isDense: true,
                enabledBorder: InputBorder.none,
                contentPadding: const EdgeInsets.only(top: 17),
                focusedBorder: InputBorder.none,
                border: InputBorder.none,
                hintText: "${t(context).search}...",
                filled: false,

                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [SvgPicture.asset(Images.search)]),
                ),
                suffixIcon: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppNotification(
                      isNotified: true,
                      onTap: () {
                        Navigator.of(context).pushNamed(Routes.notificationsScreen);
                      },
                    ),
                    IconButton(
                      icon: SvgPicture.asset(Images.profile),
                      onPressed: () {
                        Navigator.of(context).pushNamed(Routes.profileScreen);
                      },
                    ),
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
