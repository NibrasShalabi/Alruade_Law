class EmailRequest {
  final String fullName;
  final String country;
  final String phone;
  final String passportNumber;
  final String companyName;
  final double amount;
  final int year;
  final String isRecover;
  final String? message;

  EmailRequest({
    required this.fullName,
    required this.country,
    required this.phone,
    required this.passportNumber,
    required this.companyName,
    required this.amount,
    required this.year,
    required this.isRecover,
    this.message,
  });

  Map<String, dynamic> toJson() => {
    'fullName': fullName,
    'country': country,
    'phone': phone,
    'passportNumber': passportNumber,
    'companyName': companyName,
    'amount': amount,
    'year': year,
    'is_recover': isRecover,
    'message': message,
  };
}