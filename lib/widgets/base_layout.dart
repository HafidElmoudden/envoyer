import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/configs.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BaseLayout extends StatelessWidget {
  const BaseLayout(
      {super.key,
      this.title,
      required this.child,
      this.baseLayoutWidth = Config.baseLayoutWidthPercentage,
      this.slider});
  final String? title;
  final Widget child;
  final double baseLayoutWidth;
  final Widget? slider;
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return SizedBox(
      width: width,
      height: height,
      child: SafeArea(
        child: Material(
          color: AppColor.baseLayoutBackground,
          child: Padding(
            padding: EdgeInsets.only(top: slider != null ? 0 : 15),
            child: Center(
              child: SizedBox(
                width: width * baseLayoutWidth,
                child: Column(
                  children: [
                    if (slider == null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            icon: Icon(
                              Icons.arrow_back_ios,
                              size: 25,
                              color: AppColor.blackText,
                            ),
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                          ),
                          Visibility(
                            visible: title != null,
                            child: Expanded(
                                child: Align(
                                    alignment: Alignment.center,
                                    child: HeadText(text: title ?? ""))),
                          )
                        ],
                      ),
                    if (slider == null)
                      const SizedBox(
                        height: 30,
                      ),
                    if (slider != null)
                      Stack(children: [
                        slider!,
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 10, top: 10, right: 10),
                          child: Container(
                            // margin: const EdgeInsets.only(left: 10, top: 10),
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle, color: Colors.white),
                            child: IconButton(
                              icon: const Icon(Icons.arrow_back_ios, size: 25),
                              alignment: Directionality.of(context) ==
                                      TextDirection.rtl
                                  ? Alignment.centerLeft
                                  : Alignment.centerRight,
                              enableFeedback: true,
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                            ),
                          ),
                        )
                      ]),
                    const SizedBox(
                      height: 18,
                    ),
                    child
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
