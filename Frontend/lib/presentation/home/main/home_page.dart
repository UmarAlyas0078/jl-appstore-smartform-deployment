import 'package:direct_sale/app/config/app_colors.dart';
import 'package:direct_sale/app/config/app_config.dart';
import 'package:direct_sale/di/client_module.dart';
import 'package:direct_sale/generated/locales.g.dart';
import 'package:direct_sale/presentation/home/add_direct_sale/ui/add_direct_sale_page.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_controller.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_page.dart';
import 'package:direct_sale/presentation/home/custom_widget/invoice_item_text.dart';
import 'package:direct_sale/presentation/home/main/home_controller.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_page.dart';
import 'package:direct_sale/presentation/widgets/app_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/config/app_icon.dart';
import '../../../app/services/app_get_view_stateful.dart';
import '../add_direct_sale/widget/overlay_manager.dart';
import '../custom_widget/draw_text_view.dart';

class HomePage extends GetStatefulWidget<HomeController> {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with ClientModule {
  HomeController get controller => widget.controller;

  int _selectedPage = 0;
  String schemeMail = 'mailto';
  String emailSupportTeam = 'support@joblogic.com';

  late List<Widget> _pages;
  var selectedInvoiceId = "";
  var selectedInvoiceNumber = "";

  @override
  void initState() {
    super.initState();
    _pages = [
      AddDirectSalePage(onNavigate: _setInvoiceDetailPage),
      AllSalePage(
        onNavigate: _setInvoiceDetailPage,
        onDirectSale: () {
          _setSelectedPage(0);
        },
      ),
      const Placeholder(), // Placeholder for InvoiceDetailPage initially
    ];
  }

  void _setInvoiceDetailPage(String? invoiceNumber, String? invoiceId) {
    if (invoiceNumber == null ||
        invoiceNumber.isEmpty ||
        invoiceId == null ||
        invoiceId.isEmpty) {
      return;
    }

    setState(() {
      selectedInvoiceNumber = invoiceNumber;
      selectedInvoiceId = invoiceId;
      _selectedPage = 2;
      _pages[2] = InvoiceDetailPage(
        invoiceNumber: selectedInvoiceNumber,
        invoiceId: selectedInvoiceId,
        onDeleteInvoice: () async {
          final controller = Get.find<AllSaleController>();
          await controller.deleteInvoice(invoiceId);
          _setSelectedPage(1);
        },
      );
    });
  }

  void _setSelectedPage(int page) {
    setState(() {
      _selectedPage = page;
      _resetSelectedInvoiceId();
    });
  }

  void _resetSelectedInvoiceId() {
    selectedInvoiceNumber = "";
  }

  Future<void> _launchURL() async {
    final Uri url = Uri.parse(AppConfig.shared.urlAppOverview);
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  Future<void> _sendEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: schemeMail,
      path: emailSupportTeam, // Recipient email address
      query: Uri.encodeFull(''), // Optional query subject and content of email
    );

    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    } else {
      throw 'Could not launch $emailLaunchUri'; // Handle errors
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isSmallScreen = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      drawer: isSmallScreen
          ? Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: <Widget>[
                  ListTile(
                    leading: AppIcon.icJoblogic.widget(),
                    title: mobileMenuItem(
                        LocaleKeys.txtDirectSales_txt_direct_sales),
                    onTap: () {
                      _setSelectedPage(0);
                      Navigator.pop(context); // Close drawer after selection
                    },
                  ),
                  ListTile(
                    leading: AppIcon.icAdd.widget(),
                    title: mobileMenuItem(
                        LocaleKeys.txtAddDirectSale_txt_add_direct_sale),
                    onTap: () {
                      _setSelectedPage(0);
                      Navigator.pop(context); // Close drawer after selection
                    },
                  ),
                  ListTile(
                    leading: AppIcon.icWallet.widget(),
                    title: mobileMenuItem(LocaleKeys.txtAllSales_txt_all_sales),
                    onTap: () {
                      OverlayManager().overlayDropDownWidget.removeOverlay();
                      _setSelectedPage(1);
                      Navigator.pop(context); // Close drawer after selection
                    },
                  ),
                  ListTile(
                    leading: AppIcon.icHelp.widget(),
                    title: mobileMenuItem(LocaleKeys.txtHelp_txt_help),
                    onTap: () {
                      _launchURL();
                      Navigator.pop(context); // Close drawer after action
                    },
                  ),
                  ListTile(
                    leading: AppIcon.icSupport.widget(),
                    title: mobileMenuItem(LocaleKeys.txtSupport_txt_support),
                    onTap: () {
                      _sendEmail();
                      Navigator.pop(context); // Close drawer after action
                    },
                  ),
                ],
              ),
            )
          : null,
      body: Obx(() {
        if (controller.isRedirecting.value) {
          return const Center(
              child:
                  CircularProgressIndicator()); // Show a loading indicator while redirecting
        }
        return isSmallScreen
            ? Center(
                child: _pages[_selectedPage],
              )
            : Row(
                children: [
                  SizedBox(
                    width: 250, // Adjust the width as needed
                    child: Column(
                      children: [
                        const SizedBox(height: 24),
                        DrawTextView(
                          text: LocaleKeys.txtDirectSales_txt_direct_sales,
                          icon: AppIcon.icAppIcon,
                          iconWidth: 32,
                          iconHeight: 32,
                          fontWeightType: FontWeightType.semiBold,
                          onTap: () {
                            _setSelectedPage(0);
                          },
                        ),
                        const SizedBox(height: 12),
                        DrawTextView(
                            text:
                                LocaleKeys.txtAddDirectSale_txt_add_direct_sale,
                            icon: AppIcon.icAdd,
                            fontWeightType: FontWeightType.regular,
                            selected: _selectedPage == 0,
                            onTap: () {
                              _setSelectedPage(0);
                            }),
                        DrawTextView(
                          text: LocaleKeys.txtAllSales_txt_all_sales,
                          icon: AppIcon.icWallet,
                          fontWeightType: FontWeightType.regular,
                          selected: _selectedPage == 1,
                          onTap: () {
                            OverlayManager()
                                .overlayDropDownWidget
                                .removeOverlay();
                            _setSelectedPage(1);
                          },
                        ),
                        Visibility(
                          visible: selectedInvoiceNumber.isNotEmpty,
                          child: InvoiceItemText(
                            text: selectedInvoiceNumber,
                            selected: selectedInvoiceNumber.isNotEmpty,
                            onTap: () {},
                          ),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Container(
                              height: 1.1,
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.black0E0),
                              ),
                            )),
                        const SizedBox(height: 24),
                        DrawTextView(
                            text: LocaleKeys.txtHelp_txt_help,
                            icon: AppIcon.icHelp,
                            fontWeightType: FontWeightType.regular,
                            onTap: () {
                              _launchURL();
                            }),
                      ],
                    ),
                  ),
                  Container(
                    width: 1.1,
                    color: AppColors.black0E0,
                    height: double.infinity,
                  ),
                  Expanded(
                    child: Center(
                      child: _pages[_selectedPage],
                    ),
                  ),
                ],
              );
      }),
    );
  }

  Widget mobileMenuItem(String title) {
    return AppText.primary(
      title.tr,
      fontWeight: FontWeightType.semiBold,
      color: AppColors.black333,
      fontSize: 13.0,
    );
  }
}
