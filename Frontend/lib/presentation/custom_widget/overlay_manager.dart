import 'custom_drop_down.dart';

class OverlayManager {
  static final OverlayManager _instance = OverlayManager._internal();

  factory OverlayManager() {
    return _instance;
  }

  OverlayManager._internal();

  final OverlayDropDownWidget overlayDropDownWidget = OverlayDropDownWidget();
}
