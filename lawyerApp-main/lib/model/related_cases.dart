// model/related_case_model.dart
class RelatedCases {
  final String caseName;
  final String caseNumber;
  final String year;
  final String court;
  final String citation;
  final String relevanceAnalysis;
  final int relevance; // Percentage match (0-100)
  final List<String>? keyPoints;
  final String? judgmentSummary;
  final String? fullTextUrl;
  final DateTime? dateDecided;

  RelatedCases({
    required this.caseName,
    required this.caseNumber,
    required this.year,
    required this.court,
    required this.citation,
    required this.relevanceAnalysis,
    required this.relevance,
    this.keyPoints,
    this.judgmentSummary,
    this.fullTextUrl,
    this.dateDecided,
  });

  factory RelatedCases.fromJson(Map<String, dynamic> json) {
    return RelatedCases(
      caseName: json['caseName'] ?? '',
      caseNumber: json['caseNumber'] ?? '',
      year: json['year'] ?? '',
      court: json['court'] ?? '',
      citation: json['citation'] ?? '',
      relevanceAnalysis: json['relevanceAnalysis'] ?? '',
      relevance: json['relevance'] ?? 0,
      keyPoints: json['keyPoints'] != null ? List<String>.from(json['keyPoints']) : null,
      judgmentSummary: json['judgmentSummary'],
      fullTextUrl: json['fullTextUrl'],
      dateDecided: json['dateDecided'] != null ? DateTime.parse(json['dateDecoded']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'caseName': caseName,
      'caseNumber': caseNumber,
      'year': year,
      'court': court,
      'citation': citation,
      'relevanceAnalysis': relevanceAnalysis,
      'relevance': relevance,
      'keyPoints': keyPoints,
      'judgmentSummary': judgmentSummary,
      'fullTextUrl': fullTextUrl,
      'dateDecided': dateDecided?.toIso8601String(),
    };
  }
}