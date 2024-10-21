import 'package:get/get_rx/src/rx_types/rx_types.dart';

class InvoiceColumn {
  InvoiceColumn({
    required this.name,
    required this.key,
    required bool isChecked,
  }) : isChecked = RxBool(isChecked);

  String name;
  String key;
  RxBool isChecked;
}
