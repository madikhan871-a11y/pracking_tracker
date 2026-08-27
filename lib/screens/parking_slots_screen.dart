import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_slot_model.dart';
import '../routes/app_routes.dart';
import '../services/parking_service.dart';
import '../widgets/parking_slot_card.dart';

class ParkingSlotsScreen extends StatefulWidget {
  const ParkingSlotsScreen({super.key});

  @override
  State<ParkingSlotsScreen> createState() =>
      _ParkingSlotsScreenState();
}

class _ParkingSlotsScreenState
    extends State<ParkingSlotsScreen> {
  final ParkingService _parkingService = ParkingService();

  String selectedLevel = 'All';

  late Future<List<ParkingSlotModel>> _slotsFuture;

  @override
  void initState() {
    super.initState();
    _slotsFuture = _parkingService.getParkingSlots();
  }

  void _refresh() {
    setState(() {
      _slotsFuture = _parkingService.getParkingSlots();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Find a Parking Spot',
          style: TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(
              Icons.refresh_rounded,
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<ParkingSlotModel>>(
        future: _slotsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(25),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cloud_off_rounded,
                      size: 50,
                      color: AppColors.muted,
                    ),
                    const SizedBox(height: 15),
                    const Text(
                      'Parking data unavailable',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please check your connection and try again.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 15),
                    ElevatedButton(
                      onPressed: _refresh,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }

          final allSlots = snapshot.data ?? [];

          final slots = selectedLevel == 'All'
              ? allSlots
              : allSlots
              .where(
                (slot) =>
            slot.level == selectedLevel,
          )
              .toList();

          final available = slots
              .where(
                (slot) =>
            slot.status.toLowerCase() ==
                'available',
          )
              .length;

          return RefreshIndicator(
            onRefresh: () async {
              _refresh();
              await _slotsFuture;
            },
            child: ListView(
              physics:
              const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(
                20,
                5,
                20,
                30,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: AppColors.heroGradient,
                    borderRadius:
                    BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: Colors.white
                              .withValues(alpha: .12),
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.map_rounded,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'LIVE PARKING',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 9,
                                letterSpacing: 1.3,
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              '$available spots available',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 19,
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'Parking levels',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 43,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      'All',
                      'Level 1',
                      'Level 2',
                      'Level 3',
                    ].map(
                          (level) {
                        final selected =
                            selectedLevel == level;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedLevel = level;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(
                              milliseconds: 180,
                            ),
                            margin:
                            const EdgeInsets.only(
                              right: 8,
                            ),
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 18,
                            ),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.navy
                                  : Colors.white,
                              borderRadius:
                              BorderRadius.circular(
                                22,
                              ),
                              border: Border.all(
                                color: selected
                                    ? AppColors.navy
                                    : AppColors.border,
                              ),
                            ),
                            child: Text(
                              level,
                              style: TextStyle(
                                color: selected
                                    ? Colors.white
                                    : AppColors.text,
                                fontSize: 11,
                                fontWeight:
                                FontWeight.w700,
                              ),
                            ),
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),

                const SizedBox(height: 22),

                const Text(
                  'Parking layout',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.navy,
                    borderRadius:
                    BorderRadius.circular(25),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.navigation_rounded,
                            color: Colors.white70,
                            size: 18,
                          ),
                          const SizedBox(width: 7),
                          const Expanded(
                            child: Text(
                              'Entrance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          Text(
                            selectedLevel,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight:
                              FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      if (slots.isEmpty)
                        const Padding(
                          padding:
                          EdgeInsets.all(30),
                          child: Text(
                            'No parking spots found.',
                            style: TextStyle(
                              color: Colors.white60,
                            ),
                          ),
                        )
                      else
                        GridView.builder(
                          shrinkWrap: true,
                          physics:
                          const NeverScrollableScrollPhysics(),
                          itemCount:
                          slots.length > 8
                              ? 8
                              : slots.length,
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 4,
                            crossAxisSpacing: 9,
                            mainAxisSpacing: 9,
                            childAspectRatio: .82,
                          ),
                          itemBuilder:
                              (context, index) {
                            final slot = slots[index];

                            final status =
                            slot.status.toLowerCase();

                            final Color color;

                            if (status ==
                                'available') {
                              color =
                                  AppColors.green;
                            } else if (status ==
                                'occupied') {
                              color =
                                  AppColors.red;
                            } else {
                              color =
                                  AppColors.yellow;
                            }

                            return GestureDetector(
                              onTap: status ==
                                  'available'
                                  ? () {
                                Navigator
                                    .pushNamed(
                                  context,
                                  AppRoutes.details,
                                  arguments: slot,
                                );
                              }
                                  : null,
                              child: Container(
                                decoration:
                                BoxDecoration(
                                  color: color,
                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    11,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                  MainAxisAlignment
                                      .center,
                                  children: [
                                    const Icon(
                                      Icons
                                          .directions_car_rounded,
                                      color:
                                      Colors.white,
                                      size: 21,
                                    ),
                                    const SizedBox(
                                      height: 5,
                                    ),
                                    Text(
                                      slot.name,
                                      style:
                                      const TextStyle(
                                        color:
                                        Colors.white,
                                        fontSize: 9,
                                        fontWeight:
                                        FontWeight
                                            .w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      const SizedBox(height: 16),
                      const Row(
                        mainAxisAlignment:
                        MainAxisAlignment.center,
                        children: [
                          _Legend(
                            color: AppColors.green,
                            label: 'Available',
                          ),
                          SizedBox(width: 12),
                          _Legend(
                            color: AppColors.red,
                            label: 'Occupied',
                          ),
                          SizedBox(width: 12),
                          _Legend(
                            color: AppColors.yellow,
                            label: 'Reserved',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'All parking spots',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '${slots.length} spots',
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                ...slots.map(
                      (slot) => ParkingSlotCard(
                    slot: slot,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.details,
                        arguments: slot,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  final Color color;
  final String label;

  const _Legend({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 8,
          ),
        ),
      ],
    );
  }
}