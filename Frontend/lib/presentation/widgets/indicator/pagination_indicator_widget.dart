import 'package:flutter/material.dart';

import '../../../app/config/app_colors.dart';
import '../app_text.dart';

typedef OnSelectPage = Function(int, int);

class PaginationIndicatorWidget extends StatefulWidget {
  const PaginationIndicatorWidget({
    super.key,
    required this.totalItem,
    required this.onSelectPage,
  });

  final int totalItem;
  final OnSelectPage onSelectPage;

  @override
  State<PaginationIndicatorWidget> createState() =>
      _PaginationIndicatorWidgetState();
}

class _PaginationIndicatorWidgetState extends State<PaginationIndicatorWidget> {
  final _scrollController = ScrollController();
  final List<Widget> _pageButtons = [];
  int _currentPage = 1;
  int _rowsPerPage = 10;
  int _totalPages = 0;

  @override
  void initState() {
    super.initState();
    _totalPages = (widget.totalItem / _rowsPerPage).ceil();
    _setupPaging();
  }

  void _onSelectPage(int page) {
    widget.onSelectPage(page, _rowsPerPage);
    _currentPage = page;
    _totalPages = (widget.totalItem / _rowsPerPage).ceil();

    _setupPaging();
    setState(() {});
  }

  void _onChangeRowPerPage(int? rows) {
    _rowsPerPage = rows ?? 1;

    /// Reset selected page
    _onSelectPage(1);
  }

  void _setupPaging() {
    _pageButtons.clear();
    for (int i = 1; i <= _totalPages; i++) {
      _pageButtons.add(
        GestureDetector(
          onTap: () {
            _onSelectPage(i);
          },
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(
              border: const Border(
                right: BorderSide(color: AppColors.grey90, width: 1.0),
              ),
              color: _currentPage == i
                  ? AppColors.cyanShade30
                  : Colors.transparent,
            ),
            child: Text(
              '$i',
              style: TextStyle(
                color: _currentPage == i ? Colors.white : AppColors.green8DB,
              ),
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scrollbar(
      controller: _scrollController,
      thumbVisibility: true,
      scrollbarOrientation: ScrollbarOrientation.bottom,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        controller: _scrollController,
        child: Row(
          children: [
            /// Paging
            Container(
              height: 32.0,
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.grey90,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(3.0),
              ),
              child: Row(
                children: [
                  IconButton(
                    padding: const EdgeInsets.only(left: 8),
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.keyboard_double_arrow_left,
                      size: 16,
                      color: _currentPage > 1
                          ? AppColors.green8DB
                          : AppColors.grey70,
                    ),
                    splashRadius: 20,
                    onPressed: _currentPage > 1
                        ? () {
                            _onSelectPage(1);
                          }
                        : null,
                  ),
                  IconButton(
                    padding: const EdgeInsets.only(left: 8, right: 5),
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.chevron_left,
                      size: 16,
                      color: _currentPage > 1
                          ? AppColors.green8DB
                          : AppColors.grey70,
                    ),
                    splashRadius: 20,
                    onPressed: _currentPage > 1
                        ? () {
                            _onSelectPage(_currentPage - 1);
                          }
                        : null,
                  ),
                  Row(children: _pageButtons),
                  IconButton(
                    padding: const EdgeInsets.only(left: 5, right: 8),
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: _currentPage < _totalPages
                          ? AppColors.green8DB
                          : AppColors.grey70,
                    ),
                    splashRadius: 20,
                    onPressed: _currentPage < _totalPages
                        ? () {
                            _onSelectPage(_currentPage + 1);
                          }
                        : null,
                  ),
                  IconButton(
                    padding: const EdgeInsets.only(right: 8),
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.keyboard_double_arrow_right,
                      size: 16,
                      color: _currentPage < _totalPages
                          ? AppColors.green8DB
                          : AppColors.grey70,
                    ),
                    splashRadius: 20,
                    onPressed: _currentPage < _totalPages
                        ? () {
                            _onSelectPage(_totalPages);
                          }
                        : null,
                  ),
                ],
              ),
            ),

            /// Page control
            Container(
              height: 32.0,
              margin: const EdgeInsets.only(top: 12, bottom: 12, right: 12),
              padding: const EdgeInsets.only(left: 12.0, right: 8.0),
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.grey90,
                  width: 1.0,
                ),
                borderRadius: BorderRadius.circular(3.0),
              ),
              child: DropdownButton<int>(
                focusColor: Colors.transparent,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.normal,
                  fontFamily: FontFamilyType.openSan.name(),
                ),
                padding: EdgeInsets.zero,
                value: _rowsPerPage,
                underline: const SizedBox.shrink(),
                icon: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8.0),
                      height: 32.0,
                      width: 1.0,
                      color: AppColors.grey90, // Color of the line
                    ),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
                onChanged: (int? newValue) {
                  _onChangeRowPerPage(newValue);
                },
                items: [5, 10, 20, 50].map<DropdownMenuItem<int>>((int value) {
                  return DropdownMenuItem<int>(
                    value: value,
                    child: Padding(
                      padding: EdgeInsets.zero,
                      child: AppText.primary(
                        '$value Result per page',
                        color: AppColors.todoTitle,
                        fontSize: 13.0,
                        fontWeight: FontWeightType.regular,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
