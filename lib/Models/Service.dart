class Service {
  final int id;
  final String name;
  final dynamic properties;

  const Service({
    required this.id,
    required this.name,
    required this.properties,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return switch (json) {
      {
      'id': int id,
      'name': String name,
      'properties': dynamic properties,
      } =>
          Service(
            id: id,
            name: name,
            properties: properties,
          ),
      _ => throw const FormatException('Failed to load Services.'),
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'properties': properties,
    };
  }
}