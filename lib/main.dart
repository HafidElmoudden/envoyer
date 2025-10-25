import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/provider/complaint.dart';
import 'package:envoyer/provider/darkmode.dart';
import 'package:envoyer/provider/filters.dart';
import 'package:envoyer/provider/locale.dart';
import 'package:envoyer/screens/about_screen.dart';
import 'package:envoyer/screens/add_complaint_screen.dart';
import 'package:envoyer/screens/complaint_details_screen.dart';
import 'package:envoyer/screens/forgot_password_screen.dart';
import 'package:envoyer/screens/home_screen.dart';
import 'package:envoyer/screens/list_of_complaints_screen.dart';
import 'package:envoyer/screens/notification_details_screen.dart';
import 'package:envoyer/screens/notifications_screen.dart';
import 'package:envoyer/screens/onboarding_screen.dart';
import 'package:envoyer/screens/preferences_screen.dart';
import 'package:envoyer/screens/profile_details_screen.dart';
import 'package:envoyer/screens/profile_screen.dart';
import 'package:envoyer/screens/sign_in_screen.dart';
import 'package:envoyer/screens/sign_up_screen.dart';
import 'package:envoyer/screens/tos_screen.dart';
import 'package:envoyer/services/caching/authentification.dart';
import 'package:envoyer/services/caching/onboarding.dart';
import 'package:envoyer/widgets/logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider<LocaleProvider>(create: (_) => LocaleProvider()),
      ChangeNotifierProvider<ComplaintProvider>(create: (_) => ComplaintProvider()),
      ChangeNotifierProvider<FilterProvider>(create: (_) => FilterProvider()),
      ChangeNotifierProvider<DarkModeProvider>(create: (_) => DarkModeProvider()),
      ChangeNotifierProvider<AppColor>(create: (_) => AppColor()),
    ],
    child: const MyApp(),
  ));
}

enum UserState {
  onboardedNotAuthentified,
  notOnboardedNotAuthentified,
  onboardedAuthentified
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<UserState> _userState;

  Future<UserState> getUserState() async {
    await OnboardingService.init();
    bool isOnboarded = OnboardingService.isOnboardingCompleted();

    if (isOnboarded) {
      bool isAuthentified = await AuthService.isAuthentified();
      if (isAuthentified) {
        return UserState.onboardedAuthentified;
      } else {
        return UserState.onboardedNotAuthentified;
      }
    } else {
      return UserState.notOnboardedNotAuthentified;
    }
  }

  void initAppColorsCallback() {
    setState(() {
      AppColor.isDarkMode =
          Provider.of<DarkModeProvider>(context, listen: false).isDarkMode ??
              false;
    });
  }

  @override
  void initState() {
    super.initState();
    _userState = getUserState();
    Provider.of<DarkModeProvider>(context, listen: false)
        .isDarkModeEnabled()
        .then((value) {
      AppColor.isDarkMode = value;
      setState(() {});
    });
    Provider.of<DarkModeProvider>(context, listen: false)
        .addListener(initAppColorsCallback);
  }

  @override
  void dispose() {
    Provider.of<DarkModeProvider>(context, listen: false)
        .removeListener(initAppColorsCallback);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('fr'),
        Locale('ar'),
      ],
      locale: Provider.of<LocaleProvider>(context).locale,
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (context) {
              return FutureBuilder<UserState>(
                future: _userState,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: Logo());
                  }
                  switch (snapshot.data) {
                    case UserState.onboardedAuthentified:
                      return const HomeScreen();
                    case UserState.onboardedNotAuthentified:
                      return const SignInScreen();
                    case UserState.notOnboardedNotAuthentified:
                      return const OnboardingScreen();
                    default:
                      throw Exception(
                          "Incorrect user state: ${snapshot.data}");
                  }
                },
              );
            },
          );
        } else {
          throw ArgumentError("This route doesn't exist : ${settings.name}");
        }
      },
      routes: {
        Routes.forgotPasswordScreen: (context) =>
            const ForgotPasswordScreen(),
        Routes.signInScreen: (context) => const SignInScreen(),
        Routes.signUpScreen: (context) => const SignUpScreen(),
        Routes.homeScreen: (context) => const HomeScreen(),
        Routes.profileScreen: (context) => const ProfileScreen(),
        Routes.preferencesScreen: (context) => const PreferencesScreen(),
        Routes.profileDetailsScreen: (context) =>
            const ProfileDetailsScreen(),
        Routes.addComplaintScreen: (context) => const AddComplaintScreen(),
        Routes.complaintsListScreen: (context) =>
            const ListComplaintsScreen(),
        Routes.notificationsScreen: (context) => const NotificationsScreen(),
        Routes.aboutScreen: (context) => const AboutScreen(),
        Routes.tosScreen: (context) => const TosScreen(),
        Routes.complaintDetailsScreen: (context) => ComplaintDetailsScreen(),
        Routes.notificationDetailsScreen: (context) => const NotificationDetailsScreen()
      },
    );
  }
}
