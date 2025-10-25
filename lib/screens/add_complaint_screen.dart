import 'package:envoyer/models/button_variants.dart';
import 'package:envoyer/models/category.dart';
import 'package:envoyer/models/complaint.dart';
import 'package:envoyer/models/responses.dart';
import 'package:envoyer/provider/complaint.dart';
import 'package:envoyer/services/api/category.dart';
import 'package:envoyer/services/api/users/complaints.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/utils/error_dialog.dart';
import 'package:envoyer/utils/succes_dialog.dart';
import 'package:envoyer/widgets/base_layout.dart';
import 'package:envoyer/widgets/customs/custom_button.dart';
import 'package:envoyer/widgets/customs/custom_text_field.dart';
import 'package:envoyer/widgets/customs/custom_dropdown.dart';
import 'package:envoyer/widgets/image_upload_zone.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:image_picker/image_picker.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

class AddComplaintArguments {
  final LatLng cords;
  const AddComplaintArguments(this.cords);
}

class AddComplaintScreen extends StatefulWidget {
  const AddComplaintScreen({super.key});

  @override
  State<AddComplaintScreen> createState() => _AddComplaintScreenState();
}

class _AddComplaintScreenState extends State<AddComplaintScreen> {
  ComplaintProvider? complaintProvider;
  late List<Placemark> position;
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController addressController = TextEditingController();
  String? category;
  String? subCategory;
  String? priority;
  List<XFile>? images;
  ValidationBuilder validation = ValidationBuilder();
  final formKey = GlobalKey<FormState>();
  List<Category> categories = [];
  List<SubCategory> subCategories = [];

  void onCategoryChange(String value) {
    category = value;
    int categoryId =
        categories.firstWhere((element) => element.name == value).id ?? 0;
    CategoryApi.getSubCategories(categoryId).then((value) {
      setState(() {
        subCategories = value.data ?? [];
      });
    });
  }

  void onSubCategoryChange(String value) {
    subCategory = value;
  }

  void onPriorityChange(String value) {
    priority = value;
  }

  void onImagesSelected(List<XFile> images) {
    this.images = images;
  }

  void clearInputs() {
    setState(() {
      titleController.text = "";
      descriptionController.text = "";
      addressController.text = "";
      category = "";
      subCategory = "";
      priority = "";
      images = null;
    });

    Provider.of<ComplaintProvider>(context, listen: false).updateComplaintState(
      title: "",
      description: "",
      address: "",
      category: "",
      subCategory: "",
      priority: "",
      images: null,
      isEmptyImages: true,
    );
  }

  @override
  void initState() {
    CategoryApi.getCategories().then((value) {
      setState(() {
        categories = value.data ?? [];
      });
    });
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    complaintProvider = Provider.of<ComplaintProvider>(context, listen: false);
    titleController.text = complaintProvider?.savedComplaint.title ?? '';
    descriptionController.text = complaintProvider?.savedComplaint.description ?? '';
    addressController.text = complaintProvider?.savedComplaint.address ?? '';
  }

  @override
  void dispose() {
    Complaint complaint = Complaint(
        title: titleController.text,
        description: descriptionController.text,
        address: addressController.text,
        category: category,
        subCategory: subCategory,
        priority: complaintPriorityFromText(priority ?? "urgent"),
        images: images);
    complaintProvider?.saveComplaintState(complaint);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routes =
        ModalRoute.of(context)?.settings.arguments as AddComplaintArguments;

    return BaseLayout(
      title: t(context).complaint,
      child: Expanded(
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Form(
            key: formKey,
            child: Column(
              children: [
                FutureBuilder(
                  future: placemarkFromCoordinates(
                      routes.cords.latitude, routes.cords.longitude),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (snapshot.hasData) {
                      return CustomTextField(
                        label: t(context).position,
                        value:
                            "${snapshot.data?[0].country}, ${snapshot.data?[0].street}",
                        readOnly: true,
                      );
                    } else {
                      return CustomTextField(
                        label: t(context).position,
                        value:
                            "${routes.cords.latitude}, ${routes.cords.longitude}",
                        readOnly: true,
                      );
                    }
                  },
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).title,
                  isWhite: true,
                  textController: titleController,
                  validator: validation.required().minLength(10).build(),
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).description,
                  isMultiLines: true,
                  isWhite: true,
                  textController: descriptionController,
                  validator: validation.required().minLength(15).build(),
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomTextField(
                  label: t(context).address,
                  isWhite: true,
                  textController: addressController,
                  validator: validation.required().minLength(5).build(),
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomDropdown(
                    items: categories.map((e) => e.name ?? "").toList(),
                    label: t(context).category,
                    isWhite: true,
                    onItemChange: onCategoryChange,
                    initialValue: Provider.of<ComplaintProvider>(context)
                        .savedComplaint
                        .category),
                const SizedBox(
                  height: 18,
                ),
                CustomDropdown(
                    items: subCategories.map((e) => e.name ?? "").toList(),
                    label: t(context).subCategory,
                    isWhite: true,
                    onItemChange: onSubCategoryChange,
                    initialValue: Provider.of<ComplaintProvider>(context)
                        .savedComplaint
                        .subCategory),
                const SizedBox(
                  height: 18,
                ),
                CustomDropdown(
                    items: const [
                      "Génant",
                      "Trés Génant",
                      "Dangereux / Urgent"
                    ],
                    label: t(context).priority,
                    isWhite: true,
                    onItemChange: onPriorityChange,
                    initialValue: Provider.of<ComplaintProvider>(context)
                        .savedComplaint
                        .priority
                        ?.value),
                const SizedBox(
                  height: 18,
                ),
                ImageUploadZone(
                  onChange: onImagesSelected,
                  initialValue: Provider.of<ComplaintProvider>(context)
                      .savedComplaint
                      .images as List<XFile>?,
                ),
                const SizedBox(
                  height: 18,
                ),
                CustomButton(
                    variant: ButtonVariants.primary,
                    title: t(context).submit,
                    onTap: () async {
                      if (formKey.currentState!.validate()) {
                        Complaint complaint = Complaint(
                            position: LatLng(
                                routes.cords.latitude, routes.cords.longitude),
                            title: titleController.text,
                            description: descriptionController.text,
                            address: addressController.text,
                            categoryId: categories
                                    .firstWhere(
                                        (element) => element.name == category,
                                        orElse: () => Category())
                                    .id ??
                                0,
                            category: category,
                            subCategory: subCategory,
                            priority:
                                complaintPriorityFromText(priority ?? "urgent"),
                            images: images);
                        ApiBaseResponse response =await ComplaintsApiService.addComplaint(context, complaint);
                        if (context.mounted &&
                            response.status == ResponseStatus.success) {
                          showSuccessDialog(context, response.message!);
                        } else {
                          showErrorDialog(context, response.message!);
                        }
                      }
                    }),
                const SizedBox(
                  height: 18,
                ),
                CustomButton(
                  variant: ButtonVariants.secondary,
                  title: t(context).clear,
                  onTap: () {
                    clearInputs();
                  },
                ),
                const SizedBox(
                  height: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
