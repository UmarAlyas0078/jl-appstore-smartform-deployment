import 'package:flutter/material.dart';

import '../../app/config/app_colors.dart';
import '../widgets/app_text.dart';

DataCell dataCell({
  required String value,
  required double width,
  FontWeightType fontWeight = FontWeightType.regular,
  int maxLine = 1,
  TextOverflow? overflow,
}) {
  return DataCell(
    content(
      value: value,
      width: width,
      fontWeight: fontWeight,
      maxLine: maxLine,
      overflow: overflow,
    ),
  );
}

DataColumn dataColumn({
  required String value,
  required double width,
  FontWeightType fontWeight = FontWeightType.regular,
  int maxLine = 1,
  TextOverflow? overflow,
}) {
  return DataColumn(
    label: content(
      value: value,
      width: width,
      fontWeight: fontWeight,
      maxLine: maxLine,
      overflow: overflow,
    ),
  );
}

Widget content({
  required String value,
  required double width,
  FontWeightType fontWeight = FontWeightType.regular,
  int maxLine = 1,
  TextOverflow? overflow,
}) {
  return SizedBox(
    width: width,
    child: AppText.primary(
      value,
      fontSize: 13,
      overflow: overflow,
      fontWeight: fontWeight,
      maxLines: maxLine,
      color: AppColors.black54,
    ),
  );
}

Widget cellCheckBox({required value, required Function(bool?) onChanged}) {
  return SizedBox(
    height: 20,
    width: 20,
    child: Checkbox(
      checkColor: AppColors.white,
      hoverColor: AppColors.greyCCC,
      activeColor: AppColors.green9A5,
      side: WidgetStateBorderSide.resolveWith(
        (states) => const BorderSide(
          width: 1.0,
          color: AppColors.greyCCC,
        ),
      ),
      value: value,
      onChanged: onChanged,
    ),
  );
}


