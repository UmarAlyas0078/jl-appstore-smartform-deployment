import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/config/app_colors.dart';
import '../../../app/config/app_icon.dart';
import '../../widgets/app_text.dart';

class AccountView extends StatefulWidget {
  final String nameAccount;
  final VoidCallback onLogOutTap;

  const AccountView(
      {super.key, required this.nameAccount, required this.onLogOutTap});

  @override
  _AccountViewState createState() => _AccountViewState();
}

class _AccountViewState extends State<AccountView> {
  final GlobalKey _widgetKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Container(
      key: _widgetKey,
      child: GestureDetector(
          onTap: () {
            RenderBox renderBox =
                _widgetKey.currentContext?.findRenderObject() as RenderBox;
            final Offset widgetOffset = renderBox.localToGlobal(Offset.zero);
            final Size widgetSize = renderBox.size;
            final Offset dialogPosition =
                widgetOffset + Offset(0, widgetSize.height);
            showLogoutDialog(context, dialogPosition);
          },
          child: Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                  shape: BoxShape.circle, color: AppColors.cyanShade20),
              child: Center(
                child: AppText.regular(widget.nameAccount.tr,
                    color: AppColors.white),
              ))),
    );
  }

  void showLogoutDialog(BuildContext context, Offset position) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Stack(
          children: <Widget>[
            Positioned(
              left: position.dx - 230,
              top: position.dy,
              child: Material(
                color: Colors.transparent,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  // Adjust radius as needed
                  child: Container(
                    color: AppColors.white,
                    child: _buildDialogContent(context),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDialogContent(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      width: 250,
      height: 100,
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppColors.cyanShade20),
                  child: Center(
                    child: AppText.regular(widget.nameAccount.tr,
                        color: AppColors.white),
                  )),
              gapW8,
              AppText.regular('Amelia White'.tr,
                  fontWeight: FontWeightType.semiBold),
            ],
          ),
          gapH16,
          GestureDetector(
            onTap: () {
              widget.onLogOutTap();
            },
            child: Row(
              children: <Widget>[
                gapW8,
                AppIcon.icLogOut.widget(width: 16, height: 16),
                gapW8,
                AppText.regular(LocaleKeys.txtLogOut_txt_log_out.tr)
              ],
            ),
          )
        ],
      ),
    );
  }
}
