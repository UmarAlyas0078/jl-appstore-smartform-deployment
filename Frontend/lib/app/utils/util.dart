import 'dart:math';

import 'package:smart_form_deployment/app/utils/sizes.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

import '../../presentation/widgets/app_text.dart';
import '../config/app_colors.dart';

class Util {
  static void debugPrint(String message) {
    if (kDebugMode) {
      print(message);
    }
  }

  /// Generates a random string of the given [length].
  ///
  /// The string is composed of uppercase letters and numbers.
  static String getRandomString(int length) {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890';
    // Create a random number generator
    Random rnd = Random();
    // Generate the string
    final result = String.fromCharCodes(
        Iterable.generate(length, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
    return result;
  }

  static showSuccessToast({
    required String message,
    required BuildContext context,
  }) {
    FToast fToast = FToast();
    fToast.init(context);
    Widget toast = Material(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        width: Get.width * 0.5,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.toastSuccessBorder, width: 1),
          color: AppColors.toastSuccessBg,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline,
              color: AppColors.toastSuccessMessage,
              size: 17,
            ),
            gapW12,
            Expanded(
              child: AppText.primary(
                message,
                color: AppColors.toastSuccessMessage,
                fontSize: 14,
                textAlign: TextAlign.left,
                fontWeight: FontWeightType.semiBold,
              ),
            ),
            Container(
              height: 20,
              margin: const EdgeInsets.symmetric(horizontal: 10).copyWith(right: 15),
              width: 1,
              color: AppColors.toastSuccessBorder,
            ),
            InkWell(
              onTap: () {
                fToast.removeCustomToast();
              },
              child: const Padding(
                padding: EdgeInsets.all(5.0),
                child: Icon(
                  Icons.clear_rounded,
                  color: AppColors.toastSuccessMessage,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    fToast.showToast(
      child: toast,
      toastDuration: const Duration(milliseconds: 2500),
      positionedToastBuilder: (context, child) {
        return Positioned(
          top: 48,
          left: 12,
          right: 12,
          child: child,
        );
      },
    );
  }

  static String countryCodeToEmoji(String countryCode) {
    final int firstLetter = countryCode.toUpperCase().codeUnitAt(0) - 0x41 + 0x1F1E6;
    final int secondLetter = countryCode.toUpperCase().codeUnitAt(1) - 0x41 + 0x1F1E6;
    final result = String.fromCharCode(firstLetter) + String.fromCharCode(secondLetter);
    return result;
  }

  static showFailedToast({
    required String message,
    required BuildContext context,
  }) {
    FToast fToast = FToast();
    fToast.init(context);
    Widget toast = Material(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        width: Get.width * 0.5,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.toastFailedBorder, width: 1),
          color: AppColors.toastFailedBg,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber,
              color: AppColors.toastFailedMessage,
              size: 17,
            ),
            SizedBox(
              width: 12.0,
            ),
            Expanded(
              child: AppText.primary(
                message,
                color: AppColors.toastFailedMessage,
                fontSize: 14,
                textAlign: TextAlign.left,
                fontWeight: FontWeightType.semiBold,
              ),
            ),
            Container(
              height: 20,
              margin: EdgeInsets.symmetric(horizontal: 10).copyWith(right: 15),
              width: 1,
              color: AppColors.toastFailedBorder,
            ),
            InkWell(
              onTap: () {
                fToast.removeCustomToast();
              },
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Icon(
                  Icons.clear_rounded,
                  color: AppColors.toastFailedMessage,
                  size: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
    fToast.showToast(
      child: toast,
      toastDuration: Duration(milliseconds: 2500),
      positionedToastBuilder: (context, child) {
        return Positioned(
          child: child,
          top: 48,
          left: 12,
          right: 12,
        );
      },
    );
  }
}

class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    Path path = Path();
    path.moveTo(0, 0); // Top-left corner
    path.lineTo(size.width, 0); // Top-right corner
    path.lineTo(size.width / 2, size.height); // Bottom center point
    path.close(); // Complete the triangle

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}