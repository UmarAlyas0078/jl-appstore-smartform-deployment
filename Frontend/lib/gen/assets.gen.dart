/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ic-export-outline.svg
  String get icExportOutline => 'assets/icons/ic-export-outline.svg';

  /// File path: assets/icons/ic_accept_quote.png
  AssetGenImage get icAcceptQuote =>
      const AssetGenImage('assets/icons/ic_accept_quote.png');

  /// File path: assets/icons/ic_add.svg
  String get icAdd => 'assets/icons/ic_add.svg';

  /// File path: assets/icons/ic_app_icon.svg
  String get icAppIcon => 'assets/icons/ic_app_icon.svg';

  /// File path: assets/icons/ic_calendar.svg
  String get icCalendar => 'assets/icons/ic_calendar.svg';

  /// File path: assets/icons/ic_dot.svg
  String get icDot => 'assets/icons/ic_dot.svg';

  /// File path: assets/icons/ic_drag.svg
  String get icDrag => 'assets/icons/ic_drag.svg';

  /// File path: assets/icons/ic_edit_invoice.svg
  String get icEditInvoice => 'assets/icons/ic_edit_invoice.svg';

  /// File path: assets/icons/ic_expand.svg
  String get icExpand => 'assets/icons/ic_expand.svg';

  /// File path: assets/icons/ic_help.svg
  String get icHelp => 'assets/icons/ic_help.svg';

  /// File path: assets/icons/ic_information.svg
  String get icInformation => 'assets/icons/ic_information.svg';

  /// File path: assets/icons/ic_logo_jl.svg
  String get icLogoJl => 'assets/icons/ic_logo_jl.svg';

  /// File path: assets/icons/ic_logout.svg
  String get icLogout => 'assets/icons/ic_logout.svg';

  /// File path: assets/icons/ic_manage.svg
  String get icManage => 'assets/icons/ic_manage.svg';

  /// File path: assets/icons/ic_no_data.svg
  String get icNoData => 'assets/icons/ic_no_data.svg';

  /// File path: assets/icons/ic_part.svg
  String get icPart => 'assets/icons/ic_part.svg';

  /// File path: assets/icons/ic_pdf.svg
  String get icPdf => 'assets/icons/ic_pdf.svg';

  /// File path: assets/icons/ic_printer.svg
  String get icPrinter => 'assets/icons/ic_printer.svg';

  /// File path: assets/icons/ic_step_down.svg
  String get icStepDown => 'assets/icons/ic_step_down.svg';

  /// File path: assets/icons/ic_step_up.svg
  String get icStepUp => 'assets/icons/ic_step_up.svg';

  /// File path: assets/icons/ic_support.svg
  String get icSupport => 'assets/icons/ic_support.svg';

  /// File path: assets/icons/ic_wallet.svg
  String get icWallet => 'assets/icons/ic_wallet.svg';

  /// File path: assets/icons/ic_warning_error.svg
  String get icWarningError => 'assets/icons/ic_warning_error.svg';

  /// List of all assets
  List<dynamic> get values => [
        icExportOutline,
        icAcceptQuote,
        icAdd,
        icAppIcon,
        icCalendar,
        icDot,
        icDrag,
        icEditInvoice,
        icExpand,
        icHelp,
        icInformation,
        icLogoJl,
        icLogout,
        icManage,
        icNoData,
        icPart,
        icPdf,
        icPrinter,
        icStepDown,
        icStepUp,
        icSupport,
        icWallet,
        icWarningError
      ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/launch.png
  AssetGenImage get launch => const AssetGenImage('assets/images/launch.png');

  /// List of all assets
  List<AssetGenImage> get values => [launch];
}

class Assets {
  Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
