import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_form_deployment/app/config/app_colors.dart';
import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/domain/entity/form_rules_entity.dart';
import 'package:smart_form_deployment/generated/locales.g.dart';
import 'package:smart_form_deployment/presentation/home/main/home_controller.dart';
import 'package:smart_form_deployment/presentation/manage_rules/manage_rules_page.dart';

import '../../../app/config/app_icon.dart';
import '../../../app/services/app_get_view_stateful.dart';
import '../../../app/services/responsive.dart';
import '../../add_rule/add_rule_page.dart';
import '../../custom_widget/draw_text_view.dart';
import '../../custom_widget/invoice_item_text.dart';
import '../../custom_widget/overlay_manager.dart';
import '../../rule_detail/rule_detail_page.dart';
import '../../widgets/app_text.dart';

class HomePage extends GetStatefulWidget<HomeController> {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with ClientModule {
  HomeController get controller => widget.controller;

  int _selectedPage = 0;
  FormRulesEntity? selectedRule;

  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      AddRulePage(
        onRuleCreated: _setDetailEntity,
      ),
      ManageRulesPage(
        onRuleCreated: _setDetailEntity,
        onAddRule: (){
          _setSelectedPage(0);
        },
      ),
      const Placeholder(),
    ];
  }

  void _setSelectedPage(int page) {
    OverlayManager().overlayDropDownWidget.removeOverlay();
    setState(() {
      _selectedPage = page;
      selectedRule = null;
    });
  }

  void _setDetailEntity(FormRulesEntity? ruleEntity) {
    if (ruleEntity == null) {
      return;
    }

    setState(() {
      selectedRule = ruleEntity;
      _selectedPage = 2;
      _pages[2] = RuleDetailPage(
        ruleEntity: ruleEntity,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(() {
        if (controller.isRedirecting.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        return Responsive(
          key: UniqueKey(), // Provide a unique key
          mobile: Center(
            child: _pages[_selectedPage], // Mobile view
          ),
          tablet: Row(
            children: [
              SizedBox(
                width: 300, // Adjust the width as needed
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    DrawTextView(
                      text: 'Smarts Form Deployment',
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
                      text: 'Add Rule',
                      icon: AppIcon.icAdd,
                      fontWeightType: FontWeightType.regular,
                      selected: _selectedPage == 0,
                      onTap: () {
                        _setSelectedPage(0);
                      },
                    ),
                    DrawTextView(
                      text: 'Manage Rules',
                      icon: AppIcon.icManage,
                      fontWeightType: FontWeightType.regular,
                      selected: _selectedPage == 1,
                      onTap: () {
                        _setSelectedPage(1);
                      },
                    ),
                    Visibility(
                      visible: selectedRule != null,
                      child: InvoiceItemText(
                        text: selectedRule?.name.toString() ?? '',
                        selected: selectedRule != null,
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
                      ),
                    ),
                    const SizedBox(height: 24),
                    DrawTextView(
                      text: LocaleKeys.txtHelp_txt_help,
                      icon: AppIcon.icHelp,
                      fontWeightType: FontWeightType.regular,
                      onTap: () {},
                    ),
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
                  child: _pages[_selectedPage], // Page content
                ),
              ),
            ],
          ),
          desktop: Row(
            children: [
              SizedBox(
                width: 280,
                height: double.infinity,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox(height: 24),
                      DrawTextView(
                        text: 'Smart Form Deployment',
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
                        text: 'Add Rule',
                        icon: AppIcon.icAdd,
                        fontWeightType: FontWeightType.regular,
                        selected: _selectedPage == 0,
                        onTap: () {
                          _setSelectedPage(0);
                        },
                      ),
                      DrawTextView(
                        text: 'Manage Rules',
                        icon: AppIcon.icManage,
                        fontWeightType: FontWeightType.regular,
                        selected: _selectedPage == 1,
                        onTap: () {
                          _setSelectedPage(1);
                        },
                      ),
                      Visibility(
                        visible: selectedRule != null,
                        child: InvoiceItemText(
                          text: selectedRule?.name.toString() ?? '',
                          selected: selectedRule != null,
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
                        ),
                      ),
                      const SizedBox(height: 24),
                      DrawTextView(
                        text: LocaleKeys.txtHelp_txt_help,
                        icon: AppIcon.icHelp,
                        fontWeightType: FontWeightType.regular,
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                width: 1.1,
                color: AppColors.black0E0,
                height: double.infinity,
              ),
              Expanded(
                child: Center(
                  child: _pages[_selectedPage], // Page content for desktop
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
