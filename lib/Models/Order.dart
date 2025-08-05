class Order {
  final int id;
  final String reference;
  final String location;
  final String startDate;
  final String status;
  final String service;
  final String trackNumber;
  final String created_at;
  final dynamic totalPrice;

  const Order({
    required this.id,
    required this.reference,
    required this.location,
    required this.startDate,
    required this.status,
    required this.service,
    required this.totalPrice,
    required this.trackNumber,
    required this.created_at,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
        'id': int id,
        'reference': String reference,
        'location': String location,
        'startDate': String startDate,
        'status': String status,
        'service': String service,
        'totalPrice': dynamic totalPrice,
        'trackNumber': String trackNumber,
        'created_at': String created_at,
      } =>
        Order(
          id: id,
          reference: reference,
          location: location,
          startDate: startDate,
          status: status,
          service: service,
          totalPrice: totalPrice,
          trackNumber: trackNumber,
          created_at: created_at,
        ),
      _ => throw const FormatException('Failed to load Orders.'),
    };
  }
}
