import 'package:smart_form_deployment/app/config/app_icon.dart';
import 'package:smart_form_deployment/presentation/splash/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';

class SplashPage extends GetView<SplashController> {
  const SplashPage({super.key});

  double get _progressValue => controller.lnProgressValue.value;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            Center(
              child: AppIcon.icAppIcon.widget(),
            ),
            Obx(
                  () => Container(
                width: 160.0,
                margin: const EdgeInsets.only(top: 32.0),
                child: LinearProgressIndicator(
                  color: AppColors.green9A5,
                  value: _progressValue,
                  backgroundColor: AppColors.black0E0,
                  borderRadius: BorderRadius.circular(48.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
