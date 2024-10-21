import 'package:flutter/widgets.dart';
import 'app_image.dart';

abstract class AppIcon {
  AppIcon._();

  static const String _assetPath = "assets/icons/";

  static AppIconBuilder get iconNoData =>
      AppIconBuilder('${_assetPath}ic_no_data.svg');

  static AppIconBuilder get icAppIcon =>
      AppIconBuilder('${_assetPath}ic_app_icon.svg');

  static AppIconBuilder get icEditInvoice =>
      AppIconBuilder('${_assetPath}ic_edit_invoice.svg');

  static AppIconBuilder get icPrinter =>
      AppIconBuilder('${_assetPath}ic_printer.svg');

  static AppIconBuilder get icJoblogic =>
      AppIconBuilder('${_assetPath}ic_logo_jl.svg');

  static AppIconBuilder get icAdd => AppIconBuilder('${_assetPath}ic_add.svg');

  static AppIconBuilder get icWallet =>
      AppIconBuilder('${_assetPath}ic_wallet.svg');

  static AppIconBuilder get icHelp =>
      AppIconBuilder('${_assetPath}ic_help.svg');

  static AppIconBuilder get icSupport =>
      AppIconBuilder('${_assetPath}ic_support.svg');

  static AppIconBuilder get icDot => AppIconBuilder('${_assetPath}ic_dot.svg');

  static AppIconBuilder get icLogOut =>
      AppIconBuilder('${_assetPath}ic_logout.svg');

  static AppIconBuilder get iconExport =>
      AppIconBuilder('${_assetPath}ic_export_outline.svg');

  static AppIconBuilder get iconCalendar =>
      AppIconBuilder('${_assetPath}ic_calendar.svg');

  static AppIconBuilder get iconExpand =>
      AppIconBuilder('${_assetPath}ic_expand.svg');

  static AppIconBuilder get iconPart =>
      AppIconBuilder('${_assetPath}ic_part.svg');

  static AppIconBuilder get iconStepUp =>
      AppIconBuilder('${_assetPath}ic_step_up.svg');

  static AppIconBuilder get iconStepDown =>
      AppIconBuilder('${_assetPath}ic_step_down.svg');

  static AppIconBuilder get iconDrag =>
      AppIconBuilder('${_assetPath}ic_drag.svg');

  static AppIconBuilder get icPdf => AppIconBuilder('${_assetPath}ic_pdf.svg');

  static AppIconBuilder get icManage =>
      AppIconBuilder('${_assetPath}ic_manage.svg');

  static AppIconBuilder get icInformation =>
      AppIconBuilder('${_assetPath}ic_information.svg');

  static AppIconBuilder get icWarningError =>
      AppIconBuilder('${_assetPath}ic_warning_error.svg');
}

class AppIconBuilder {
  final String assetPath;

  AppIconBuilder(this.assetPath);

  Widget widget({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    Alignment alignment = Alignment.center,
    Color? color,
    BorderRadius? borderRadius,
    Widget? placeholder,
    String? errorImageUrl,
    int? memCacheHeight,
  }) {
    return ImageBuilder(
      assetPath,
      key: key,
      width: width,
      height: height,
      fit: fit,
      color: color,
      alignment: alignment,
      placeholder: placeholder,
      errorImageUrl: errorImageUrl,
      memCacheHeight: memCacheHeight,
    );
  }
}
