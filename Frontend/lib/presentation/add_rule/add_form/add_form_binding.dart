import 'package:get/get.dart';

import 'add_form_controller.dart';

class AddFormBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(()=>AddFormController());
  }
}
