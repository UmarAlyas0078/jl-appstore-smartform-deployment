import 'package:direct_sale/app/utils/SizeChangeListener.dart';
import 'package:direct_sale/app/utils/sizes.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/controllers/add_direct_sale_controller.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/create_invoice_buttons.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/part_section.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/total_invoice.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app/config/app_colors.dart';
import '../../../../app/services/app_get_view_stateful.dart';
import '../widget/overlay_manager.dart';
import 'customer_form.dart';

class AddDirectSalePage extends GetStatefulWidget<AddDirectSaleController> {
  const AddDirectSalePage({super.key, required this.onNavigate});

  final void Function(String? invoiceNumber, String? invoiceId) onNavigate;

  @override
  State<AddDirectSalePage> createState() => _AddDirectSalePage();
}

class _AddDirectSalePage extends State<AddDirectSalePage> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    // Add a listener to the scroll controller
    _scrollController.addListener(() {
      OverlayManager().overlayDropDownWidget.removeOverlay();
    });
  }

  @override
  void dispose() {
    _scrollController.dispose(); // Dispose the controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizeChangeListener(
        onSizeChange: (Size newSize) {
          OverlayManager().overlayDropDownWidget.removeOverlay();
        },
        child: Padding(
          padding: const EdgeInsets.all(0),
          child: GestureDetector(
            onTap: () {
              OverlayManager().overlayDropDownWidget.removeOverlay();
            },
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          AppText.body(
                              LocaleKeys.addDirectSale_add_direct_sale.tr,
                              fontSize: 24.0,
                              fontWeight: FontWeightType.bold),
                          gapH24,
                          const CustomerForm(),
                          gapH40,
                          const PartSection(),
                          gapH50,
                          const TotalInvoice(),
                          gapH50,
                        ]),
                  ),
                  const Divider(
                    color: AppColors.greyCCC,
                    thickness: 1,
                  ),
                  Container(
                    padding: const EdgeInsets.all(24.0),
                    child: CreateInvoiceButton(
                      onCreateInvoice: () async {
                        if (await widget.controller.isInvalidCustomerForm()) {
                          return;
                        }
                        bool success = await widget.controller.createInvoice();

                        if (success) {
                          /// if create success, navigate to invoice detail
                          widget.onNavigate(
                            widget.controller.invoiceNumber,
                            widget.controller.invoiceId,
                          );
                          widget.controller.reset();
                        }
                      },
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
