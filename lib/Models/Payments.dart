class Payments {
  final String service;
  final String invoiceNumber;
  final String referenceNumber;
  final String paymentDate;
  final int price;
  final PaymentMethod paymentMethod;

  Payments({
    required this.service,
    required this.invoiceNumber,
    required this.referenceNumber,
    required this.paymentDate,
    required this.price,
    required this.paymentMethod,
  });

  factory Payments.fromJson(Map<String, dynamic> json) {
    return Payments(
      service: json['service'],
      invoiceNumber: json['invoice_number'],
      referenceNumber: json['reference_number'],
      paymentDate: json['payment_date'],
      price: json['price'],
      paymentMethod: PaymentMethod.fromJson(json['payment_method']),
    );
  }
}

class PaymentMethod {
  final String type;
  final String brand;
  final String? last4;
  final String icon;

  PaymentMethod({
    required this.type,
    required this.brand,
    this.last4,
    required this.icon,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      type: json['type'],
      brand: json['brand'],
      last4: json['last4'],
      icon: json['icon'],
    );
  }
}
