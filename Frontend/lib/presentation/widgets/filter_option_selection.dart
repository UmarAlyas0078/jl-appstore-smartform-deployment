import 'package:flutter/material.dart';
import '../../app/config/app_colors.dart';
import 'app_text.dart';

class FilterOptionSelection extends StatelessWidget {
  const FilterOptionSelection({
    super.key,
    required this.title,
    this.required = false,
    required this.values,
    required this.hintText,
    required this.onPressed,
    this.readOnly = false,
  });

  final String title;
  final bool required;
  final List<String> values;
  final String hintText;
  final bool readOnly;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(top: 5, bottom: 5),
          child: Row(
            children: <Widget>[
              Text(title,
                  style: const TextStyle(
                      color: Color(0xff333333), fontWeight: FontWeight.w600)),
              const SizedBox(width: 2),
              required
                  ? const Text('*',
                      style: TextStyle(
                          color: Color(0xffE61513),
                          fontWeight: FontWeight.w600))
                  : Container(),
            ],
          ),
        ),
        InkWell(
          onTap: readOnly ? null : onPressed,
          child: Container(
            height: 32.0,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4),
              color: readOnly ? AppColors.grey96 : AppColors.white,
              border: Border.all(width: 1, color: const Color(0xffE0E0E0)),
            ),
            child: Row(
              children: [
                Expanded(child: Container(
                  color: Colors.yellow,
                  child: Wrap(
                    spacing: 8, // Adjust spacing between items
                    runSpacing: 4, // Adjust spacing between lines
                    children: _buildItemWidgets(),
                  ),
                )),
                Container(
                  color: Colors.red,
                  height: 32.0,
                  width: 50.0,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }


  List<Widget> _buildItemWidgets() {
    final List<Widget> widgets = [];

    if (values.isEmpty) {
      widgets.add(
        Container(
          height: 32.0,
          alignment: Alignment.centerLeft,
          child: AppText.primary(
            hintText,
            textAlign: TextAlign.center,
            color: AppColors.blackE8E,
            fontSize: 14,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        )
      );
    } else {
      if (values.length > 4) {
        // Display only the first four items
        for (var i = 0; i < 4; i++) {
          widgets.add(_selection(value: values[i]));
        }
        // Display a text indicating the number of additional items
        widgets.add(_selection(
            value: '+${values.length - 4}',
            color: AppColors.white,
            fontWeight: FontWeightType.semiBold),);
      } else {
        // Display all items if less than or equal to four
        for (var value in values) {
          widgets.add(_selection(value: value));
        }
      }
    }

    return widgets;
  }

  Widget _selection(
      {required String value,
      Color color = AppColors.white,
      FontWeightType fontWeight = FontWeightType.regular}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColors.green9A5,
      ),
      child: AppText.primary(
        value,
        fontSize: 14,

        fontWeight: fontWeight,
        color: color,
      ),
    );
  }
}
