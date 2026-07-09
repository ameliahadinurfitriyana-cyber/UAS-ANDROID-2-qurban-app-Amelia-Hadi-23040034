class TransactionModel {
  final String id;
  final String userId;
  final double amount;
  final String type;
  final String description;
  final String createdBy;
  final DateTime createdAt;
  final String? proofPath;
  final bool verified;

  TransactionModel({
    required this.id,
    required this.userId,
    required this.amount,
    required this.type,
    required this.description,
    required this.createdBy,
    required this.createdAt,
    this.proofPath,
    this.verified = true,
  });
}
