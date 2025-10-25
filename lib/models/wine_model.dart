class Wine {
  final int? id;
  final String name;
  final int year;
  final String country;
  final String type;
  final String notes;

  Wine({
    this.id,
    required this.name,
    required this.year,
    required this.country,
    required this.type,
    required this.notes,
  });

  // แปลงข้อมูลจาก Map <-> Wine
  factory Wine.fromMap(Map<String, dynamic> json) => Wine(
        id: json['id'],
        name: json['name'],
        year: json['year'],
        country: json['country'],
        type: json['type'],
        notes: json['notes'],
      );

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'year': year,
      'country': country,
      'type': type,
      'notes': notes,
    };
  }
}
