import 'package:flutter/material.dart';

class ElementBalanceSection extends StatelessWidget {
  final Map<String, dynamic> elements;
  final Map<String, double>? elementPercentages; // New optional parameter

  const ElementBalanceSection({
    super.key,
    required this.elements,
    this.elementPercentages,
  });

  @override
  Widget build(BuildContext context) {
    final elementColors = {
      'Wood': Colors.green,
      'Fire': Colors.red,
      'Earth': Colors.brown,
      'Metal': Colors.grey,
      'Water': Colors.blue,
    };

    final elementIcons = {
      'Wood': Icons.park,
      'Fire': Icons.local_fire_department,
      'Earth': Icons.terrain,
      'Metal': Icons.hardware,
      'Water': Icons.water_drop,
    };

    final elementMeanings = {
      'Wood': 'Growth, flexibility, creativity',
      'Fire': 'Passion, energy, leadership',
      'Earth': 'Stability, nurturing, reliability',
      'Metal': 'Discipline, precision, strength',
      'Water': 'Wisdom, adaptability, intuition',
    };

    // Use percentages if provided, otherwise calculate from counts
    Map<String, double> percentages;
    String dominantElement = '';
    double maxPercentage = 0;
    
    if (elementPercentages != null) {
      // Use the new percentage-based system
      percentages = elementPercentages!;
      percentages.forEach((element, percentage) {
        if (percentage > maxPercentage) {
          maxPercentage = percentage;
          dominantElement = element;
        }
      });
    } else {
      // Fallback to old count-based system
      percentages = {};
      int total = 0;
      int maxValue = 0;
      
      elements.forEach((key, value) {
        total += (value as int);
        if (value > maxValue) {
          maxValue = value;
          dominantElement = key;
        }
      });
      
      // Convert counts to percentages
      if (total > 0) {
        elements.forEach((key, value) {
          percentages[key] = ((value as int) / total) * 100;
        });
      }
    }

    // Determine balance status based on percentage
    String getBalanceStatus(double percentage) {
      if (percentage < 15) return 'Weak';
      if (percentage <= 30) return 'Balanced';
      return 'Strong';
    }

    Color getStatusColor(double percentage) {
      if (percentage < 15) return Colors.orange;
      if (percentage <= 30) return Colors.green;
      return Colors.blue;
    }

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
                  color: Colors.orange[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.balance,
                  color: Colors.orange[700],
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Element Balance',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      'Based on Year, Month & Day',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    Text(
                      'Dominant: $dominantElement',
                      style: TextStyle(
                        fontSize: 14,
                        color: elementColors[dominantElement] ?? Colors.grey,
                        fontWeight: FontWeight.w500,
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
          
          const SizedBox(height: 24),
          
          // Element Bars
          ...['Wood', 'Fire', 'Earth', 'Metal', 'Water'].map((element) {
            final percentage = percentages[element] ?? 0.0;
            final color = elementColors[element] ?? Colors.grey;
            final icon = elementIcons[element] ?? Icons.circle;
            final meaning = elementMeanings[element] ?? '';
            final isDominant = element == dominantElement;
            final status = getBalanceStatus(percentage);
            final statusColor = getStatusColor(percentage);
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                          border: isDominant 
                            ? Border.all(color: color, width: 2)
                            : null,
                        ),
                        child: Icon(
                          icon,
                          color: color,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      element,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: isDominant 
                                          ? FontWeight.bold 
                                          : FontWeight.w500,
                                        color: Colors.grey[800],
                                      ),
                                    ),
                                    Text(
                                      meaning,
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: statusColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: statusColor.withOpacity(0.5),
                                        ),
                                      ),
                                      child: Text(
                                        status,
                                        style: TextStyle(
                                          fontSize: 11,
                                          color: statusColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '${percentage.toStringAsFixed(0)}%',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: color,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Stack(
                              children: [
                                Container(
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: color.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                                FractionallySizedBox(
                                  widthFactor: (percentage / 100).clamp(0.0, 1.0),
                                  child: Container(
                                    height: 8,
                                    decoration: BoxDecoration(
                                      color: color,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }).toList(),
          
          // Balance Advice
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple[50]!, Colors.indigo[50]!],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.purple[100]!),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.auto_awesome,
                      color: Colors.purple[600],
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Your Personal Balance Guide',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[800],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.35,
                  ),
                  child: SingleChildScrollView(
                    child: Text(
                      _getPersonalizedAdvice(dominantElement, percentages),
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey[700],
                        height: 1.5,
                      ),
                      softWrap: true,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getPersonalizedAdvice(String dominant, Map<String, double> percentages) {
    // Find weak elements (percentage < 10%)
    List<String> weakElements = [];
    
    percentages.forEach((element, percentage) {
      if (percentage < 10) {
        weakElements.add(element);
      }
    });

    if (weakElements.isEmpty) {
      return 'Excellent balance! Your $dominant energy (${percentages[dominant]?.toStringAsFixed(0)}%) gives you natural ${_getElementStrength(dominant)}. All your elements are well-represented, creating a harmonious foundation for your daily life.';
    } 
    
    // Build practical advice
    String advice = 'Your $dominant energy (${percentages[dominant]?.toStringAsFixed(0)}%) provides ${_getElementStrength(dominant)}.';
    
    if (weakElements.isNotEmpty) {
      advice += '\n\n✨ STRENGTHEN THESE ELEMENTS:\n';
      
      for (String element in weakElements) {
        advice += '\n${_getElementAdvice(element)}';
      }
      
      advice += '\n💡 TIP: Pick 1-2 actions that resonate with you and make them part of your routine. Small consistent steps create lasting balance.';
    }
    
    return advice.trim();
  }

  String _getElementAdvice(String element) {
    switch (element) {
      case 'Wood':
        return '''🌳 Wood Energy:
  • Environment: Keep plants, use wooden furniture
  • Activities: Morning walks, yoga, stretching
  • Timing: Most active 5-7 AM and spring season
  • Diet: Leafy greens, sour foods, green tea
''';
      case 'Fire':
        return '''🔥 Fire Energy:
  • Environment: Bright lighting, candles, fireplace
  • Activities: Cardio, dancing, social gatherings
  • Timing: Peak energy 11 AM-1 PM and summer
  • Diet: Spicy foods, red fruits, warm drinks
''';
      case 'Earth':
        return '''🏔️ Earth Energy:
  • Environment: Ceramics, crystals, earth tones
  • Activities: Meditation, gardening, grounding
  • Timing: Transition times between seasons
  • Diet: Root vegetables, grains, sweet foods
''';
      case 'Metal':
        return '''⚪ Metal Energy:
  • Environment: Metal decor, organized spaces
  • Activities: Breathing exercises, precision work
  • Timing: Most active 3-7 PM and autumn
  • Diet: White foods, pungent flavors, rice
''';
      case 'Water':
        return '''💧 Water Energy:
  • Environment: Fountains, aquariums, mirrors
  • Activities: Swimming, tai chi, meditation
  • Timing: Peak energy 9 PM-1 AM and winter
  • Diet: Seafood, salty foods, plenty of water
''';
      default:
        return '';
    }
  }

  String _getElementStrength(String element) {
    switch (element) {
      case 'Wood':
        return 'growth and flexibility';
      case 'Fire':
        return 'passion and leadership';
      case 'Earth':
        return 'stability and reliability';
      case 'Metal':
        return 'discipline and clarity';
      case 'Water':
        return 'wisdom and adaptability';
      default:
        return 'balanced energy';
    }
  }

  void _showInfoDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('Understanding Your Elements'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your element balance is calculated from your BaZi (Four Pillars) birth chart using Year, Month, and Day pillars.\n',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue[200]!),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: Colors.blue[700], size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Hour Pillar Note: The fourth pillar (Hour) is not calculated as most people don\'t know their exact birth time. We use 12:00 PM as default for maximum accuracy.',
                      style: TextStyle(fontSize: 13, color: Colors.blue[900]),
                    ),
                  ),
                ],
              ),
            ),
            const Text(
              'Element Balance Levels:',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            _buildInfoRow('<15%', 'Weak', 'Element needs strengthening', Colors.orange),
            _buildInfoRow('15-30%', 'Balanced', 'Healthy presence', Colors.green),
            _buildInfoRow('>30%', 'Strong', 'Dominant element', Colors.blue),
            const SizedBox(height: 16),
             Text(
              'This calculation includes:\n• Main elements from heavenly stems\n• Main elements from earthly branches\n• Hidden stems within branches\n\nWith hidden stems included, most people have all five elements present. A perfectly balanced chart would show 20% for each element, but variations are normal and reflect your unique energy signature.',
              style: TextStyle(fontSize: 13, color: Colors.grey[700]),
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

  Widget _buildInfoRow(String range, String status, String meaning, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: color.withOpacity(0.5)),
            ),
            child: Text(
              range,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 13, color: Colors.black87),
                children: [
                  TextSpan(
                    text: '$status: ',
                    style: TextStyle(fontWeight: FontWeight.bold, color: color),
                  ),
                  TextSpan(text: meaning),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}