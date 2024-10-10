import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:flutter/material.dart';

class AppRadio extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final Color activeColor;
  final Color inactiveColor;
  final String label;

  const AppRadio({
    super.key,
    required this.isSelected,
    required this.onTap,
    this.activeColor = AppColors.green9A5,
    this.inactiveColor = AppColors.greyCCC,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: isSelected ? activeColor : inactiveColor,
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: activeColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(color: AppColors.todoTitle, fontSize: 13.0),
          ),
        ],
      ),
    );
  }
}

class AppRadioGroup extends StatefulWidget {
  final List<String> options;
  final String selectedOption;
  final ValueChanged<String> onOptionSelected;
  final bool isHorizontal;

  const AppRadioGroup({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.onOptionSelected,
    this.isHorizontal = true,
  });

  @override
  State<AppRadioGroup> createState() => _AppRadioGroupState();
}

class _AppRadioGroupState extends State<AppRadioGroup> {
  @override
  Widget build(BuildContext context) {
    return widget.isHorizontal
        ? Row(
            children: widget.options.map(
              (option) {
                return Padding(
                  padding: const EdgeInsets.only(right: 24),
                  child: AppRadio(
                    isSelected: widget.selectedOption == option,
                    onTap: () => widget.onOptionSelected(option),
                    label: option,
                  ),
                );
              },
            ).toList(),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: widget.options.map(
              (option) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: AppRadio(
                    isSelected: widget.selectedOption == option,
                    onTap: () => widget.onOptionSelected(option),
                    label: option,
                  ),
                );
              },
            ).toList(),
          );
  }
}
