import 'package:flutter/material.dart';
import 'package:smart_form_deployment/domain/entity/industry_entity.dart';
import 'package:smart_form_deployment/presentation/add_rule/add_form/search_industry_widget.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/utils/sizes.dart';
import '../../widgets/textfield/search_textfield.dart';

typedef OnSearchFilter = Function(String);
typedef OnSearchIndustry = Function(String);
typedef OnSearchByIndustries = Function(List<IndustryEntity>);

class FilterSection extends StatefulWidget {
  const FilterSection({
    super.key,
    required this.onSearchFilter,
    required this.onSearchIndustry,
    required this.onSearchByIndustries,
    required this.industries,
  });

  final OnSearchFilter onSearchFilter;
  final OnSearchIndustry onSearchIndustry;
  final OnSearchByIndustries onSearchByIndustries;
  final List<IndustryEntity> industries;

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
            child: SearchIndustryWidget(
              industries: widget.industries,
              onSearchByIndustries: widget.onSearchByIndustries,
              onSearchIndustry: widget.onSearchIndustry,
            ),
          ),
        ],
      ),
    );
  }
}
