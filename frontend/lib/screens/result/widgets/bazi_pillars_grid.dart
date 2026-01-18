import 'package:flutter/material.dart';

class BaziPillarsGrid extends StatelessWidget {
  final Map<String, Map<String, String>> pillars;

  const BaziPillarsGrid({super.key, required this.pillars});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 3,
      childAspectRatio: 0.8,
      children: [
        if (pillars['year'] != null) _buildPillarCard('Year', pillars['year']!),
        if (pillars['month'] != null)
          _buildPillarCard('Month', pillars['month']!),
        if (pillars['day'] != null) _buildPillarCard('Day', pillars['day']!),
      ],
    );
  }

  Widget _buildPillarCard(String type, Map<String, dynamic> pillar) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              type,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              '${pillar['stem'] ?? ""}-${pillar['branch'] ?? ""}',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              (pillar['element'] is List)
                  ? (pillar['element'] as List).join(", ")
                  : (pillar['element'] ?? ""),
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '(${pillar['zodiac'] ?? ""})',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
