import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/action_types.dart';
import 'package:envoyer/provider/darkmode.dart';
import 'package:envoyer/provider/locale.dart';
import 'package:envoyer/widgets/cards/action_card.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../utils/applocalizations.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  bool switchValue = false;
  GlobalKey languageKey = GlobalKey();
  late Offset? languageBoxPosition;
  late RenderBox? renderBox;
  void switchChangeHandler() {
    Provider.of<DarkModeProvider>(context, listen: false)
        .toggleDarkMode()
        .then((value) {
      setState(() {
        switchValue = value;
      });
    });
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      renderBox = languageKey.currentContext?.findRenderObject() as RenderBox?;
      languageBoxPosition = renderBox?.localToGlobal(Offset.zero);
    });
    Provider.of<DarkModeProvider>(context, listen: false)
        .isDarkModeEnabled()
        .then((value) {
      setState(() {
        switchValue = value;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: t(context).preferences,
      child: Column(
        children: [
          ActionCard(
            title: t(context).darkMode,
            icon: Icons.dark_mode_outlined,
            actionType: ActionType.aSwitch,
            switchValue: switchValue,
            switchChangeHandler: switchChangeHandler,
          ),
          const SizedBox(height: 15),
          ActionCard(
            key: languageKey,
            title: t(context).language,
            icon: Icons.language_outlined,
            actionType: ActionType.arrow,
            subTitle: Provider.of<LocaleProvider>(context).getCurrentLocale() ==
                    LocaleCode.en
                ? 'English'
                : 'العربية',
            onTap: () {
              if (languageBoxPosition != null) {
                final double left = languageBoxPosition!.dx;
                final double top = languageBoxPosition!.dy;
                final double right =
                    languageBoxPosition!.dx + renderBox!.size.width;
                final double bottom =
                    languageBoxPosition!.dy + renderBox!.size.height;
                showMenu(
                  context: context,
                  initialValue:
                      Provider.of<LocaleProvider>(context, listen: false)
                                  .getCurrentLocale() ==
                              LocaleCode.en
                          ? LocaleCode.en
                          : LocaleCode.ar,
                  position: RelativeRect.fromLTRB(left, top, right, bottom),
                  items: [
                    const PopupMenuItem(
                      value: LocaleCode.en,
                      child: Text('English'),
                    ),
                    const PopupMenuItem(
                      value: LocaleCode.ar,
                      child: Text('Arabic'),
                    )
                  ],
                ).then((value) {
                  if (value != null) {
                    if (value == LocaleCode.en) {
                      Provider.of<LocaleProvider>(context, listen: false)
                          .toEnglish();
                    } else {
                      Provider.of<LocaleProvider>(context, listen: false)
                          .toArabic();
                    }
                  }
                });
              }
            },
          ),
        ],
      ),
    );
  }
}
