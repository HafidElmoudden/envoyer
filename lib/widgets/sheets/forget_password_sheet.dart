import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/services/api/authentification.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:envoyer/widgets/sheets/sheet.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

class ForgotPasswordSheet extends StatefulWidget {
  const ForgotPasswordSheet({super.key});

  @override
  State<ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<ForgotPasswordSheet> {
  late TextEditingController emailController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    emailController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Sheet(
      child: Form(
        key: formKey,
        child: Column(children: [
          HeadText(text: "${t(context).forgotPassword} ?"),
          SecondaryText(
            text: t(context).checkEmail,
            alignment: TextAlign.center,
            isEllipsis: false,
            color: const Color.fromRGBO(133, 129, 129, 1),
          ),
          const SizedBox(height: 42),
          CustomTextField(label: t(context).emailAddress, textController: emailController, validator: ValidationBuilder().email().build(),),
          const SizedBox(height: 21),
          CustomButton(
            variant: ButtonVariants.primary,
            title: t(context).submit,
            onTap: () {
              if(formKey.currentState!.validate()) {
                AuthApi.resetPassword(context, emailController.text);
                Navigator.of(context).popAndPushNamed(Routes.signInScreen);
              } 
            },
          ),
          const SizedBox(height: 21),
          CustomButton(
              variant: ButtonVariants.secondary,
              title: t(context).goBack,
              onTap: () {
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.arrow_back_rounded, color: AppColor.blackText,)),
        ]),
      ),
    );
  }
}
