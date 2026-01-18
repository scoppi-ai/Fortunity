import 'package:flutter/material.dart';

class OfficerDaySection extends StatelessWidget {
  final Map<String, dynamic> officerDay;

  const OfficerDaySection({
    super.key,
    required this.officerDay,
  });

  @override
  Widget build(BuildContext context) {
    final String name = officerDay['name']?.toString() ?? 'Unknown';
    final String meaning = officerDay['meaning']?.toString() ?? '';
    final List auspicious = (officerDay['auspicious'] is List) ? officerDay['auspicious'] : [];
    final List inauspicious = (officerDay['inauspicious'] is List) ? officerDay['inauspicious'] : [];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.wb_sunny,
                  color: Colors.amber[700],
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Officer of the Day',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber[800],
                      ),
                    ),
                  ],
                ),
              ),
              // Info button
              IconButton(
                onPressed: () => _showInfoDialog(context),
                icon: Icon(
                  Icons.info_outline,
                  color: Colors.grey[600],
                  size: 20,
                ),
              ),
            ],
          ),
          
          if (meaning.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(
              meaning,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontStyle: FontStyle.italic,
                height: 1.4,
              ),
            ),
          ],
          
          if (auspicious.isNotEmpty || inauspicious.isNotEmpty) ...[
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 16),
          ],
          
          // Auspicious Activities
          if (auspicious.isNotEmpty) ...[
            Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green[600], size: 20),
                const SizedBox(width: 8),
                Text(
                  'Auspicious Activities',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.green[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: auspicious.map((activity) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Text(
                  activity.toString(),
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.green[800],
                  ),
                ),
              )).toList(),
            ),
          ],
          
          // Inauspicious Activities
          if (inauspicious.isNotEmpty) ...[
            if (auspicious.isNotEmpty) const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.cancel, color: Colors.red[600], size: 20),
                const SizedBox(width: 8),
                Text(
                  'Inauspicious Activities',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.red[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: inauspicious.map((activity) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.red[200]!),
                ),
                child: Text(
                  activity.toString(),
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.red[800],
                  ),
                ),
              )).toList(),
            ),
          ],
        ],
      ),
    );
  }
  
  void _showInfoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('What are Officer Days?'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'The 12 Day Officers (建除十二神) is an ancient Chinese date selection system used for thousands of years to identify favorable and unfavorable activities for each day.\n',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.amber[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.amber[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.calendar_today, color: Colors.amber[700], size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'How It Works',
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      '• Each day is governed by one of 12 Officers\n'
                      '• Officers cycle in a fixed sequence\n'
                      '• Each Officer brings unique energy\n'
                      '• Your birth date determines your personal Officer',
                      style: TextStyle(fontSize: 13, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'The 12 Officers in Order:',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _buildOfficerList(),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.auto_awesome, color: Colors.blue[700], size: 20),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        'Your Personal Officer: Based on your birth date\'s lunar calendar position, you have a unique Officer that influences your daily fortune and guides activity selection.',
                        style: TextStyle(fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildOfficerList() {
    final officers = [
      {'name': '1. Establish (建)', 'energy': 'Initiating new beginnings'},
      {'name': '2. Remove (除)', 'energy': 'Cleansing and releasing'},
      {'name': '3. Full (满)', 'energy': 'Abundance and completion'},
      {'name': '4. Balance (平)', 'energy': 'Harmony and equilibrium'},
      {'name': '5. Stable (定)', 'energy': 'Grounding and commitment'},
      {'name': '6. Execute (执)', 'energy': 'Decisive action'},
      {'name': '7. Break (破)', 'energy': 'Transformation and change'},
      {'name': '8. Danger (危)', 'energy': 'Caution and awareness'},
      {'name': '9. Success (成)', 'energy': 'Achievement and victory'},
      {'name': '10. Harvest (收)', 'energy': 'Receiving rewards'},
      {'name': '11. Open (开)', 'energy': 'New opportunities'},
      {'name': '12. Close (闭)', 'energy': 'Rest and reflection'},
    ];
    
    return Column(
      children: officers.map((officer) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 100,
              child: Text(
                officer['name']!,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(
              child: Text(
                officer['energy']!,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[700],
                ),
              ),
            ),
          ],
        ),
      )).toList(),
    );
  }
}