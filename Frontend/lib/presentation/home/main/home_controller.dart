import 'package:get/get.dart';
import 'package:smart_form_deployment/di/client_module.dart';

class HomeController extends GetxController with ClientModule {
  HomeController();

  var showSuccessMessage = false.obs;
  var isRedirecting = false.obs;

}
