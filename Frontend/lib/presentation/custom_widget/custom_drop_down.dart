import 'package:flutter/material.dart';

import '../../app/config/app_enum.dart';
import '../model/drop_down_item.dart';
import 'drop_down_menu.dart';
import 'drop_down_menu_with_combo_box.dart';
import 'drop_down_menu_with_combo_box_detail.dart';

class OverlayDropDownWidget {
  OverlayEntry? _overlayEntry;

  void showOverlay({
    required BuildContext context,
    required GlobalKey buttonKey,
    required List<DropDownItem> items,
    required ItemSelectionCallback onItemSelect, // Updated to new callback type
    bool showSubtitle = true,
    bool? isShowingError,
    required MenuDropDown menu,
    required FieldKey fieldKey,
    required bool isAddRuleScreen,
  }) {
    removeOverlay();

    _overlayEntry = OverlayEntry(
      builder: (context) {
        final RenderBox? renderBox =
            buttonKey.currentContext?.findRenderObject() as RenderBox?;

        if (renderBox == null) {
          return Container();
        }

        // Get the position of the button in the global coordinate system
        final Offset buttonPosition = renderBox.localToGlobal(Offset.zero);
        final Size buttonSize = renderBox.size;

        // Get the screen dimensions
        final Size screenSize = MediaQuery.of(context).size;

        // Calculate the top position for the dropdown
        final double topPosition = (isShowingError ?? false)
            ? buttonPosition.dy + buttonSize.height - 15 // Adjust for error
            : buttonPosition.dy + buttonSize.height;

        // Calculate width, ensuring it doesn't exceed screen width
        final double dropdownWidth =
            buttonSize.width.clamp(0.0, screenSize.width - buttonPosition.dx);

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          child: Stack(
            children: [
              Positioned(
                top: topPosition,
                left: buttonPosition.dx,
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: dropdownWidth,
                    decoration: BoxDecoration(
                      color: (isShowingError ?? false)
                          ? Colors.red[100]
                          : Colors.white,
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 4), // Drop shadow effect
                        ),
                      ],
                    ),
                    child: menu == MenuDropDown.single
                        ? DropDownMenuWidget(
                            width: dropdownWidth,
                            onItemSelect: (selectedItem) {
                              onItemSelect(selectedItem, true);
                              removeOverlay();
                            },
                            items: items,
                            itemBuilder: (item) {
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 12),
                                child: showSubtitle && item.subtitle != null
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.title,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                          if (item.subtitle != null)
                                            const SizedBox(height: 4),
                                          Text(
                                            item.subtitle!,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w400,
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      )
                                    : Text(
                                        item.title,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                              );
                            },
                          )
                        : (isAddRuleScreen
                            ? DropDownMenuWithCheckboxWidget(
                                isAddRuleScreen: isAddRuleScreen,
                                fieldKey: fieldKey,
                                width: dropdownWidth,
                                onItemSelect: (selectedItem, isCheck) {
                                  onItemSelect(selectedItem,
                                      isCheck); // Pass item to parent callback
                                },
                                items: items,
                                itemBuilder: (item) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 12),
                                    child: showSubtitle && item.subtitle != null
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.title,
                                                softWrap: false,
                                                // Prevent text wrapping
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                // Truncate with ellipsis if too long
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              if (item.subtitle != null)
                                                const SizedBox(height: 4),
                                              Text(
                                                item.subtitle!,
                                                softWrap: false,
                                                // Prevent text wrapping
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                // Truncate with ellipsis if too long
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            item.title,
                                            softWrap:
                                                false, // Prevent text wrapping
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                  );
                                },
                              )
                            : DropDownMenuWithCheckboxDetailWidget(
                                isAddRuleScreen: false,
                                fieldKey: fieldKey,
                                width: dropdownWidth,
                                onItemSelect: (selectedItem, isCheck) {
                                  onItemSelect(selectedItem,
                                      isCheck); // Pass item to parent callback
                                },
                                items: items,
                                itemBuilder: (item) {
                                  return Container(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 12),
                                    child: showSubtitle && item.subtitle != null
                                        ? Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.title,
                                                softWrap: false,
                                                // Prevent text wrapping
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                // Truncate with ellipsis if too long
                                                style: const TextStyle(
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600,
                                                  color: Colors.black,
                                                ),
                                              ),
                                              if (item.subtitle != null)
                                                const SizedBox(height: 4),
                                              Text(
                                                item.subtitle!,
                                                softWrap: false,
                                                // Prevent text wrapping
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                // Truncate with ellipsis if too long
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  fontWeight: FontWeight.w400,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            ],
                                          )
                                        : Text(
                                            item.title,
                                            softWrap:
                                                false, // Prevent text wrapping
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black,
                                            ),
                                          ),
                                  );
                                },
                              )),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );

    // Insert the overlay into the screen
    Overlay.of(context).insert(_overlayEntry!);
  }

// Method to remove the overlay when it's no longer needed
  void removeOverlay() {
    if (_overlayEntry != null) {
      _overlayEntry!.remove();
      _overlayEntry = null;
    }
  }
}

enum MenuDropDown { multi, single }

typedef ItemSelectionCallback = void Function(
    DropDownItem item, bool? isChecked);
