import 'package:flutter/material.dart';

class ChineseZodiacSection extends StatelessWidget {
  final Map<String, dynamic> pillars;
  final Map<String, dynamic> zodiacInfo;

  const ChineseZodiacSection({
    super.key,
    required this.pillars,
    required this.zodiacInfo,
  });

  @override
  Widget build(BuildContext context) {
    // Debug prints
    print('[ChineseZodiacSection] pillars: $pillars');
    print('[ChineseZodiacSection] zodiacInfo: $zodiacInfo');
    
    // Handle the case where only day pillar is passed
    final yearPillar = pillars['year'] ?? {};
    final dayPillar = pillars['day'] ?? {};
    
    print('[ChineseZodiacSection] yearPillar: $yearPillar');
    print('[ChineseZodiacSection] dayPillar: $dayPillar');
    
    // Get zodiac from multiple sources
    String zodiacAnimal = 'Unknown';
    
    // Try to get from zodiacInfo first
    if (zodiacInfo.isNotEmpty && zodiacInfo['sign'] != null) {
      zodiacAnimal = zodiacInfo['sign'];
    } 
    // Then try year pillar
    else if (yearPillar.isNotEmpty && yearPillar['zodiac'] != null) {
      zodiacAnimal = yearPillar['zodiac'];
    }
    // If we only have day pillar, we can't determine the year zodiac
    else if (dayPillar.isNotEmpty && dayPillar['zodiac'] != null) {
      // This would be the day's zodiac, not the birth year zodiac
      print('[ChineseZodiacSection] Warning: Only day zodiac available, not year zodiac');
    }
    
    print('[ChineseZodiacSection] Final zodiacAnimal: $zodiacAnimal');
    
    final String yearStem = yearPillar['stem'] ?? '';
    final String yearBranch = yearPillar['branch'] ?? '';

    // Zodiac emoji mapping
    final Map<String, String> zodiacEmojis = {
      'Rat': '🐀', 'Ox': '🐂', 'Tiger': '🐅', 'Rabbit': '🐇',
      'Dragon': '🐉', 'Snake': '🐍', 'Horse': '🐎', 'Goat': '🐐',
      'Monkey': '🐒', 'Rooster': '🐓', 'Dog': '🐕', 'Pig': '🐖',
    };

    return GestureDetector(
      onTap: () {
        if (zodiacAnimal != 'Unknown') {
          _showZodiacDetails(context, zodiacAnimal, zodiacInfo);
        }
      },
      child: Container(
        height: 200,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.red[400]!, Colors.red[600]!],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.red.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Column(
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
                          Icons.star,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Chinese Zodiac',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (zodiacAnimal != 'Unknown')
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
                        zodiacEmojis[zodiacAnimal] ?? '🔮',
                        style: const TextStyle(fontSize: 40),
                      ),
                      Text(
                        zodiacAnimal,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (yearStem.isNotEmpty && yearBranch.isNotEmpty)
                        Text(
                          '$yearStem $yearBranch',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                // Bottom hint
                if (zodiacAnimal != 'Unknown')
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
            );
          },
        ),
      ),
    );
  }

  void _showZodiacDetails(BuildContext context, String zodiac, Map<String, dynamic> info) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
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
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.red[50],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.star,
                      color: Colors.red[600],
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chinese Zodiac',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          zodiac,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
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
            const Divider(),
            // Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _buildDetailSection(
                    'Characteristics',
                    info['characteristics'] ?? 'No information available',
                    Icons.psychology,
                  ),
                  _buildListSection(
                    'Lucky Colors',
                    info['lucky_colors'] ?? [],
                    Icons.palette,
                    Colors.green,
                  ),
                  _buildListSection(
                    'Unlucky Colors',
                    info['unlucky_colors'] ?? [],
                    Icons.palette_outlined,
                    Colors.red,
                  ),
                  _buildDetailSection(
                    'Lucky Flowers',
                    info['lucky_flowers'] ?? 'No information available',
                    Icons.local_florist,
                  ),
                  _buildNumberSection(
                    'Lucky Numbers',
                    info['lucky_numbers'] ?? [],
                    Colors.green,
                  ),
                  _buildNumberSection(
                    'Unlucky Numbers',
                    info['unlucky_numbers'] ?? [],
                    Colors.red,
                  ),
                  _buildCompatibilitySection(
                    'Compatible Signs',
                    info['compatible_signs'] ?? [],
                    Colors.green,
                  ),
                  _buildCompatibilitySection(
                    'Incompatible Signs',
                    info['incompatible_signs'] ?? [],
                    Colors.red,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, String content, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: Colors.grey[700]),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              content,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListSection(String title, List items, IconData icon, Color color) {
    if (items.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: color),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: items.map((item) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Text(
                item.toString(),
                style: TextStyle(
                  fontSize: 13,
                  color: color,
                  fontWeight: FontWeight.w500,
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNumberSection(String title, List numbers, Color color) {
    if (numbers.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: numbers.map((num) => Container(
              margin: const EdgeInsets.only(right: 8),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
                border: Border.all(color: color, width: 2),
              ),
              child: Center(
                child: Text(
                  num.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCompatibilitySection(String title, List signs, Color color) {
    if (signs.isEmpty) return const SizedBox.shrink();
    
    final Map<String, String> signEmojis = {
      'Rat': '🐀', 'Ox': '🐂', 'Tiger': '🐅', 'Rabbit': '🐇',
      'Dragon': '🐉', 'Snake': '🐍', 'Horse': '🐎', 'Goat': '🐐',
      'Monkey': '🐒', 'Rooster': '🐓', 'Dog': '🐕', 'Pig': '🐖',
    };
    
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: signs.map<Widget>((sign) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    signEmojis[sign] ?? '🔮',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    sign.toString(),
                    style: TextStyle(
                      fontSize: 13,
                      color: color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}