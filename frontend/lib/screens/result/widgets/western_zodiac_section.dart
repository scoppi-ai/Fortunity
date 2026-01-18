import 'package:flutter/material.dart';

class WesternZodiacSection extends StatelessWidget {
  final DateTime birthday;
  final Map<String, dynamic>? zodiacInfo;

  const WesternZodiacSection({
    super.key,
    required this.birthday,
    this.zodiacInfo,
  });

  Map<String, dynamic> getWesternZodiac(DateTime date) {
    final month = date.month;
    final day = date.day;
    
    final zodiacs = [
      {'sign': 'Capricorn', 'emoji': '♑', 'start': [12, 22], 'end': [1, 19]},
      {'sign': 'Aquarius', 'emoji': '♒', 'start': [1, 20], 'end': [2, 18]},
      {'sign': 'Pisces', 'emoji': '♓', 'start': [2, 19], 'end': [3, 20]},
      {'sign': 'Aries', 'emoji': '♈', 'start': [3, 21], 'end': [4, 19]},
      {'sign': 'Taurus', 'emoji': '♉', 'start': [4, 20], 'end': [5, 20]},
      {'sign': 'Gemini', 'emoji': '♊', 'start': [5, 21], 'end': [6, 20]},
      {'sign': 'Cancer', 'emoji': '♋', 'start': [6, 21], 'end': [7, 22]},
      {'sign': 'Leo', 'emoji': '♌', 'start': [7, 23], 'end': [8, 22]},
      {'sign': 'Virgo', 'emoji': '♍', 'start': [8, 23], 'end': [9, 22]},
      {'sign': 'Libra', 'emoji': '♎', 'start': [9, 23], 'end': [10, 22]},
      {'sign': 'Scorpio', 'emoji': '♏', 'start': [10, 23], 'end': [11, 21]},
      {'sign': 'Sagittarius', 'emoji': '♐', 'start': [11, 22], 'end': [12, 21]},
    ];
    
    for (var zodiac in zodiacs) {
      final startList = zodiac['start'] as List<int>;
      final endList = zodiac['end'] as List<int>;
      final startMonth = startList[0];
      final startDay = startList[1];
      final endMonth = endList[0];
      final endDay = endList[1];
      
      if (startMonth == 12 && month == 12 && day >= startDay) {
        return zodiac;
      } else if (endMonth == 1 && month == 1 && day <= endDay) {
        return zodiacs[0]; // Capricorn
      } else if (month == startMonth && day >= startDay || 
                 month == endMonth && day <= endDay) {
        return zodiac;
      }
    }
    
    return {'sign': 'Unknown', 'emoji': '🔮'};
  }

  @override
  Widget build(BuildContext context) {
    // Get zodiac from API response or calculate it
    final zodiac = zodiacInfo != null && zodiacInfo!['sign'] != null
        ? {'sign': zodiacInfo!['sign'], 'emoji': _getZodiacEmoji(zodiacInfo!['sign'])}
        : getWesternZodiac(birthday);
    
    final String zodiacSign = zodiac['sign'] as String;
    final String zodiacEmoji = zodiac['emoji'] as String;
    
    return GestureDetector(
      onTap: () {
        if (zodiacSign != 'Unknown' && zodiacInfo != null) {
          _showZodiacDetails(context, zodiacSign, zodiacInfo!);
        }
      },
      child: Container(
        height: 200,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo[400]!, Colors.purple[600]!],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Header
            SizedBox(
              height: 36,
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.nightlight_round,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Western Zodiac',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (zodiacSign != 'Unknown' && zodiacInfo != null)
                    Icon(
                      Icons.info_outline,
                      color: Colors.white.withOpacity(0.7),
                      size: 18,
                    ),
                ],
              ),
            ),
            // Zodiac Content
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    zodiacEmoji,
                    style: const TextStyle(fontSize: 40, color: Colors.white),
                  ),
                  Text(
                    zodiacSign,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  // if (zodiacInfo != null && zodiacInfo!['element'] != null)
                  //   Text(
                  //     zodiacInfo!['element'] + ' Sign',
                  //     style: TextStyle(
                  //       color: Colors.white.withOpacity(0.9),
                  //       fontSize: 12,
                  //     ),
                  //   ),
                ],
              ),
            ),
            // Bottom hint
            if (zodiacSign != 'Unknown' && zodiacInfo != null)
              SizedBox(
                height: 20,
                child: Text(
                  'Tap for details',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getZodiacEmoji(String sign) {
    final emojiMap = {
      'Capricorn': '♑', 'Aquarius': '♒', 'Pisces': '♓', 'Aries': '♈',
      'Taurus': '♉', 'Gemini': '♊', 'Cancer': '♋', 'Leo': '♌',
      'Virgo': '♍', 'Libra': '♎', 'Scorpio': '♏', 'Sagittarius': '♐',
    };
    return emojiMap[sign] ?? '🔮';
  }

  void _showZodiacDetails(BuildContext context, String zodiac, Map<String, dynamic> info) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.only(top: 12),
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            // Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.amber[100],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber[50],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.nightlight_round,
                      color: Colors.amber[800],
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Zodiac Based On Western Astrology',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.amber[900],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          zodiac,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.amber[900],
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildInfoRow('Zodiac Sign', zodiac),
                  _buildInfoRow('Symbol', info['symbol'] ?? 'Unknown'),
                  _buildInfoRow('Element', info['element'] ?? 'Unknown'),
                  _buildInfoRow('Sign Ruler', info['ruler'] ?? 'Unknown'),
                  _buildInfoRow('Date Range', info['date_range'] ?? 'Unknown'),
                  const SizedBox(height: 12),
                  
                  _buildInfoRow('Strengths', info['strengths'] ?? 'No information available'),
                  _buildInfoRow('Weaknesses', info['weaknesses'] ?? 'No information available'),
                  
                  const SizedBox(height: 12),
                  _buildInfoRow('Lucky Color', info['lucky_color'] ?? 'Unknown'),
                  _buildNumberRow('Lucky Numbers', info['lucky_numbers'] ?? []),
                  _buildInfoRow('Lucky Day', info['lucky_day'] ?? 'Unknown'),
                  _buildInfoRow('Jewelry', info['jewelry'] ?? 'Unknown'),
                  
                  const SizedBox(height: 12),
                  _buildMatchRow('Best Match', info['best_match'] ?? []),
                  
                  const SizedBox(height: 12),
                  _buildCelebritiesSection('Celebrities', info['celebrities'] ?? []),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberRow(String label, List numbers) {
    if (numbers.isEmpty) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: numbers.map((num) => Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.amber[100],
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.amber[300]!),
                ),
                child: Center(
                  child: Text(
                    num.toString(),
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber[800],
                    ),
                  ),
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchRow(String label, List matches) {
    if (matches.isEmpty) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[200]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: matches.map((match) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.green[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.green[200]!),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _getZodiacEmoji(match.toString()),
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      match.toString(),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.green[800],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCelebritiesSection(String label, List celebrities) {
    if (celebrities.isEmpty) return const SizedBox.shrink();
    
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: celebrities.map((celebrity) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: Colors.purple[200]!),
              ),
              child: Text(
                celebrity.toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.purple[800],
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}