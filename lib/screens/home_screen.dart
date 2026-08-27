import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/parking_slot_model.dart';
import '../routes/app_routes.dart';
import '../services/parking_service.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/parking_slot_card.dart';
import '../widgets/summary_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ParkingService service = ParkingService();

  late Future<List<ParkingSlotModel>> slotsFuture;

  @override
  void initState() {
    super.initState();
    slotsFuture = service.getParkingSlots();
  }

  void refreshData() {
    setState(() {
      slotsFuture = service.getParkingSlots();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            refreshData();
            await slotsFuture;
          },
          child: FutureBuilder<List<ParkingSlotModel>>(
            future: slotsFuture,
            builder: (context, snapshot) {
              final slots = snapshot.data ?? [];

              final available = slots
                  .where(
                    (slot) =>
                slot.status.toLowerCase() ==
                    'available',
              )
                  .toList();

              return ListView(
                physics:
                const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  20,
                  18,
                  20,
                  25,
                ),
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'SMART PARKING',
                              style: TextStyle(
                                color: AppColors.blue,
                                fontSize: 10,
                                letterSpacing: 1.5,
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Good afternoon 👋',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                fontWeight:
                                FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                          BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.border,
                          ),
                        ),
                        child: const Icon(
                          Icons.notifications_none_rounded,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Hero
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: AppColors.heroGradient,
                      borderRadius:
                      BorderRadius.circular(28),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Parking,\nwithout the hassle.',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 25,
                                  height: 1.12,
                                  fontWeight:
                                  FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'See live availability and reserve your spot.',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 18),
                              GestureDetector(
                                onTap: available.isEmpty
                                    ? null
                                    : () {
                                  Navigator
                                      .pushNamed(
                                    context,
                                    AppRoutes.booking,
                                    arguments:
                                    available
                                        .first,
                                  );
                                },
                                child: Container(
                                  padding:
                                  const EdgeInsets
                                      .symmetric(
                                    horizontal: 15,
                                    vertical: 11,
                                  ),
                                  decoration:
                                  BoxDecoration(
                                    color: Colors.white,
                                    borderRadius:
                                    BorderRadius
                                        .circular(13),
                                  ),
                                  child: const Text(
                                    'Quick Park  →',
                                    style: TextStyle(
                                      color:
                                      AppColors.navy,
                                      fontSize: 11,
                                      fontWeight:
                                      FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 75,
                          height: 75,
                          decoration: BoxDecoration(
                            color: Colors.white
                                .withValues(alpha: .10),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons
                                .directions_car_filled_rounded,
                            color: Colors.white,
                            size: 38,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  SummaryCard(
                    title: 'Available now',
                    value: snapshot.connectionState ==
                        ConnectionState.waiting
                        ? '--'
                        : '${available.length} spots',
                    subtitle:
                    'Updated from parking service',
                    icon: Icons.local_parking_rounded,
                    iconColor: AppColors.green,
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Live Parking',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.slots,
                          );
                        },
                        child: const Text('View map'),
                      ),
                    ],
                  ),

                  if (snapshot.connectionState ==
                      ConnectionState.waiting)
                    const SizedBox(
                      height: 180,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    )
                  else if (snapshot.hasError)
                    Container(
                      padding: const EdgeInsets.all(20),
                      child: const Text(
                        'Unable to load parking data.',
                      ),
                    )
                  else
                    ...slots.take(4).map(
                          (slot) => ParkingSlotCard(
                        slot: slot,
                        onTap: slot.status
                            .toLowerCase() ==
                            'available'
                            ? () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.booking,
                            arguments: slot,
                          );
                        }
                            : null,
                      ),
                    ),

                  const SizedBox(height: 10),

                  // Active parking section
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.navy,
                      borderRadius:
                      BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                'ACTIVE PARKING',
                                style: TextStyle(
                                  color: Colors.white60,
                                  fontSize: 10,
                                  letterSpacing: 1.2,
                                  fontWeight:
                                  FontWeight.w700,
                                ),
                              ),
                            ),
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.green
                                    .withValues(alpha: .15),
                                borderRadius:
                                BorderRadius.circular(
                                  20,
                                ),
                              ),
                              child: const Text(
                                'LIVE',
                                style: TextStyle(
                                  color: AppColors.green,
                                  fontSize: 9,
                                  fontWeight:
                                  FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'P-07',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Level 2  •  Zone B',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 11,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          '01 : 24 : 36',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Current parking duration',
                          style: TextStyle(
                            color: Colors.white54,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 0,
        onChanged: (index) {
          if (index == 1) {
            Navigator.pushNamed(
              context,
              AppRoutes.history,
            );
          }

          if (index == 2) {
            Navigator.pushNamed(
              context,
              AppRoutes.profile,
            );
          }
        },
      ),
    );
  }
}