class TotalCaseModel {
  String id;
  String title; // e.g., UBL vs Malik Waseem
  String court; // e.g., BCI
  String status; // e.g., Case Law, Payment, Argument
  String? assignedTo; // e.g., MUZAFFAR, ZUBAIR
  DateTime hearingDate;
  bool isActive;

  TotalCaseModel({
    required this.id,
    required this.title,
    required this.court,
    required this.status,
    this.assignedTo,
    required this.hearingDate,
    this.isActive = true,
  });
}

