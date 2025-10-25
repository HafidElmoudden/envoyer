import 'dart:io';

import 'package:envoyer/constants/colors.dart';
import 'package:flutter/material.dart';

class ImageCard extends StatelessWidget {
  ImageCard({super.key, required this.image, required this.deleteImageHandler, required this.index});
  File image;
  Function deleteImageHandler;
  int index;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
            context: context,
            builder: (_) {
              return Dialog(
                backgroundColor: Colors.transparent,
                insetPadding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Image.file(
                  image,
                ),
              );
            });
      },
      child: Stack(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(12)),
              child: Image.file(
                image,
                fit: BoxFit.cover,
              )),
        ),
        Positioned(
            top: 5,
            right: 5,
            child: GestureDetector(
              onTap: () {
                deleteImageHandler(index);
              },
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red,
                ),
                child: Icon(Icons.close, size: 20, color: AppColor.white,),
              ),
            )),
      ]),
    );
  }
}
