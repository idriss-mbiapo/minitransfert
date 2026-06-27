class TransactionModel {

  final String senderEmail;

  final String receiverEmail;

  final int amount;

  final String status;

  final DateTime createdAt;

  TransactionModel({
    required this.senderEmail,
    required this.receiverEmail,
    required this.amount,
    required this.status,
    required this.createdAt,
  });

  factory TransactionModel.fromJson(
      Map<String, dynamic> json) {

    return TransactionModel(
      senderEmail: json["senderEmail"],
      receiverEmail: json["receiverEmail"],
      amount: json["amount"],
      status: json["status"],
      createdAt:
          DateTime.parse(json["createdAt"]),
    );
  }
}