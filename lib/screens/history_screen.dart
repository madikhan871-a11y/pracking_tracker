import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_record_model.dart';
import '../services/parking_service.dart';
import '../widgets/parking_record_card.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final service = ParkingService();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Parking Activity',
          style: TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: FutureBuilder<List<ParkingRecordModel>>(
        future: service.getParkingHistory(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text(
                'Unable to load activity.',
              ),
            );
          }

          final records = snapshot.data ?? [];

          return ListView(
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
                  BorderRadius.circular(24),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            'THIS MONTH',
                            style: TextStyle(
                              color: Colors.white54,
                              fontSize: 9,
                              letterSpacing: 1.2,
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),
                          SizedBox(height: 7),
                          Text(
                            'Rs. 1,850',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 29,
                              fontWeight:
                              FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Parking spending',
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.analytics_outlined,
                      color: Colors.white,
                      size: 42,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  Expanded(
                    child: _Metric(
                      value: '12',
                      label: 'Sessions',
                    ),
                  ),
                  Expanded(
                    child: _Metric(
                      value: '1h 48m',
                      label: 'Avg. stay',
                    ),
                  ),
                  Expanded(
                    child: _Metric(
                      value: 'Rs. 154',
                      label: 'Avg. cost',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              const Text(
                'Recent activity',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              ...records.map(
                    (record) => ParkingRecordCard(
                  record: record,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String value;
  final String label;

  const _Metric({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}