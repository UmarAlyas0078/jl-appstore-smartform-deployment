import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/utils/sizes.dart';
import '../../widgets/textfield/search_select_textfield.dart';
import '../../widgets/textfield/search_textfield.dart';

typedef OnSearchFilter = Function(String);
typedef OnSearchIndustry = Function(String);

class FilterSection extends StatefulWidget {
  const FilterSection({
    super.key,
    required this.onSearchFilter,
    required this.onSearchIndustry,
  });

  final OnSearchFilter onSearchFilter;
  final OnSearchIndustry onSearchIndustry;

  @override
  State<FilterSection> createState() => _FilterSectionState();
}

class _FilterSectionState extends State<FilterSection> {
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 900,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Search Forms",
                    style: TextStyle(
                      color: Color(0xff333333),
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  SearchTextField(
                    controller: _searchController,
                    onFieldSubmitted: widget.onSearchFilter,
                    height: 32,
                    hintText: 'Form Name / Ref No.',
                    prefixIcon:
                        const Icon(Icons.search, color: AppColors.grey777),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? InkWell(
                            onTap: () {
                              _searchController.clear();
                              widget.onSearchFilter('');
                            },
                            child: const Icon(
                              Icons.clear,
                              color: AppColors.grey777,
                            ),
                          )
                        : null,
                    textAlign: TextAlign.left,
                    backgroundColor: AppColors.white,
                  ),
                ],
              ),
            ),
          ),
          gapW20,
          Expanded(
            child: SearchSelectTextField(
              key: const ValueKey('option'),
              titleText: 'Industry'.tr,
              titleFontSize: 13.0,
              optionTextFontSize: 13.0,
              hintText: 'Select an option'.tr,
              onChanged: (value) {
                widget.onSearchIndustry(value);
              },
              height: 32.0,
              contentPadding:
                  const EdgeInsets.only(left: 12, top: 6, right: 36, bottom: 6),
              onPressed: () {
                widget.onSearchIndustry('');
              },
            ),
          ),
        ],
      ),
    );
  }
}
