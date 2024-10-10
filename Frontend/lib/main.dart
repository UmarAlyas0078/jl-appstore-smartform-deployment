import 'package:smart_form_deployment/app/config/app_pages.dart';
import 'package:smart_form_deployment/app/services/app_storage.dart';
import 'package:smart_form_deployment/app/services/localization_service.dart';
import 'package:smart_form_deployment/app/utils/global.dart';
import 'package:smart_form_deployment/generated/locales.g.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/config/app_config.dart';
import 'app/environments/environment.dart';
import 'web_plugin_registrant.dart' as web_plugins;

void main() async {
  web_plugins.configureApp();
  // Init widgets
  WidgetsFlutterBinding.ensureInitialized();
  await AppStorage.instance.ensureInitialized();
  // Init environment
  String environment = const String.fromEnvironment(
    'ENV',
    // defaultValue: AppService().savedEnv ?? Environment.liv,
    defaultValue: Environment.dev,
  );
  // Init config for app based on environment
  AppConfig(env: Environment.getConfigEnvironment(environment));
  runApp(const SmartFormDeployment());
}

class SmartFormDeployment extends StatelessWidget {
  const SmartFormDeployment({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
        translationsKeys: AppTranslation.translations,
        debugShowCheckedModeBanner: false,
        locale: LocalizationService.locale,
        initialRoute: AppPages.appInitialRoute,
        getPages: AppPages.pages,
        theme: primaryTheme,
        navigatorObservers: [navigationObserver],
        scaffoldMessengerKey: rootScaffoldMessengerKey,
        navigatorKey: navigatorKey);
  }
}
