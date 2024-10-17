import 'package:flutter/material.dart';

extension InputDecorationExtensions on InputDecoration {
  static InputDecoration decorationHintText(String text) {
    return InputDecoration(
      hintText: text,
      border: InputBorder.none,
      contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      // Adjust padding
      isDense: true, // Compact height
    );
  }
}
