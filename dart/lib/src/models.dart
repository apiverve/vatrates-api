/// Response models for the VAT Rates API.

/// API Response wrapper.
class VatratesResponse {
  final String status;
  final dynamic error;
  final VatratesData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VatratesResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VatratesResponse.fromJson(Map<String, dynamic> json) => VatratesResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VatratesData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the VAT Rates API.

class VatratesData {
  String? country;
  String? countryName;
  String? currency;
  String? effectiveFrom;
  VatratesDataRates? rates;
  dynamic exception;

  VatratesData({
    this.country,
    this.countryName,
    this.currency,
    this.effectiveFrom,
    this.rates,
    this.exception,
  });

  factory VatratesData.fromJson(Map<String, dynamic> json) => VatratesData(
      country: json['country'],
      countryName: json['countryName'],
      currency: json['currency'],
      effectiveFrom: json['effectiveFrom'],
      rates: json['rates'] != null ? VatratesDataRates.fromJson(json['rates']) : null,
      exception: json['exception'],
    );
}

class VatratesDataRates {
  num? standard;
  num? reduced;
  dynamic reduced2;
  dynamic superReduced;
  dynamic parking;

  VatratesDataRates({
    this.standard,
    this.reduced,
    this.reduced2,
    this.superReduced,
    this.parking,
  });

  factory VatratesDataRates.fromJson(Map<String, dynamic> json) => VatratesDataRates(
      standard: json['standard'],
      reduced: json['reduced'],
      reduced2: json['reduced2'],
      superReduced: json['superReduced'],
      parking: json['parking'],
    );
}

class VatratesRequest {
  String country;
  String? date;
  String? postcode;

  VatratesRequest({
    required this.country,
    this.date,
    this.postcode,
  });

  Map<String, dynamic> toJson() => {
      'country': country,
      if (date != null) 'date': date,
      if (postcode != null) 'postcode': postcode,
    };
}
