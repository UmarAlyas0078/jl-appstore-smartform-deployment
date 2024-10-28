class ConstantsDateTime {
  static const defaultDateFormat = "dd/MM/yyyy";
}

class ConstantsAllSaleColumnKey {
  static const ruleName = 'RuleName';
  static const forms = 'Forms';
  static const customer = 'Customer';
  static const site = 'Site';
  static const jobType = 'JobType';
  static const trade = 'Trade';
  static const assets = 'Assets';
}

class PageConstants {
  static const int defaultPageNumber = 1;
  static const int defaultPageSize = 10;
}

class ApiConstants {
  /// Search place
  static String groundUrl =
      'https://maps.googleapis.com/maps/api/place/autocomplete/json';
  static String placeUrl =
      'https://maps.googleapis.com/maps/api/place/details/json';
}

class TextConstants {
  static const int maximumTextLength = 255;
  static const int maximumDescriptionLength = 4000;
}
