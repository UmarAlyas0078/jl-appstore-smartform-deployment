import 'package:flutter/material.dart';

import '../model/drop_down_item.dart';
import 'drop_down_menu.dart';

class OverlayDropDownWidget {
  OverlayEntry? _overlayEntry;

  void showOverlay({
    required BuildContext context,
    required GlobalKey buttonKey,
    required List<DropDownItem> items,
    required ValueChanged<DropDownItem> onItemSelect,
    bool showSubtitle = true,
    bool? isShowingError,
  }) {
    // Remove any existing overlay before adding a new one
    removeOverlay();

    // Create the overlay entry
    _overlayEntry = OverlayEntry(
      builder: (context) {
        return GestureDetector(
          onTap: removeOverlay, // Dismiss on tap outside
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final RenderBox? renderBox =
                  buttonKey.currentContext?.findRenderObject() as RenderBox?;

              if (renderBox == null) {
                // Handle the case when the button is not rendered
                return Container(); // Or return an empty SizedBox
              }

              final Offset buttonPosition =
                  renderBox.localToGlobal(Offset.zero);
              final Size buttonSize = renderBox.size;
              const double errorHeight = 16.0;

              final double topPosition =
                  buttonPosition.dy + buttonSize.height - errorHeight;

              return Stack(
                children: [
                  Positioned(
                    top: topPosition,
                    left: buttonPosition.dx,
                    // Aligns the overlay to the button's left
                    child: Material(
                      color: Colors.transparent,
                      child: Container(
                        width: buttonSize.width,
                        // Match the width of the button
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
                        child: DropDownMenuWidget(
                          width: buttonSize.width,
                          // Match dropdown width to button width
                          onItemSelect: (selectedItem) {
                            onItemSelect(selectedItem);
                            removeOverlay(); // Remove overlay once an item is selected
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
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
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
