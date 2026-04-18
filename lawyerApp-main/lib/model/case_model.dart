class Case {
  final String id;
  final String clientName;
  final String caseType;
  final DateTime nextHearing;
  final String status;
  final double progress;
  final String? caseNumber;
  final String? description;

  Case({
    required this.id,
    required this.clientName,
    required this.caseType,
    required this.nextHearing,
    required this.status,
    required this.progress,
    this.caseNumber,
    this.description,
  });

  factory Case.fromJson(Map<String, dynamic> json) {
    return Case(
      id: json['id'] ?? '',
      clientName: json['clientName'] ?? '',
      caseType: json['caseType'] ?? '',
      nextHearing: DateTime.parse(json['nextHearing']),
      status: json['status'] ?? 'Active',
      progress: (json['progress'] ?? 0.0).toDouble(),
      caseNumber: json['caseNumber'],
      description: json['description'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientName': clientName,
      'caseType': caseType,
      'nextHearing': nextHearing.toIso8601String(),
      'status': status,
      'progress': progress,
      'caseNumber': caseNumber,
      'description': description,
    };
  }
}