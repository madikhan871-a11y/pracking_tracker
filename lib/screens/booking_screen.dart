import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_slot_model.dart';
import '../services/parking_service.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {
  final vehicleController = TextEditingController();
  final ParkingService service = ParkingService();

  String duration = '2 hours';
  bool loading = false;

  @override
  void dispose() {
    vehicleController.dispose();
    super.dispose();
  }

  Future<void> book(ParkingSlotModel slot) async {
    if (vehicleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter your vehicle number.',
          ),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await service.bookParking(
        slotId: slot.id,
        vehicleNumber:
        vehicleController.text.trim(),
        duration: duration,
      );

      if (!mounted) return;

      setState(() {
        loading = false;
      });

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(22),
            ),
            title: const Text(
              'Spot Reserved 🎉',
              style: TextStyle(
                fontWeight: FontWeight.w800,
              ),
            ),
            content: Text(
              '${slot.name} has been reserved for '
                  '${vehicleController.text.trim()}.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text('Done'),
              ),
            ],
          );
        },
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Booking failed: $e',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final slot =
    ModalRoute.of(context)?.settings.arguments
    as ParkingSlotModel?;

    if (slot == null) {
      return const Scaffold(
        body: Center(
          child: Text('Slot not found.'),
        ),
      );
    }

    final hours = int.tryParse(
      duration.split(' ').first,
    ) ??
        2;

    final total = hours * 100;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Reserve Parking',
          style: TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          20,
          5,
          20,
          30,
        ),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius:
              BorderRadius.circular(27),
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Text(
                  'SELECTED SPOT',
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  slot.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '${slot.level} • Zone ${slot.zone}',
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 23),
          const Text(
            'Vehicle number',
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: vehicleController,
            textCapitalization:
            TextCapitalization.characters,
            decoration: const InputDecoration(
              hintText: 'ABC-123',
              prefixIcon: Icon(
                Icons.directions_car_outlined,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Parking duration',
            style: TextStyle(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              '1 hour',
              '2 hours',
              '3 hours',
              '4 hours',
            ].map(
                  (item) {
                final selected = duration == item;

                return ChoiceChip(
                  label: Text(item),
                  selected: selected,
                  onSelected: (_) {
                    setState(() {
                      duration = item;
                    });
                  },
                );
              },
            ).toList(),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
              BorderRadius.circular(20),
              border: Border.all(
                color: AppColors.border,
              ),
            ),
            child: Column(
              children: [
                _Price(
                  title: 'Rate',
                  value: 'Rs. 100 / hour',
                ),
                const SizedBox(height: 12),
                _Price(
                  title: 'Duration',
                  value: duration,
                ),
                const Divider(height: 25),
                _Price(
                  title: 'Estimated total',
                  value: 'Rs. $total',
                  bold: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 56,
            child: ElevatedButton(
              onPressed:
              loading ? null : () => book(slot),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(17),
                ),
              ),
              child: loading
                  ? const SizedBox(
                width: 22,
                height: 22,
                child:
                CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : const Text(
                'Confirm Reservation',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Price extends StatelessWidget {
  final String title;
  final String value;
  final bool bold;

  const _Price({
    required this.title,
    required this.value,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: bold
                  ? AppColors.text
                  : AppColors.muted,
              fontWeight:
              bold ? FontWeight.w700 : null,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight:
            bold ? FontWeight.w800 : FontWeight.w600,
            color:
            bold ? AppColors.blue : AppColors.text,
          ),
        ),
      ],
    );
  }
}