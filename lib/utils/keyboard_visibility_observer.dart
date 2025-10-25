import 'package:flutter/material.dart';

class KeyboardVisibilityObserver extends WidgetsBindingObserver {
  @override
  void didChangeMetrics() {
    final isKeyboardVisible = WidgetsBinding.instance.window.viewInsets.bottom != 0;
    if (!isKeyboardVisible) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
  }
}