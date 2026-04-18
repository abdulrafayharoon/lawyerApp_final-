class CaseReference {
  final String id;
  final String caseName;
  final String citation;
  final String court;
  final int year;
  final String relevance;
  final String similarity;
  final String summary;
  final List<String> keyPoints;
  final String fullTextUrl;
  final String jurisdiction;

  CaseReference({
    required this.id,
    required this.caseName,
    required this.citation,
    required this.court,
    required this.year,
    required this.relevance,
    required this.similarity,
    required this.summary,
    required this.keyPoints,
    required this.fullTextUrl,
    required this.jurisdiction,
  });

  factory CaseReference.fromJson(Map<String, dynamic> json) {
    return CaseReference(
      id: json['id'] ?? '',
      caseName: json['caseName'] ?? '',
      citation: json['citation'] ?? '',
      court: json['court'] ?? '',
      year: json['year'] ?? 0,
      relevance: json['relevance'] ?? 'Medium',
      similarity: json['similarity'] ?? '0%',
      summary: json['summary'] ?? '',
      keyPoints: List<String>.from(json['keyPoints'] ?? []),
      fullTextUrl: json['fullTextUrl'] ?? '',
      jurisdiction: json['jurisdiction'] ?? '',
    );
  }
}