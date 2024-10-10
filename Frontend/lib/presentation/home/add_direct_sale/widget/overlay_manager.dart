import 'overlay_drop_down_widget.dart';

class OverlayManager {
  static final OverlayManager _instance = OverlayManager._internal();

  factory OverlayManager() {
    return _instance;
  }

  OverlayManager._internal();

  final OverlayDropDownWidget overlayDropDownWidget = OverlayDropDownWidget();
}
