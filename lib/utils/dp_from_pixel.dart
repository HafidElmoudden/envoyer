import 'package:flutter/material.dart';

double getDpFromPixel(double pixelValue, BuildContext context) {
  return pixelValue / MediaQuery.of(context).devicePixelRatio;
}