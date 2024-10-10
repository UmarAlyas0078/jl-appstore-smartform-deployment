import 'package:smart_form_deployment/app/utils/sizes.dart';
import 'package:flutter/material.dart';

import '../../../app/config/app_colors.dart';
import '../widgets/app_text.dart';

class EmailInputWithSuggestions extends StatefulWidget {
  const EmailInputWithSuggestions({super.key, required this.onAddEmails});

  final Function(List<String>) onAddEmails;

  @override
  State<EmailInputWithSuggestions> createState() => _EmailInputWithSuggestionsState();
}

class _EmailInputWithSuggestionsState extends State<EmailInputWithSuggestions> {
  final TextEditingController controller = TextEditingController();
  final FocusNode focusNode = FocusNode();
  final List<String> _emails = [];
  List<String> _suggestions = [];

  void _updateSuggestions(String input) {
    String lastEmailSegment = input.split(',').last.trim();
    final int atSignIndex = lastEmailSegment.indexOf('@');

    if (atSignIndex != -1) {
      _suggestions = [lastEmailSegment];
    } else {
      _suggestions.clear();
    }
    setState(() {});
  }

  void _addEmail(String input) {
    List<String> emails = input.split(',').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();
    setState(() {
      _emails.addAll(emails);
    });
    widget.onAddEmails(_emails);
    controller.clear();
  }

  void _onSubmit() {
    String currentText = controller.text;
    List<String> emails = currentText.split(',').map((e) => e.trim()).toList();
    emails[emails.length - 1] = _suggestions[0]; // Replace last segment with suggestion
    controller.text = '${emails.join(', ')}, '; // Add comma for next email
    controller.selection = TextSelection.fromPosition(TextPosition(offset: controller.text.length));
    _addEmail(controller.text);
    setState(() {
      _suggestions.clear(); // Hide suggestions after selection
    });
    focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppText.primary('Email To',
                color: AppColors.todoTitle, fontSize: 13.0, fontWeight: FontWeightType.semiBold),
            gapH2,
            const Text(
              '*',
              style: TextStyle(color: Color(0xffE61513), fontWeight: FontWeight.w600),
            ),
          ],
        ),
        gapH2,
        Container(
          width: 600,
          padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 2),
          margin: const EdgeInsets.only(right: 6),
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.black0E0, width: 1),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            runSpacing: 2,
            spacing: 2,
            children: [
              // Display the chips in the row
              ..._emails.map((email) => Chip(
                    backgroundColor: AppColors.green8DB,
                    padding: const EdgeInsets.all(4),
                    label: AppText.primary(
                      email,
                      fontSize: 13.0,
                      color: AppColors.whiteF5,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4), // Set the border radius here
                    ),
                    deleteIconColor: AppColors.whiteF5,
                    deleteIcon: const Icon(
                      Icons.close,
                      size: 14,
                    ),
                    onDeleted: () {
                      setState(() {
                        _emails.remove(email); // Remove email on delete
                      });
                      widget.onAddEmails(_emails);
                    },
                  )),
              // TextField to add new emails
              SizedBox(
                width: 600,
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  style: const TextStyle(color: AppColors.todoTitle, fontSize: 13),
                  decoration: const InputDecoration(
                    hintText: 'Enter email',
                    contentPadding: EdgeInsets.symmetric(vertical: 12, horizontal: 4),
                    alignLabelWithHint: true,
                    filled: true,
                    isDense: true,
                    fillColor: AppColors.white,
                    border: InputBorder.none,
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                  onChanged: (input) {
                    _updateSuggestions(input);
                    // Automatically add email when a comma is typed
                    if (input.endsWith(',')) {
                      _addEmail(controller.text);
                    }
                  },
                  keyboardType: TextInputType.emailAddress,
                  onSubmitted: (input) {
                    _onSubmit();
                  },
                ),
              )
            ],
          ),
        ),
        AppText.primary(
          'Enter one or more email addresses, separated by commas.',
          fontSize: 11.0,
          color: AppColors.grey77,
        ),
        if (_suggestions.isNotEmpty) ...[
          Container(
            decoration: BoxDecoration(
              color: AppColors.greyFEF,
              borderRadius: BorderRadius.circular(4),
            ),
            child: ListTile(
              title: AppText.primary(
                _suggestions[0],
                fontSize: 13.0,
              ),
              onTap: _onSubmit,
            ),
          )
        ],
      ],
    );
  }
}
