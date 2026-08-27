class ParkingRecordModel {
  final String id;
  final String slot;
  final String vehicle;
  final String date;
  final String duration;
  final String status;
  final double amount;

  const ParkingRecordModel({
    required this.id,
    required this.slot,
    required this.vehicle,
    required this.date,
    required this.duration,
    required this.status,
    required this.amount,
  });

  factory ParkingRecordModel.fromJson(
      Map<String, dynamic> json,
      ) {
    final id = '${json['id'] ?? '1'}';
    final number = int.tryParse(id) ?? 1;

    return ParkingRecordModel(
      id: id,
      slot: 'P-${number.toString().padLeft(2, '0')}',
      vehicle: 'ABC-${(100 + number).toString()}',
      date: 'Aug ${number + 1}, 2026',
      duration: '${number % 4 + 1} hours',
      status: number.isEven
          ? 'Completed'
          : 'Completed',
      amount: ((number % 4) + 1) * 100.0,
    );
  }
}