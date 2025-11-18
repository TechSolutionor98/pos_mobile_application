import 'dart:convert';

class Invoice {
  String id;
  String customerName;
  String type;
  DateTime date;
  double total;
  double balance;
  double cashAmount;
  double cardAmount;

  Invoice({
    required this.id,
    required this.customerName,
    required this.type,
    required this.date,
    required this.total,
    required this.balance,
    required this.cashAmount,
    required this.cardAmount,h
  });

  // Deserialize JSON map into Invoice object
  factory Invoice.fromJson(Map<String, dynamic> json) {
    return Invoice(
      id: json['id'],
      customerName: json['customerName'],
      type: json['type'],
      date: DateTime.parse(json['date']),
      total: json['total'],
      balance: json['balance'],
      cashAmount: json['cashAmount'],
      cardAmount: json['cardAmount'],
    );
  }

 // Serialize Invoice object to JSON map

  String toJson() {
    final Map<String, dynamic> data = {
      'id': id,
      'customerName': customerName,
      'type': type,
      'date': date.toIso8601String(),  // Convert DateTime to string
      'total': total,
      'balance': balance,
      'cashAmount': cashAmount,
      'cardAmount': cardAmount,
    };
    return jsonEncode(data);  // Convert the Map to a JSON string
  }

}
