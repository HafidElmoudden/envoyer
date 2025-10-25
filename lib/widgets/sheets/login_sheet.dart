import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/authentification.dart';
import 'package:envoyer/services/caching/authentification.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:envoyer/widgets/sheets/sheet.dart';
import 'package:envoyer/widgets/texts/span_text.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

class LoginSheet extends StatefulWidget {
  const LoginSheet({super.key});

  @override
  State<LoginSheet> createState() => _LoginSheetState();
}

class _LoginSheetState extends State<LoginSheet> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    emailController = TextEditingController();
    passwordController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Sheet(
      child: Form(
        key: formKey,
        child: Column(children: [
          HeadText(text: t(context).welcome),
          SecondaryText(
            text: t(context).enterConfidential,
            alignment: TextAlign.center,
            color: const Color.fromRGBO(133, 129, 129, 1),
          ),
          const SizedBox(height: 42),
          CustomTextField(
            validator: ValidationBuilder().email().build(),
              label: t(context).emailAddress, textController: emailController),
          const SizedBox(height: 21),
          CustomTextField(
            validator: ValidationBuilder().required().minLength(8).build(),
            label: t(context).password,
            isPassword: true,
            textController: passwordController,
          ),
          const SizedBox(height: 21),
          CustomButton(
              variant: ButtonVariants.primary,
              title: t(context).signIn,
              onTap: () async {
                if(formKey.currentState!.validate()) {
                  final response = await AuthApi.login(
                      context, emailController.text, passwordController.text,
                      mode: LoginModes.success);
                  if (response.isSuccess) {
                    AuthService.saveToken(response.token!);
                    if (context.mounted) {
                      Navigator.of(context).pushNamedAndRemoveUntil(
                          Routes.homeScreen, (Route<dynamic> route) => false);
                    }
                  }
                }
              }),
          const SizedBox(height: 21),
          CustomButton(
            variant: ButtonVariants.secondary,
            title: t(context).forgotPassword,
            onTap: () {
              Navigator.of(context).pushNamed(Routes.forgotPasswordScreen);
            },
          ),
          const SizedBox(height: 21),
          SpanText(
            text: t(context).notHaveAccount,
            highlightText: t(context).signUp,
            onTap: () {
              Navigator.of(context).pushNamed(Routes.signUpScreen);
            },
          ),
        ]),
      ),
    );
  }
}
