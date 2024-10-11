import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/utils/sizes.dart';
import '../../widgets/app_text.dart';
import '../../widgets/button/primary_button.dart';
import '../../widgets/indicator/pagination_indicator_widget.dart';

class AddFormPopUp extends StatefulWidget {
  const AddFormPopUp({
    super.key,
  });

  @override
  State<AddFormPopUp> createState() => _AddFormPopUpState();
}

class _AddFormPopUpState extends State<AddFormPopUp> {
  final bool _isValidated = false;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: SizedBox(
        height: 824,
        width: 900,
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              /// Header

              Container(
                padding: const EdgeInsets.only(left: 16, right: 16, top: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText.h4(
                      'Add Forms',
                      fontWeight: FontWeightType.bold,
                    ),
                    IconButton(
                      onPressed: () {
                        Get.back();
                      },
                      icon: const Icon(
                        Icons.close,
                        size: 24,
                        color: AppColors.grey77,
                      ),
                    ),
                  ],
                ),
              ),
              gapH12,
              const Divider(
                height: 1,
              ),

              gapH20,
              const PaginationIndicatorWidget(),

              /// Button
              gapH32,
              const Divider(
                height: 1,
              ),
              gapH12,
              Container(
                padding: const EdgeInsets.only(right: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    PrimaryButton(
                      title: 'Cancel',
                      onPressed: () {
                        Get.back();
                      },
                      width: 80,
                      height: 32,
                      fontSize: 14,
                      fontWeight: FontWeightType.regular,
                      color: AppColors.greyFEF,
                      textColor: AppColors.black333,
                    ),
                    const SizedBox(width: 12),
                    PrimaryButton(
                      title: 'Add',
                      onPressed: () {},
                      color:
                          _isValidated ? AppColors.green9A5 : AppColors.greyFEF,
                      textColor: _isValidated
                          ? AppColors.white
                          : AppColors.disableColor,
                      fontSize: 14,
                      fontWeight: FontWeightType.regular,
                      width: 80,
                      height: 32,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
