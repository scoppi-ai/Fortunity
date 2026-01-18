import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateDisplaySection extends StatelessWidget {
  final DateTime birthday;
  final Map<String, dynamic> lunarInfo;

  const DateDisplaySection({
    super.key,
    required this.birthday,
    required this.lunarInfo,
  });

  @override
  Widget build(BuildContext context) {
    final String gregorianDate = DateFormat('MMMM d, yyyy').format(birthday);
    final String lunarDate = lunarInfo['lunar_date'] ?? 'Unknown';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_today,
                color: Colors.deepPurple[700],
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                'Birth Date Analysis',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.deepPurple[700],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            gregorianDate,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.deepPurple[50],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.brightness_3,
                  size: 16,
                  color: Colors.deepPurple[600],
                ),
                const SizedBox(width: 6),
                Text(
                  'Lunar Birthday: $lunarDate',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.deepPurple[700],
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
