import 'package:flutter/material.dart';

class DetailsView extends StatelessWidget {
  const DetailsView({super.key, required this.serviceIndex});

  final int serviceIndex;

  @override
  Widget build(BuildContext context) {
    final serviceIcon = switch (serviceIndex) {
      1 => Icons.ac_unit_rounded,
      2 => Icons.cleaning_services,
      _ => Icons.plumbing,
    };
    final price = switch (serviceIndex) {
      1 => '\$75',
      2 => '\$65',
      _ => '\$50',
    };

    return Scaffold(
      backgroundColor: const Color(0xffF9F9F8),
      appBar: AppBar(
        backgroundColor: const Color(0xffF9F9F8),
        centerTitle: true,
        title: const Text(
          'FixNow',
          style: TextStyle(
            color: Color(0xff006065),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: SizedBox(
          width: 390,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _DetailsCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      height: 267,
                      decoration: const BoxDecoration(
                        color: Color(0xffF3F4F3),
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                      ),
                      child: Icon(
                        serviceIcon,
                        size: 48,
                        color: const Color(0xff006065),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 12,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            spacing: 8,
                            children: [
                              Flexible(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  color: const Color(0xff006065),
                                  child: Text(
                                    switch (serviceIndex) {
                                      1 => 'AC Repair',
                                      2 => 'Cleaning',
                                      _ => 'Plumbing',
                                    },
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              Text(
                                'From $price',
                                style: const TextStyle(
                                  fontSize: 20,
                                  color: Color(0xff006065),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            switch (serviceIndex) {
                              1 => 'AC Maintenance',
                              2 => 'Deep Cleaning',
                              _ => 'Emergency Plumbing',
                            },
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Row(
                            spacing: 4,
                            children: [
                              const Icon(
                                Icons.star,
                                size: 18,
                                color: Color(0xff006065),
                              ),
                              Flexible(
                                child: Text(switch (serviceIndex) {
                                  1 => '4.8 (87 reviews)',
                                  2 => '4.7 (64 reviews)',
                                  _ => '4.9 (120 reviews)',
                                }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _DetailsCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const Text(
                        'About this service',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(switch (serviceIndex) {
                        1 =>
                          'Keep your air conditioning running with a seasonal service.',
                        2 =>
                          'A thorough clean for kitchens, bathrooms, and living spaces.',
                        _ =>
                          'Get help with leaks, clogged drains, and urgent plumbing repairs.',
                      }, style: const TextStyle(color: Color(0xff3E4949))),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _DetailsCard(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12,
                    children: [
                      const Text(
                        "What's included",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      switch (serviceIndex) {
                        1 => const Text(
                          '✓ Coil cleaning\n✓ Airflow check\n✓ Electrical safety inspection',
                        ),
                        2 => const Text(
                          '✓ Kitchen cleaning\n✓ Bathroom sanitizing\n✓ Floor and surface cleaning',
                        ),
                        _ => const Text(
                          '✓ Leak inspection\n✓ Drain clearing\n✓ Basic fixture repair',
                        ),
                      },
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Service Provider',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              _DetailsCard(
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xffF3F4F3),
                    child: Icon(Icons.person, color: Color(0xff006065)),
                  ),
                  title: Text(switch (serviceIndex) {
                    1 => 'Ahmad Maintenance',
                    2 => 'Sara M.',
                    _ => 'Michael R.',
                  }),
                  subtitle: Text(switch (serviceIndex) {
                    1 => 'HVAC Systems Specialist · 12 yrs exp',
                    2 => 'Home Cleaning Specialist · 8 yrs exp',
                    _ => 'Plumbing Specialist · 10 yrs exp',
                  }),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Estimated'),
                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 20,
                      color: Color(0xff006065),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailsCard extends StatelessWidget {
  const _DetailsCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xffBDC9C9)),
      ),
      child: child,
    );
  }
}
