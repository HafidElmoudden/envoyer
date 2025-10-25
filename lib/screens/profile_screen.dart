import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/action_types.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/provider/darkmode.dart';
import 'package:envoyer/services/api/authentification.dart';
import 'package:envoyer/services/caching/authentification.dart';
import 'package:envoyer/widgets/cards/action_card.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/applocalizations.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool switchValue = false;

  void switchChangeHandler() {
    setState(() {
      switchValue = !switchValue;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void didUpdateWidget(covariant ProfileScreen oldWidget) {
    final darkModeProvider =
        Provider.of<DarkModeProvider>(context, listen: false);
    darkModeProvider.isDarkModeEnabled().then((value) {
      setState(() {});
    });
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<DarkModeProvider>(builder: (context, darkModeProvider, _) {
      return BaseLayout(
        title: t(context).profile,
        child: Column(
          children: [
            ActionCard(
              title: t(context).profileDetails,
              icon: Icons.account_circle_outlined,
              actionType: ActionType.arrow,
              onTap: () {
                Navigator.of(context).pushNamed(Routes.profileDetailsScreen);
              },
            ),
            const SizedBox(height: 15),
            ActionCard(
              title: t(context).preferences,
              icon: Icons.settings_outlined,
              actionType: ActionType.arrow,
              onTap: () {
                Navigator.of(context).pushNamed(Routes.preferencesScreen);
              },
            ),
            const SizedBox(height: 15),
            ActionCard(
              title: t(context).tos,
              icon: Icons.privacy_tip_outlined,
              actionType: ActionType.arrow,
              onTap: () {
                Navigator.of(context).pushNamed(Routes.tosScreen);
              },
            ),
            const SizedBox(height: 15),
            ActionCard(
              title: t(context).about,
              icon: Icons.info_outline,
              actionType: ActionType.arrow,
              onTap: () {
                Navigator.of(context).pushNamed(Routes.aboutScreen);
              },
            ),
            const SizedBox(height: 15),
            ActionCard(
              title: t(context).signOut,
              icon: Icons.logout_outlined,
              onTap: () async {
                AuthResponse response =
                    await AuthApi.logOut(context, mode: LogoutModes.success);
                if (context.mounted && response.isSuccess) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                  AuthService.clearToken();
                  Navigator.of(context).popAndPushNamed(Routes.signInScreen);
                }
              },
            ),
          ],
        ),
      );
    });
  }
}
