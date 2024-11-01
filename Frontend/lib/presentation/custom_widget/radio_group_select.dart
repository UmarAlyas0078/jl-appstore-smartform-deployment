import 'package:flutter/material.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/presentation/widgets/app_text.dart';

// Callback for when an option is selected
typedef OnOptionSelected = void Function(RadioOption selectedOption);

class RadioGroupSelect extends StatefulWidget {
  final OnOptionSelected? onOptionSelected;
  final RadioOption selectedOption;

  const RadioGroupSelect(
      {super.key,
      this.onOptionSelected,
      this.selectedOption = RadioOption.logJob});

  @override
  State<RadioGroupSelect> createState() => _RadioGroupSelectState();
}

class _RadioGroupSelectState extends State<RadioGroupSelect> {
  RadioOption? _selectedOption;

  @override
  void initState() {
    _selectedOption = widget.selectedOption;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: <Widget>[
        Wrap(
          spacing: 10.0,
          children: <Widget>[
            _buildRadioOption(RadioOption.logJob),
            _buildRadioOption(RadioOption.assignAssetToJob),
          ],
        )
      ],
    );
  }

  // Helper method to build each radio option
  Widget _buildRadioOption(RadioOption option) {
    return InkWell(
      onTap: () {
        setState(() {
          if (_selectedOption == RadioOption.logJob) {
            _selectedOption = RadioOption.assignAssetToJob;
          } else {
            _selectedOption = RadioOption.logJob;
          }
        });
        if (widget.onOptionSelected != null && _selectedOption != null) {
          widget.onOptionSelected!(_selectedOption!);
        }
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Radio<RadioOption>(
            value: option,
            groupValue: _selectedOption,
            activeColor: AppColors.cyanShade30,
            onChanged: (RadioOption? value) {
              setState(() {
                _selectedOption = value; // Update selected option

                // Trigger callback if it exists
                if (widget.onOptionSelected != null && value != null) {
                  widget.onOptionSelected!(value);
                }
              });
            },
          ),
          AppText.primary(
            option.displayName, // Use the display name from the enum
            fontSize: 13,
            fontWeight: FontWeightType.regular,
          ),
        ],
      ),
    );
  }
}

enum RadioOption {
  logJob,
  assignAssetToJob;

  // This method converts the enum to the display string
  String get displayName {
    switch (this) {
      case RadioOption.logJob:
        return 'Log Job';
      case RadioOption.assignAssetToJob:
        return 'Assign Asset to Job';
    }
  }
}
