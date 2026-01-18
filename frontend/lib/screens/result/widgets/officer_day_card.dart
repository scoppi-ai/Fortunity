import 'package:flutter/material.dart';

class OfficerDayCard extends StatelessWidget {
  final Map<String, dynamic> officerDay;

  const OfficerDayCard({super.key, required this.officerDay});

  @override
  Widget build(BuildContext context) {
    final name = officerDay['name'] ?? 'Unknown';
    final meaning = officerDay['meaning'] ?? 'No description available';
    final auspicious = officerDay['auspicious'] ?? [];
    final inauspicious = officerDay['inauspicious'] ?? [];

    return Card(
      elevation: 2,
      color: Colors.orange[50],
      margin: const EdgeInsets.only(top: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Officer of the Day: $name',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              meaning,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 12),
            if (auspicious.isNotEmpty) ...[
              const Text(
                '✔️ Auspicious Activities:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              for (var item in auspicious)
                Text('• $item', style: const TextStyle(color: Colors.green)),
            ],
            const SizedBox(height: 12),
            if (inauspicious.isNotEmpty) ...[
              const Text(
                '❌ Inauspicious Activities:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              for (var item in inauspicious)
                Text('• $item', style: const TextStyle(color: Colors.red)),
            ],
          ],
        ),
      ),
    );
  }
}
