import 'package:flutter/material.dart';

void main() {
  runApp(const SmartServicesApp());
}

class SmartServicesApp extends StatelessWidget {
  const SmartServicesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Services',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Services',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ماذا تحتاج؟',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ابحث عن فني موثوق بالقرب منك',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  ServiceCard(
                    icon: Icons.electrical_services,
                    title: 'كهربائي',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TechniciansPage(
                            serviceName: 'كهربائي',
                          ),
                        ),
                      );
                    },
                  ),
                  ServiceCard(
                    icon: Icons.plumbing,
                    title: 'سباك',
                    onTap: () {},
                  ),
                  ServiceCard(
                    icon: Icons.ac_unit,
                    title: 'تكييف',
                    onTap: () {},
                  ),
                  ServiceCard(
                    icon: Icons.build,
                    title: 'صيانة عامة',
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const ServiceCard({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TechniciansPage extends StatelessWidget {
  final String serviceName;

  const TechniciansPage({
    super.key,
    required this.serviceName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(serviceName),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TechnicianCard(
            name: 'أحمد للكهرباء',
            distance: '1.2 كم',
            rating: '4.8',
          ),
          const SizedBox(height: 12),
          TechnicianCard(
            name: 'مركز الأمان للكهرباء',
            distance: '2.4 كم',
            rating: '4.6',
          ),
          const SizedBox(height: 12),
          TechnicianCard(
            name: 'محمد فني كهرباء',
            distance: '3.1 كم',
            rating: '4.9',
          ),
        ],
      ),
    );
  }
}

class TechnicianCard extends StatelessWidget {
  final String name;
  final String distance;
  final String rating;

  const TechnicianCard({
    super.key,
    required this.name,
    required this.distance,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TechnicianDetailsPage(
                name: name,
                distance: distance,
                rating: rating,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                child: Icon(
                  Icons.person,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text('المسافة: $distance'),
                    const SizedBox(height: 4),
                    Text('التقييم: ⭐ $rating'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TechnicianDetailsPage extends StatelessWidget {
  final String name;
  final String distance;
  final String rating;

  const TechnicianDetailsPage({
    super.key,
    required this.name,
    required this.distance,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ملف الفني'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 55,
              child: Icon(
                Icons.person,
                size: 60,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              name,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            Text(
              '⚡ فني كهرباء',
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    InfoRow(
                      icon: Icons.location_on,
                      title: 'المسافة',
                      value: distance,
                    ),
                    const Divider(),
                    InfoRow(
                      icon: Icons.star,
                      title: 'التقييم',
                      value: rating,
                    ),
                    const Divider(),
                    const InfoRow(
                      icon: Icons.verified,
                      title: 'الحالة',
                      value: 'فني موثوق',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.phone),
                label: const Text(
                  'اتصال بالفني',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.chat),
                label: const Text(
                  'مراسلة الفني',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 28),
        const SizedBox(width: 14),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(fontSize: 16),
        ),
      ],
    );
  }
}