/// Response models for the Domain Rank API.

/// API Response wrapper.
class DomainrankResponse {
  final String status;
  final dynamic error;
  final DomainrankData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  DomainrankResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory DomainrankResponse.fromJson(Map<String, dynamic> json) => DomainrankResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? DomainrankData.fromJson(json['data']) : null,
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

/// Response data for the Domain Rank API.

class DomainrankData {
  String? domain;
  bool? ranked;
  num? rank;
  String? rankBand;
  num? percentile;
  num? pageRankPosition;
  num? hostsCrawled;
  num? linkRank;
  num? linkRankPrevious;
  num? linkRankChange;
  num? tldRank;
  num? referringSubnets;
  num? referringIps;
  num? rankedDomains;
  DomainrankDataDataasof? dataAsOf;

  DomainrankData({
    this.domain,
    this.ranked,
    this.rank,
    this.rankBand,
    this.percentile,
    this.pageRankPosition,
    this.hostsCrawled,
    this.linkRank,
    this.linkRankPrevious,
    this.linkRankChange,
    this.tldRank,
    this.referringSubnets,
    this.referringIps,
    this.rankedDomains,
    this.dataAsOf,
  });

  factory DomainrankData.fromJson(Map<String, dynamic> json) => DomainrankData(
      domain: json['domain'],
      ranked: json['ranked'],
      rank: json['rank'],
      rankBand: json['rankBand'],
      percentile: json['percentile'],
      pageRankPosition: json['pageRankPosition'],
      hostsCrawled: json['hostsCrawled'],
      linkRank: json['linkRank'],
      linkRankPrevious: json['linkRankPrevious'],
      linkRankChange: json['linkRankChange'],
      tldRank: json['tldRank'],
      referringSubnets: json['referringSubnets'],
      referringIps: json['referringIps'],
      rankedDomains: json['rankedDomains'],
      dataAsOf: json['dataAsOf'] != null ? DomainrankDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class DomainrankDataDataasof {
  String? webGraph;
  String? webGraphDate;
  String? linkRank;

  DomainrankDataDataasof({
    this.webGraph,
    this.webGraphDate,
    this.linkRank,
  });

  factory DomainrankDataDataasof.fromJson(Map<String, dynamic> json) => DomainrankDataDataasof(
      webGraph: json['webGraph'],
      webGraphDate: json['webGraphDate'],
      linkRank: json['linkRank'],
    );
}

class DomainrankRequest {
  String domain;

  DomainrankRequest({
    required this.domain,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
    };
}
