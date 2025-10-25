import 'package:envoyer/constants/colors.dart';
import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/services/api/users/user.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/dp_from_pixel.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/succes_dialog.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:envoyer/widgets/texts/head_text.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

class ProfileDetailsScreen extends StatefulWidget {
  const ProfileDetailsScreen({super.key});

  @override
  State<ProfileDetailsScreen> createState() => _ProfileDetailsScreenState();
}

class _ProfileDetailsScreenState extends State<ProfileDetailsScreen> {
  final formKey = GlobalKey<FormState>();
  final changePasswordKey = GlobalKey<FormState>();
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late final double dialogHeight;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      dialogHeight = getDpFromPixel(200, context);
    });
  }

  @override
  dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      title: t(context).profileDetails,
      child: Form(
        key: formKey,
        child: Column(
          children: [
            CustomTextField(
                label: t(context).fullName,
                isWhite: true,
                validator:
                    ValidationBuilder().required().minLength(10).build()),
            const SizedBox(
              height: 18,
            ),
            CustomTextField(
                label: t(context).emailAddress,
                isWhite: true,
                validator: ValidationBuilder().required().email().build()),
            const SizedBox(
              height: 18,
            ),
            CustomTextField(
                label: t(context).phoneNumber,
                isWhite: true,
                validator: ValidationBuilder()
                    .required()
                    .phone()
                    .minLength(9)
                    .maxLength(13)
                    .build()),
            const SizedBox(
              height: 18,
            ),
            CustomButton(
              variant: ButtonVariants.primary,
              title: t(context).save,
              onTap: () async {
                if (formKey.currentState!.validate()) {
                  ApiBaseResponse response = await UserApi.edit(context,
                      name: nameController.text,
                      email: emailController.text,
                      phoneNumber: phoneController.text,
                      mode: EditModes.success);
                  if (response.isSuccess) {
                    // ignore: use_build_context_synchronously
                    showSuccessDialog(context, t(context).userInfoEditSuccess);
                  } else {
                    // ignore: use_build_context_synchronously
                    showErrorDialog(context, response.message!);
                  }
                }
              },
            ),
            const SizedBox(
              height: 18,
            ),
            CustomButton(
              variant: ButtonVariants.secondary,
              title: t(context).changePassword,
              onTap: () {
                showDialog(
                    context: context,
                    builder: (_) {
                      final currentPasswordController = TextEditingController();
                      final newPasswordController = TextEditingController();
                      final confirmPasswordController = TextEditingController();
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: dialogHeight),
                        child: Material(
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28)),
                          child: Container(
                            decoration: BoxDecoration(
                                color: AppColor.baseLayoutBackground,
                                borderRadius: BorderRadius.circular(28)),
                            width: 450,
                            height: dialogHeight,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Form(
                                key: changePasswordKey,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    HeadText(text: t(context).changePassword),
                                    const SizedBox(height: 18),
                                    CustomTextField(
                                      textController: currentPasswordController,
                                      label: t(context).currentPassword,
                                      isWhite: true,
                                      validator: ValidationBuilder()
                                          .required()
                                          .minLength(8)
                                          .build(),
                                    ),
                                    const SizedBox(height: 18),
                                    CustomTextField(
                                        textController: newPasswordController,
                                        label: t(context).newPassword,
                                        isWhite: true,
                                        validator: ValidationBuilder()
                                            .required()
                                            .minLength(8)
                                            .build()),
                                    const SizedBox(height: 18),
                                    CustomTextField(
                                        textController: confirmPasswordController,
                                        label: t(context).confirmPassword,
                                        isWhite: true,
                                        validator: ValidationBuilder()
                                            .required()
                                            .minLength(8)
                                            .build()),
                                    const SizedBox(height: 18),
                                    CustomButton(
                                      variant: ButtonVariants.primary,
                                      title: t(context).save,
                                      onTap: () async {
                                        if (changePasswordKey.currentState!
                                                .validate() &&
                                            newPasswordController.text ==
                                                confirmPasswordController.text) {
                                          ApiBaseResponse response =
                                              await UserApi.edit(context,
                                                  mode: EditModes.success,
                                                  password:
                                                      currentPasswordController
                                                          .text);
                                          if (context.mounted) {
                                            currentPasswordController.dispose();
                                            newPasswordController.dispose();
                                            confirmPasswordController.dispose();
                                            Navigator.of(context).pop();
                                          }
                                          if (response.isSuccess) {
                                            // ignore: use_build_context_synchronously
                                            showSuccessDialog(context, t(context).userInfoEditSuccess);
                                          } else {
                                            // ignore: use_build_context_synchronously
                                            showErrorDialog(
                                                context, response.message!);
                                          }
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    });
              },
            ),
          ],
        ),
      ),
    );
  }
}
