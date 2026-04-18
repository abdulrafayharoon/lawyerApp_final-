class AISuggestion {
  final String id;
  final String caseId;
  final String title;
  final String description;
  final String type;
  final String? source;
  final String? confidence;
  final DateTime? generatedAt;
  final List<String>? tags;

  AISuggestion({
    required this.id,
    required this.caseId,
    required this.title,
    required this.description,
    required this.type,
    this.source,
    this.confidence,
    this.generatedAt,
    this.tags,
  });

  factory AISuggestion.fromJson(Map<String, dynamic> json) {
    return AISuggestion(
      id: json['id'] ?? '',
      caseId: json['caseId'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      type: json['type'] ?? '',
      source: json['source'],
      confidence: json['confidence'],
      generatedAt: json['generatedAt'] != null ? DateTime.parse(json['generatedAt']) : null,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'caseId': caseId,
      'title': title,
      'description': description,
      'type': type,
      'source': source,
      'confidence': confidence,
      'generatedAt': generatedAt?.toIso8601String(),
      'tags': tags,
    };
  }
}
class HearingModel {
  String clientName;
  DateTime date;
  String time;
  String courtRoom;
  String judgeName;

  HearingModel({
    required this.clientName,
    required this.date,
    required this.time,
    this.courtRoom = '',
    this.judgeName = '',
  });
}