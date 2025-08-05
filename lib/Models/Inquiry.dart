class Inquiry {
  final int id;
  final String? reference;
  final String location;
  final String startDate;
  final String status;
  final String service;
  final String createdAt;

  const Inquiry({
    required this.id,
    required this.reference,
    required this.location,
    required this.startDate,
    required this.status,
    required this.service,
    required this.createdAt,
  });

  factory Inquiry.fromJson(Map<String, dynamic> json) {
    return Inquiry(
      id: json['id'],
      reference: json['reference'],
      location: json['location'],
      startDate: json['startDate'],
      status: json['status'],
      service: json['service'],
      createdAt: json['created_at'],
    );

  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reference': reference,
      'location': location,
      'startDate': startDate,
      'status': status,
      'service': service,
      'created_at': createdAt,
    };
  }
}
