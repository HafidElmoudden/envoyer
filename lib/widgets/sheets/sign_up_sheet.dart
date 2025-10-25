import 'package:envoyer/constants/routes.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/authentification.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:envoyer/widgets/texts/second_text.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:envoyer/widgets/sheets/sheet.dart';
import 'package:envoyer/widgets/texts/span_text.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

class SignUpSheet extends StatefulWidget {
  const SignUpSheet({super.key});

  @override
  State<SignUpSheet> createState() => _SignUpSheetState();
}

class _SignUpSheetState extends State<SignUpSheet> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController phoneController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    phoneController = TextEditingController();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Sheet(
      paddingVertical: 25,
      child: Form(
        key: formKey,
        child: Column(children: [
          HeadText(text: t(context).createAccount),
          SecondaryText(
            text: t(context).enterConfidential,
            alignment: TextAlign.center,
            color: const Color.fromRGBO(133, 129, 129, 1)
          ),
          const SizedBox(height: 42),
          CustomTextField(
            label: t(context).name,
            textController: nameController,
            validator: ValidationBuilder().required().minLength(10).build(),
          ),
          const SizedBox(height: 21),
          CustomTextField(
              label: t(context).emailAddress,
              textController: emailController,
              validator: ValidationBuilder().email().build()),
          const SizedBox(height: 21),
          CustomTextField(
              label: t(context).password,
              isPassword: true,
              textController: passwordController,
              validator: ValidationBuilder().required().minLength(8).build()),
          const SizedBox(height: 21),
          CustomTextField(
              label: t(context).phoneNumber,
              textController: phoneController,
              validator: ValidationBuilder()
                  .required()
                  .phone()
                  .minLength(9)
                  .maxLength(13)
                  .build()),
          const SizedBox(height: 21),
          CustomButton(
            variant: ButtonVariants.primary,
            title: t(context).signUp,
            onTap: () async {
              if (formKey.currentState!.validate()) {
                AuthResponse response = await AuthApi.register(
                    context,
                    nameController.text,
                    emailController.text,
                    passwordController.text,
                    phoneController.text);
                if (response.isSuccess && context.mounted) {
                  Navigator.of(context).popAndPushNamed(Routes.signInScreen);
                }
              }
            },
          ),
          const SizedBox(height: 21),
          SpanText(
              text: t(context).alreadyAccount,
              highlightText: t(context).signIn,
              onTap: () {
                Navigator.of(context).popAndPushNamed(Routes.signInScreen);
              }),
        ]),
      ),
    );
  }
}
