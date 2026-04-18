class Document {
  final String id;
  late final String name;
  final String client;
  final String uploaded;
  final String size;
  final String? fileType;
  final String? fileUrl;
  final String? caseId;
  final DateTime? uploadDate;

  Document({
    required this.id,
    required this.name,
    required this.client,
    required this.uploaded,
    required this.size,
    this.fileType,
    this.fileUrl,
    this.caseId,
    this.uploadDate,
  });

  factory Document.fromJson(Map<String, dynamic> json) {
    return Document(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      client: json['client'] ?? '',
      uploaded: json['uploaded'] ?? '',
      size: json['size'] ?? '',
      fileType: json['fileType'],
      fileUrl: json['fileUrl'],
      caseId: json['caseId'],
      uploadDate: json['uploadDate'] != null ? DateTime.parse(json['uploadDate']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'client': client,
      'uploaded': uploaded,
      'size': size,
      'fileType': fileType,
      'fileUrl': fileUrl,
      'caseId': caseId,
      'uploadDate': uploadDate?.toIso8601String(),
    };
  }
}