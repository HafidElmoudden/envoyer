import 'package:flutter/material.dart';

class AppColor extends ChangeNotifier{
  static bool isDarkMode = false;

  static Color get whiteText => isDarkMode ?Colors.black : Colors.white; 
  static Color get blackText => isDarkMode ? Colors.white : Colors.black; 
  static Color get white => isDarkMode ? const Color(0xFFCCCCCC) : Colors.white;
  static Color get black => isDarkMode ? Colors.white : Colors.black;
  static Color get darkGray => isDarkMode ? const Color(0xFF444444) : const Color.fromRGBO(177, 176, 176, 1);
  static Color get gray => isDarkMode ? const Color(0xFF777777) : const Color.fromRGBO(217, 217, 217, 1);
  static Color get lightGray => isDarkMode ? const Color(0xFFAAAAAA) : const Color.fromRGBO(174, 173, 173, 1);
  static Color get lightGrayWithOpacity => isDarkMode ? const Color.fromRGBO(179, 179, 179, 0.3) : const Color.fromRGBO(179, 179, 179, 0.3);
  static Color get secondTextColor => isDarkMode ? Colors.white: const Color.fromRGBO(133, 129, 129, 1);

  static Color get buttonPrimary => isDarkMode ? Colors.white : Colors.black;
  static Color get buttonSecondary => Colors.transparent;
  static Color get buttonSecondaryBorder => isDarkMode ? Colors.white : Colors.black;

  static Color get searchInputColor => isDarkMode ? const Color(0xFFCCCCCC) : Colors.white;
  static Color get searchInputBackground => isDarkMode ? const Color(0xFFAAAAAA) : Colors.white;
  static Color get searchInputShadow => isDarkMode ? Colors.black : Colors.black;

  static Color get homeFabPrimary => isDarkMode ? Colors.white : Colors.black;
  static Color get homeFabSecondary => isDarkMode ? darkGray : Colors.white;
  static Color get homeFabPrimaryText => isDarkMode ? Colors.black : Colors.white ;
  static Color get homeFabSecondaryText => Colors.black;

  static Color get baseLayoutBackground => isDarkMode ? const Color.fromRGBO(18, 18, 18, 1) : const Color.fromRGBO(245, 245, 245, 1);

  static Color get appCardBackground => isDarkMode ? const Color.fromRGBO(13, 13, 13, 1) : Colors.white;

  static Color get tabBarIndicatorColor => isDarkMode ? Colors.black : Colors.black;

  static Color get newTagTextColor => const Color.fromRGBO(2, 75, 233, 1);

  static Color get cardBorderColor => isDarkMode ? const Color.fromRGBO(196, 192, 201, 0.6): const Color.fromRGBO(196, 192, 201, 0.6);
  static Color get cardActionBackground => isDarkMode ? const Color.fromRGBO(51, 51, 51, 1): const Color.fromRGBO(217, 217, 217, 1);

  static Color get sheetBackgroundColor => isDarkMode ? const Color.fromRGBO(23, 23, 23, 1) : const Color.fromRGBO(245, 245, 245, 1);

  static Color get textFieldLabelColor => const Color.fromRGBO(105, 103, 103, 1);

  static Color get authScreenBackground => isDarkMode ? const Color.fromRGBO(45, 44, 44, 1) : Colors.black;

  static Color get bottomSheetBackgroundColor => isDarkMode ? const Color.fromRGBO(23, 23, 23, 1) : Colors.white;

  static Color get textFieldWhiteState => isDarkMode ? const Color.fromRGBO(13, 13, 13, 1) : Colors.white;
}

