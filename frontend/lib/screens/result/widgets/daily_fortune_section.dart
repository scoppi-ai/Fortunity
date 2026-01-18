import 'package:flutter/material.dart';

class DailyFortuneSection extends StatelessWidget {
  final String luckyColor;
  final String advice;
  final List<dynamic>? favourable;
  final List<dynamic>? unfavourable;
  final Map<String, dynamic>? dailyFortune;

  const DailyFortuneSection({
    Key? key,
    required this.luckyColor,
    required this.advice,
    this.favourable,
    this.unfavourable,
    this.dailyFortune,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    print('[DailyFortuneSection] Daily fortune data: $dailyFortune');
    print('[DailyFortuneSection] Daily fortune is empty: ${dailyFortune?.isEmpty ?? true}');
    
    // Use daily fortune data if available, otherwise use defaults
    final hasFortuneData = dailyFortune?.isNotEmpty ?? false;
    
    // Get data from dailyFortune if available, otherwise use passed parameters
    final fortuneData = dailyFortune ?? {};
    final overallFortune = fortuneData['overall_fortune'] ?? 3;
    final fortuneSummary = fortuneData['daily_theme'] ?? advice;
    final personalMessage = fortuneData['personal_message'] ?? '';
    final meditation = fortuneData['meditation'] ?? '';
    final energyReading = fortuneData['energy_reading'] ?? {};
    final elementGuidance = fortuneData['element_guidance'] ?? {};
    final zodiacInsights = fortuneData['zodiac_insights'] ?? {};
    final colorTherapy = fortuneData['color_therapy'] ?? {};
    final wellnessTip = fortuneData['wellness_tip'] ?? '';
    final affirmation = fortuneData['affirmation'] ?? '';
    final actionGuide = fortuneData['action_guide'] ?? {};
    final dailyNumbers = fortuneData['daily_numbers'] ?? {};
    
    // Use passed recommendations if action guide is empty
    final recommendedActivities = (actionGuide['recommended'] as List<dynamic>?) ?? favourable ?? [];
    final avoidActivities = (actionGuide['avoid'] as List<dynamic>?) ?? unfavourable ?? [];

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.purple.shade300,
            Colors.purple.shade700,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.purple.shade200.withOpacity(0.5),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with sparkle icon
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.auto_awesome,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                const Text(
                  'Daily Fortune & Guidance',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Overall Fortune Stars
            if (overallFortune > 0) ...[
              _buildFortuneStars(overallFortune),
              const SizedBox(height: 16),
            ],

            // Fortune Summary
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.amber.shade300, size: 20),
                      const SizedBox(width: 8),
                      const Text(
                        'Today\'s Fortune',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    fortuneSummary,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Personal Message
            if (personalMessage.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.person, color: Colors.blue.shade300, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'Personal Insight',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      personalMessage,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Energy Reading
            if (energyReading.isNotEmpty) ...[
              _buildEnergyReading(energyReading),
              const SizedBox(height: 16),
            ],

            // Lucky Color
            _buildLuckyColor(
              colorTherapy['wear'] ?? luckyColor,
              colorTherapy['avoid'] ?? '',
              colorTherapy['environment'] ?? '',
            ),
            const SizedBox(height: 16),

            // Element Guidance
            if (elementGuidance.isNotEmpty) ...[
              _buildElementGuidance(elementGuidance),
              const SizedBox(height: 16),
            ],

            // Lucky Numbers
            if (dailyNumbers.isNotEmpty && dailyNumbers['lucky_numbers'] != null) ...[
              _buildLuckyNumbers(dailyNumbers['lucky_numbers']),
              const SizedBox(height: 16),
            ],

            // Meditation
            if (meditation.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo.shade400, Colors.purple.shade400],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.self_improvement, color: Colors.white, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'Meditation',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      meditation,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Wellness & Affirmation
            if (wellnessTip.isNotEmpty || affirmation.isNotEmpty) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade400.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.green.shade300.withOpacity(0.5)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (wellnessTip.isNotEmpty) ...[
                      Row(
                        children: [
                          Icon(Icons.spa, color: Colors.green.shade300, size: 20),
                          const SizedBox(width: 8),
                          const Text(
                            'Wellness Tip',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        wellnessTip,
                        style: const TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ],
                    if (wellnessTip.isNotEmpty && affirmation.isNotEmpty)
                      const SizedBox(height: 12),
                    if (affirmation.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.format_quote, color: Colors.amber.shade300, size: 20),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                '"$affirmation"',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFortuneStars(int stars) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Icon(
          index < stars ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 30,
        );
      }),
    );
  }

  Widget _buildEnergyReading(Map<String, dynamic> energyReading) {
    final physical = (energyReading['physical'] ?? 0).toDouble();
    final emotional = (energyReading['emotional'] ?? 0).toDouble();
    final intellectual = (energyReading['intellectual'] ?? 0).toDouble();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.battery_charging_full, color: Colors.green.shade300, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Energy Levels',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildEnergyBar('Physical', physical, Colors.red.shade300),
          const SizedBox(height: 8),
          _buildEnergyBar('Emotional', emotional, Colors.blue.shade300),
          const SizedBox(height: 8),
          _buildEnergyBar('Intellectual', intellectual, Colors.purple.shade300),
        ],
      ),
    );
  }

  Widget _buildEnergyBar(String label, double value, Color color) {
    // Value is already in 0-100 range from backend
    final normalizedValue = value / 100;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
            Text(
              '${value.toStringAsFixed(0)}%',
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 4),
        LinearProgressIndicator(
          value: normalizedValue.clamp(0.0, 1.0),
          backgroundColor: Colors.white.withOpacity(0.2),
          valueColor: AlwaysStoppedAnimation<Color>(color),
          minHeight: 6,
        ),
      ],
    );
  }

  Widget _buildLuckyColor(String wearColor, String avoidColor, String environmentColor) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.palette, color: Colors.pink.shade300, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Color Guidance',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildColorItem('Wear', wearColor, true),
              ),
              if (avoidColor.isNotEmpty) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: _buildColorItem('Avoid', avoidColor, false),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildColorItem(String label, String colorName, bool isLucky) {
    Color displayColor = _getColorFromName(colorName);
    
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isLucky ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: isLucky ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: displayColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              Text(
                colorName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getColorFromName(String colorName) {
  // First check for exact compound color matches
  switch (colorName) {
    case 'Sky Blue':
      return Colors.lightBlue;
    case 'Golden Yellow':
      return Colors.amber;
    case 'Navy Blue':
      return Colors.indigo[900]!;
    case 'Forest Green':
      return Colors.green[800]!;
    case 'Light Blue':
      return Colors.lightBlue[300]!;
    case 'Dark Brown':
      return Colors.brown[800]!;
    case 'Dark Yellow':
      return Colors.yellow[800]!;
    case 'Bright Red':
      return Colors.red[600]!;
    case 'Electric Blue':
      return Colors.blue[600]!;
    case 'Sea Green':
      return Colors.teal;
    case 'Maroon':
      return Colors.red[900]!;
  }
  
  // Handle compound colors like "Green with Gold accents"
  String baseColor = colorName.split(' ').first.toLowerCase();
  
  switch (baseColor) {
    case 'red':
      return Colors.red;
    case 'blue':
      return Colors.blue;
    case 'green':
      return Colors.green;
    case 'yellow':
      return Colors.yellow;
    case 'purple':
      return Colors.purple;
    case 'orange':
      return Colors.orange;
    case 'pink':
      return Colors.pink;
    case 'black':
      return Colors.black;
    case 'white':
      return Colors.white;
    case 'brown':
      return Colors.brown;
    case 'grey':
    case 'gray':
      return Colors.grey;
    case 'gold':
    case 'golden':
      return Colors.amber;
    case 'silver':
      return Colors.grey.shade300;
    case 'sky':
      return Colors.lightBlue;
    case 'navy':
      return Colors.indigo[900]!;
    case 'turquoise':
      return Colors.cyan;
    case 'mauve':
      return Colors.purple[300]!;
    case 'lilac':
      return Colors.purple[200]!;
    case 'violet':
      return Colors.deepPurple;
    default:
      return _parseHexColor(colorName);
  }
}

  Color _parseHexColor(String hexString) {
    try {
      if (hexString.startsWith('#')) {
        return Color(int.parse(hexString.substring(1), radix: 16) | 0xFF000000);
      }
      return Colors.grey;
    } catch (e) {
      return Colors.grey;
    }
  }

  Widget _buildElementGuidance(Map<String, dynamic> guidance) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.nature, color: Colors.green.shade300, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Element Guidance',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (guidance['morning_ritual'] != null)
            _buildGuidanceItem(Icons.wb_sunny, 'Morning', guidance['morning_ritual']),
          if (guidance['power_hours'] != null)
            _buildGuidanceItem(Icons.access_time, 'Power Hours', guidance['power_hours']),
          if (guidance['lucky_directions'] != null)
            _buildGuidanceItem(Icons.explore, 'Lucky Directions', guidance['lucky_directions']),
          if (guidance['enhancement_tip'] != null)
            _buildGuidanceItem(Icons.tips_and_updates, 'Enhancement', guidance['enhancement_tip']),
        ],
      ),
    );
  }

  Widget _buildGuidanceItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white60, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLuckyNumbers(List<dynamic> numbers) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.casino, color: Colors.amber.shade300, size: 20),
              const SizedBox(width: 8),
              const Text(
                'Lucky Numbers',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: numbers.map((number) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.amber.shade400, Colors.orange.shade400],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.withOpacity(0.5),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  number.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            )).toList(),
          ),
        ],
      ),
    );
  }
}