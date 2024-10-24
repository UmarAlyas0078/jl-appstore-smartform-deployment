import 'package:get/get.dart';
import 'package:smart_form_deployment/app/config/app_routes.dart';
import 'package:smart_form_deployment/presentation/auth/auth_binding.dart';
import 'package:smart_form_deployment/presentation/auth/auth_page.dart';
import 'package:smart_form_deployment/presentation/home/main/home_binding.dart';
import 'package:smart_form_deployment/presentation/home/main/home_page.dart';
import 'package:smart_form_deployment/presentation/rule_detail/rule_detail_binding.dart';
import 'package:smart_form_deployment/presentation/splash/splash_binding.dart';

import '../../presentation/add_rule/add_rule_binding.dart';
import '../../presentation/add_rule/add_rule_page.dart';
import '../../presentation/splash/splash_page.dart';

class AppPages {
  static const appInitialRoute = AppRoutes.splash;

  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.callback,
      page: () => const AuthPage(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      bindings: [
        HomeBinding(),
        RuleDetailBinding(),
      ],
    ),
    GetPage(
      name: AppRoutes.addRule,
      page: () => const AddRulePage(),
      binding: AddRuleBinding(),
    ),
  ];
}
