/// Response models for the Tense Converter API.

/// API Response wrapper.
class TenseconverterResponse {
  final String status;
  final dynamic error;
  final TenseconverterData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TenseconverterResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TenseconverterResponse.fromJson(Map<String, dynamic> json) => TenseconverterResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TenseconverterData.fromJson(json['data']) : null,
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

/// Response data for the Tense Converter API.

class TenseconverterData {
  String? tense;
  String? result;
  bool? changed;

  TenseconverterData({
    this.tense,
    this.result,
    this.changed,
  });

  factory TenseconverterData.fromJson(Map<String, dynamic> json) => TenseconverterData(
      tense: json['tense'],
      result: json['result'],
      changed: json['changed'],
    );
}

class TenseconverterRequest {
  String text;
  String? tense;

  TenseconverterRequest({
    required this.text,
    this.tense,
  });

  Map<String, dynamic> toJson() => {
      'text': text,
      if (tense != null) 'tense': tense,
    };
}
