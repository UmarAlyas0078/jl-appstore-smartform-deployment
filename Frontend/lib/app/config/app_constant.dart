class ConstantsDateTime {
  static const defaultDateFormat = "dd/MM/yyyy";
}

class ConstantsAllSaleColumnKey {
  static const invoiceNumber = 'InvoiceNumber';
  static const customerName = 'CustomerName';
  static const siteName = 'SiteName';
  static const invoiceTo = 'InvoiceTo';
  static const dateRaised = 'DateRaised';
  static const vatAmount = 'VatAmount';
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
