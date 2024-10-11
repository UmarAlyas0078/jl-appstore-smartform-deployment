import 'package:get/get.dart';
import 'package:smart_form_deployment/di/client_module.dart';
import 'package:smart_form_deployment/domain/usecase/get_user_detail_use_case.dart';

import '../../../app/services/app_storage.dart';

class HomeController extends GetxController with ClientModule {
  HomeController();

  var showSuccessMessage = false.obs;
  var isRedirecting = false.obs;

}
