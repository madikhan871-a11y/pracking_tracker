import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_slot_model.dart';
import '../routes/app_routes.dart';
import '../widgets/status_badge.dart';

class ParkingDetailsScreen extends StatelessWidget {
  const ParkingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final slot =
    ModalRoute.of(context)?.settings.arguments
    as ParkingSlotModel?;

    if (slot == null) {
      return const Scaffold(
        body: Center(
          child: Text('Parking details unavailable.'),
        ),
      );
    }

    final isAvailable =
        slot.status.toLowerCase() == 'available';

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Parking Details',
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
            height: 230,
            decoration: BoxDecoration(
              gradient: AppColors.heroGradient,
              borderRadius:
              BorderRadius.circular(28),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top: 20,
                  right: 20,
                  child: StatusBadge(
                    status: slot.status,
                  ),
                ),
                Column(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.local_parking_rounded,
                      color: Colors.white,
                      size: 60,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      slot.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 38,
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
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Spot information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12),
          _Info(
            icon: Icons.layers_outlined,
            title: 'Parking level',
            value: slot.level,
          ),
          _Info(
            icon: Icons.grid_view_rounded,
            title: 'Zone',
            value: slot.zone,
          ),
          _Info(
            icon: Icons.directions_car_outlined,
            title: 'Vehicle type',
            value: slot.type,
          ),
          _Info(
            icon: Icons.payments_outlined,
            title: 'Parking rate',
            value: 'Rs. 100 / hour',
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 55,
            child: ElevatedButton(
              onPressed: isAvailable
                  ? () {
                Navigator.pushNamed(
                  context,
                  AppRoutes.booking,
                  arguments: slot,
                );
              }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.navy,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(17),
                ),
              ),
              child: Text(
                isAvailable
                    ? 'Reserve This Spot'
                    : 'Currently Unavailable',
                style: const TextStyle(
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

class _Info extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _Info({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: AppColors.border,
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.blue,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 11,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}