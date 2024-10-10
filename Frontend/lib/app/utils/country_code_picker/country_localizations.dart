import 'package:flutter/material.dart';

import 'strings/ar.dart';
import 'strings/bg.dart';
import 'strings/ca.dart';
import 'strings/cn.dart';
import 'strings/cs.dart';
import 'strings/de.dart';
import 'strings/en.dart';
import 'strings/es.dart';
import 'strings/et.dart';
import 'strings/fr.dart';
import 'strings/gr.dart';
import 'strings/he.dart';
import 'strings/hr.dart';
import 'strings/ht.dart';
import 'strings/id.dart';
import 'strings/it.dart';
import 'strings/ja.dart';
import 'strings/ko.dart';
import 'strings/ku.dart';
import 'strings/lt.dart';
import 'strings/lv.dart';
import 'strings/nb.dart';
import 'strings/nl.dart';
import 'strings/nn.dart';
import 'strings/np.dart';
import 'strings/pl.dart';
import 'strings/pt.dart';
import 'strings/ro.dart';
import 'strings/ru.dart';
import 'strings/sk.dart';
import 'strings/tr.dart';
import 'strings/tw.dart';
import 'strings/uk.dart';

class CountryLocalizations {
  final Locale locale;

  CountryLocalizations(this.locale);

  /// The `CountryLocalizations` from the closest [Localizations] instance
  /// that encloses the given context.
  ///
  /// This method is just a convenient shorthand for:
  /// `Localizations.of<CountryLocalizations>(context, CountryLocalizations)`.
  ///
  /// References to the localized resources defined by this class are typically
  /// written in terms of this method. For example:
  ///
  /// ```dart
  /// CountryLocalizations.of(context).countryName(countryCode: country.countryCode),
  /// ```
  static CountryLocalizations? of(BuildContext context) {
    return Localizations.of<CountryLocalizations>(
      context,
      CountryLocalizations,
    );
  }

  /// A [LocalizationsDelegate] that uses [_CountryLocalizationsDelegate.load]
  /// to create an instance of this class.
  static const LocalizationsDelegate<CountryLocalizations> delegate =
      _CountryLocalizationsDelegate();

  /// The localized country name for the given country code.
  String? countryName({required String countryCode}) {
    switch (locale.languageCode) {
      case 'zh':
        switch (locale.scriptCode) {
          case 'Hant':
            return tw[countryCode];
          case 'Hans':
          default:
            return cn[countryCode];
        }
      case 'el':
        return gr[countryCode];
      case 'es':
        return es[countryCode];
      case 'et':
        return et[countryCode];
      case 'he':
        return he[countryCode];
      case 'pt':
        return pt[countryCode];
      case 'nb':
        return nb[countryCode];
      case 'nn':
        return nn[countryCode];
      case 'uk':
        return uk[countryCode];
      case 'pl':
        return pl[countryCode];
      case 'tr':
        return tr[countryCode];
      case 'ro':
        return ro[countryCode];
      case 'ru':
        return ru[countryCode];
      case 'sk':
        return sk[countryCode];
      case 'hi':
      case 'ne':
        return np[countryCode];
      case 'ar':
        return ar[countryCode];
      case 'bg':
        return bg[countryCode];
      case 'ku':
        return ku[countryCode];
      case 'hr':
        return hr[countryCode];
      case 'ht':
        return ht[countryCode];
      case 'fr':
        return fr[countryCode];
      case 'de':
        return de[countryCode];
      case 'lv':
        return lv[countryCode];
      case 'lt':
        return lt[countryCode];
      case 'nl':
        return nl[countryCode];
      case 'it':
        return it[countryCode];
      case 'ko':
        return ko[countryCode];
      case 'ja':
        return ja[countryCode];
      case 'id':
        return id[countryCode];
      case 'cs':
        return cs[countryCode];
      case 'ca':
        return ca[countryCode];
      case 'en':
      default:
        return en[countryCode];
    }
  }
}

class _CountryLocalizationsDelegate
    extends LocalizationsDelegate<CountryLocalizations> {
  const _CountryLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return [
      'en',
      'ar',
      'bg',
      'ku',
      'zh',
      'el',
      'es',
      'et',
      'he',
      'pl',
      'pt',
      'nb',
      'nn',
      'ro',
      'ru',
      'sk',
      'uk',
      'hi',
      'ne',
      'tr',
      'hr',
      'ht',
      'fr',
      'de',
      'lt',
      'lv',
      'nl',
      'it',
      'ko',
      'ja',
      'id',
      'cs',
      'ca'
    ].contains(locale.languageCode);
  }

  @override
  Future<CountryLocalizations> load(Locale locale) {
    final CountryLocalizations localizations = CountryLocalizations(locale);
    return Future.value(localizations);
  }

  @override
  bool shouldReload(_CountryLocalizationsDelegate old) => false;
}
