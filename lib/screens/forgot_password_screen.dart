import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/widgets/sheets/forget_password_sheet.dart';
import 'package:envoyer/widgets/sheets/login_sheet.dart';
import 'package:flutter/material.dart';

import '../widgets/logo.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Container(
        width: width,
        height: height,
        color: AppColor.authScreenBackground,
        child: SafeArea(
            child: Stack(children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Center(child: Logo()),
            ],
          ),
          const ForgotPasswordSheet()
        ])),
      ),
    );
  }
}
