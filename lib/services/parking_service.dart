import '../models/parking_record_model.dart';
import '../models/parking_slot_model.dart';
import 'api_service.dart';

class ParkingService {
  final ApiService _apiService = ApiService();

  Future<List<ParkingSlotModel>> getParkingSlots() async {
    final data = await _apiService.fetchParkingData();

    return data
        .map(
          (json) => ParkingSlotModel.fromJson(json),
    )
        .toList();
  }

  Future<List<ParkingRecordModel>> getParkingHistory() async {
    final data = await _apiService.fetchParkingData();

    return data
        .take(8)
        .map(
          (json) => ParkingRecordModel.fromJson(json),
    )
        .toList();
  }

  Future<Map<String, dynamic>> bookParking({
    required String slotId,
    required String vehicleNumber,
    required String duration,
  }) async {
    return _apiService.createBooking(
      slotId: slotId,
      vehicleNumber: vehicleNumber,
      duration: duration,
    );
  }

  Future<List<ParkingSlotModel>> getAvailableSlots() async {
    final slots = await getParkingSlots();

    return slots
        .where(
          (slot) => slot.status.toLowerCase() == 'available',
    )
        .toList();
  }

  Future<ParkingSlotModel?> findBestAvailableSlot() async {
    final available = await getAvailableSlots();

    if (available.isEmpty) {
      return null;
    }

    return available.first;
  }
}