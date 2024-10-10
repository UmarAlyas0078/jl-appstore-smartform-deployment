import 'package:direct_sale/app/config/app_routes.dart';
import 'package:direct_sale/presentation/auth/auth_binding.dart';
import 'package:direct_sale/presentation/auth/auth_page.dart';
import 'package:direct_sale/presentation/home/all_sale/all_sale_page.dart';
import 'package:direct_sale/presentation/home/main/home_binding.dart';
import 'package:direct_sale/presentation/home/main/home_page.dart';
import 'package:direct_sale/presentation/invoice_detail/invoice_detail_page.dart';
import 'package:direct_sale/presentation/splash/splash_binding.dart';
import 'package:get/get.dart';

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
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.invoiceDetail,
      page: () => const InvoiceDetailPage(),
    ),
    GetPage(
      name: AppRoutes.allSale,
      page: () => const AllSalePage(),
    ),
  ];
}
