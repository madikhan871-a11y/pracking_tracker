import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_slot_model.dart';
import 'status_badge.dart';

class ParkingSlotCard extends StatelessWidget {
  final ParkingSlotModel slot;
  final VoidCallback? onTap;

  const ParkingSlotCard({
    super.key,
    required this.slot,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isAvailable =
        slot.status.toLowerCase() == 'available';

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isAvailable
                ? AppColors.green.withValues(alpha: .25)
                : AppColors.border,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: isAvailable
                    ? AppColors.green.withValues(alpha: .08)
                    : AppColors.navy.withValues(alpha: .05),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                Icons.local_parking_rounded,
                color: isAvailable
                    ? AppColors.green
                    : AppColors.muted,
                size: 28,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        slot.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 8),
                      StatusBadge(
                        status: slot.status,
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${slot.level}  •  Zone ${slot.zone}',
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    slot.type,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
            if (isAvailable)
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 14,
                color: AppColors.muted,
              ),
          ],
        ),
      ),
    );
  }
}