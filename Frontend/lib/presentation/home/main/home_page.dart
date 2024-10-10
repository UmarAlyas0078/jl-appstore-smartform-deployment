import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/app/config/app_config.dart';
import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/generated/locales.g.dart';
import 'package:smart_form_deployment/presentation/home/main/home_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/config/app_icon.dart';
import '../../../app/services/app_get_view_stateful.dart';
import '../../custom_widget/draw_text_view.dart';
import '../../custom_widget/invoice_item_text.dart';
import '../../widgets/app_text.dart';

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

  @override
  void initState() {
    super.initState();
    _pages = [
      const Placeholder(), // Placeholder for InvoiceDetailPage initially
    ];
  }

  void _setSelectedPage(int page) {
    setState(() {
      _selectedPage = page;
    });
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
                          onTap: () {},
                        ),
                        Visibility(
                          visible: true,
                          child: InvoiceItemText(
                            text: "AAAA",
                            selected: false,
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
}
