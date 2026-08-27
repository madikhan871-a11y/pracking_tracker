class ParkingSlotModel {
  final String id;
  final String name;
  final String status;
  final String level;
  final String zone;
  final String type;

  const ParkingSlotModel({
    required this.id,
    required this.name,
    required this.status,
    required this.level,
    required this.zone,
    required this.type,
  });

  factory ParkingSlotModel.fromJson(
      Map<String, dynamic> json,
      ) {
    final id = '${json['id'] ?? '1'}';

    final statuses = [
      'Available',
      'Occupied',
      'Reserved',
    ];

    final index =
        (int.tryParse(id) ?? 1) % statuses.length;

    return ParkingSlotModel(
      id: id,
      name: 'P-${(int.tryParse(id) ?? 1).toString().padLeft(2, '0')}',
      status: statuses[index],
      level: 'Level ${(int.tryParse(id) ?? 1) % 3 + 1}',
      zone: String.fromCharCode(
        65 + ((int.tryParse(id) ?? 1) % 3),
      ),
      type: 'Standard',
    );
  }
}