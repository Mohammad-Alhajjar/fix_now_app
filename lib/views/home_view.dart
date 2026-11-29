import 'package:flutter/material.dart';

import '../widgets/card_home_widget.dart';
import 'details_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 390,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Row(
              spacing: 4,
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 20,
                  color: Color(0xff006065),
                ),
                Text(
                  'Damascus, Syria',
                  style: TextStyle(color: Color(0xff3E4949)),
                ),
              ],
            ),
            const SizedBox(height: 48),
            Card(
              margin: EdgeInsets.zero,
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Need help now?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Text(
                      'Emergency services available 24/7',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xff3E4949)),
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const DetailsView(),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xff006065),
                        foregroundColor: Colors.white,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(4)),
                        ),
                      ),
                      child: const Text('Get Help Now'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'Categories',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 85,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 32,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Color(0xffF3F4F3),
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xffBDC9C9)),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Icon(
                            Icons.plumbing,
                            size: 20,
                            color: Color(0xff006065),
                          ),
                        ),
                        Text(
                          'Plumbing',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Color(0xffF3F4F3),
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xffBDC9C9)),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Icon(
                            Icons.electrical_services,
                            size: 20,
                            color: Color(0xff006065),
                          ),
                        ),
                        Text(
                          'Electrical',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Color(0xffF3F4F3),
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xffBDC9C9)),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Icon(
                            Icons.ac_unit_rounded,
                            size: 20,
                            color: Color(0xff006065),
                          ),
                        ),
                        Text(
                          'AC Repair',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      spacing: 8,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Color(0xffF3F4F3),
                            border: Border.fromBorderSide(
                              BorderSide(color: Color(0xffBDC9C9)),
                            ),
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                          child: Icon(
                            Icons.cleaning_services,
                            size: 20,
                            color: Color(0xff006065),
                          ),
                        ),
                        Text(
                          'Cleaning',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'Popular Services',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 356,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 16,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) => const DetailsView(),
                          ),
                        );
                      },
                      child: const CardHomeWidget(
                        icon: Icons.plumbing,
                        title: 'Emergency Plumbing',
                        rating: '4.9 (120+)',
                        price: '\$50/hr',
                      ),
                    ),
                    const CardHomeWidget(
                      icon: Icons.ac_unit_rounded,
                      title: 'AC Maintenance',
                      rating: '4.8 (87+)',
                      price: '\$75/hr',
                    ),
                    const CardHomeWidget(
                      icon: Icons.cleaning_services,
                      title: 'Deep Cleaning',
                      rating: '4.7 (64+)',
                      price: '\$65/hr',
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
