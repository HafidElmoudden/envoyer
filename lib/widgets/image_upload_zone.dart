import 'dart:io';

import 'package:dotted_border/dotted_border.dart';
import 'package:envoyer/constants/images.dart';
import 'package:envoyer/utils/applocalizations.dart';
import 'package:envoyer/widgets/Texts/second_text.dart';
import 'package:envoyer/widgets/cards/image_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

typedef OnChangeCallback = void Function(List<XFile> images);

class ImageUploadZone extends StatefulWidget {
  const ImageUploadZone({super.key, this.onChange, this.initialValue});
  final OnChangeCallback? onChange;
  final List<XFile>? initialValue;
  @override
  State<ImageUploadZone> createState() => _ImageUploadZoneState();
}

class _ImageUploadZoneState extends State<ImageUploadZone> {
  final ImagePicker picker = ImagePicker();
  List<XFile>? images;

  @override
  void initState() {
    super.initState();
  }

  void deleteImage(int index) {
    setState(() {
      images?.removeAt(index);
    });
  }

  @override
  void didChangeDependencies() {
    if (widget.initialValue != null) {
      setState(() {
        images = widget.initialValue;
      });
    }
    super.didChangeDependencies();
  }

  @override
  didUpdateWidget(covariant ImageUploadZone oldWidget) {
    if(images != widget.initialValue) {
      setState(() {
        images = widget.initialValue;
      });
    }
    super.didUpdateWidget(oldWidget);
  }
  @override
  Widget build(BuildContext context) {
    if (images == null || images?.isEmpty == true) {
      return GestureDetector(
        onTap: () async {
          List<XFile> tmpImages = await picker.pickMultiImage();
          if (widget.onChange != null) {
            widget.onChange!(tmpImages);
          }
          setState(() {
            images = tmpImages;
          });
        },
        child: SizedBox(
          width: double.infinity,
          child: DottedBorder(
            borderPadding: const EdgeInsets.symmetric(horizontal: 2),
            color: Colors.grey,
            strokeWidth: 1,
            padding: const EdgeInsets.only(bottom: 15, top: 5),
            borderType: BorderType.RRect,
            radius: const Radius.circular(12),
            child: Center(
              child: Column(
                children: [
                  SvgPicture.asset(
                    Images.uploadImage,
                    width: 90,
                    height: 90,
                  ),
                  SecondaryText(text: t(context).uploadImages),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Wrap(
          direction: Axis.horizontal,
          children: [
            ...images?.asMap().entries.map(
              (e) {
                return Row(
                  children: [
                    ImageCard(
                      index: e.key,
                      image: File(e.value.path),
                      deleteImageHandler: deleteImage,
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                  ],
                );
              },
            ).toList() as List<Widget>,
            GestureDetector(
              onTap: () async {
                List<XFile> tmpImages = await picker.pickMultiImage();
                setState(() {
                  images?.addAll(tmpImages);
                });
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                    width: 90,
                    height: 90,
                    decoration:
                        BoxDecoration(borderRadius: BorderRadius.circular(12)),
                    child: DottedBorder(
                        color: Colors.black,
                        strokeWidth: 1,
                        borderType: BorderType.RRect,
                        radius: const Radius.circular(12),
                        child: const Center(
                            child: Icon(
                          Icons.add,
                          size: 25,
                        )))),
              ),
            )
          ],
        ),
      ),
    );
  }
}
