import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/widget/custom_app_switch.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_colors.dart';
import '../../../../app/services/app_get_view_stateful.dart';
import '../../../widgets/app_text.dart';
import '../../../widgets/button/primary_button.dart';
import '../controllers/add_direct_sale_controller.dart';

class AddPartHeader extends GetStatefulWidget<AddDirectSaleController> {
  final Color deleteIconColor;
  final String partName;

  final ValueChanged<bool> onSwitchChanged;

  const AddPartHeader({
    super.key,
    required this.deleteIconColor,
    required this.onSwitchChanged,
    required this.partName,
  });

  @override
  State<StatefulWidget> createState() {
    return _StatePartHeader();
  }
}

class _StatePartHeader extends State<AddPartHeader> {
  final GlobalKey _deleteButtonKey =
      GlobalKey(); // GlobalKey to get button position
  late OverlayEntry _overlayEntry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 32,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            AppText.primary(widget.partName,
                fontSize: 16, fontWeight: FontWeightType.semiBold),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                Obx(() => CustomAppSwitch(
                    outerWidth: 40.0,
                    outerHeight: 20.0,
                    innerWidth: 16.0,
                    innerHeight: 16.0,
                    leftOffset: 22.0,
                    offset: 2,
                    switchRadius: 16,
                    activeColor: AppColors.green9A5,
                    inactiveColor: AppColors.grey70,
                    value: widget
                        .controller.addUsePartFromLibrarySwitchStatus.value,
                    onChanged: (v) {
                      widget.onSwitchChanged(v);
                    })),
                gapW8,
                SizedBox(
                  height: 20.0,
                  child: AppText.primary(
                      LocaleKeys.addDirectSale_use_part_from_library.tr,
                      fontSize: 14,
                      fontWeight: FontWeightType.semiBold),
                ),
                gapW32,
                // Delete button
                GestureDetector(
                  key: _deleteButtonKey,
                  onTap: () {
                    // showOverlay(context);
                  },
                  child: SizedBox(
                      height: 20.0,
                      child: Icon(Icons.delete,
                          size: 16.0, color: widget.deleteIconColor)),
                ),
              ],
            ),
          ],
        ));
  }

  void showOverlay(BuildContext context) {
    final RenderBox renderBox =
        _deleteButtonKey.currentContext?.findRenderObject() as RenderBox;
    final Offset buttonPosition =
        renderBox.localToGlobal(Offset.zero); // Get button's global position

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
          top: buttonPosition.dy - 90,
          left: buttonPosition.dx - 190,
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.fromLTRB(12.0, 8.0, 12.0, 8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.grey90,
                      blurRadius: 6.0,
                      spreadRadius: 2.0,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    AppText.primary(
                      LocaleKeys.addDirectSale_delete_this_part.tr,
                      fontWeight: FontWeightType.regular,
                      fontSize: 13.0,
                      textAlign: TextAlign.center,
                    ),
                    gapH12,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: <Widget>[
                        PrimaryButton(
                            title: LocaleKeys.txtCancel_txt_cancel.tr,
                            height: 32.0,
                            width: 80.0,
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.greyFEF,
                            textColor: AppColors.todoDesc,
                            radius: 4,
                            onPressed: () {
                              removeOverlay();
                            }),
                        gapW12,
                        PrimaryButton(
                            title: LocaleKeys.txtDelete_txt_delete.tr,
                            height: 32.0,
                            width: 80.0,
                            fontSize: 14.0,
                            fontWeight: FontWeightType.regular,
                            color: AppColors.red513,
                            textColor: AppColors.white,
                            radius: 4,
                            onPressed: () {
                              removeOverlay();
                            }),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: -9, // Positioning the triangle just outside the box
                left: 190,
                child: CustomPaint(
                  size: const Size(18, 9),
                  painter: TrianglePainter(),
                ),
              ),
            ],
          )),
    );

    Overlay.of(context).insert(_overlayEntry);
  }

  void removeOverlay() {
    _overlayEntry.remove();
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
