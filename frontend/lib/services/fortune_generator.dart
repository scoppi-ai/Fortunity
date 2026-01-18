// lib/services/fortune_generator.dart

import 'package:fortunity/services/bazi_calculator.dart';
import 'package:fortunity/services/officer_day_calculator.dart';
import 'package:fortunity/services/biorhythm_calculator.dart';
import 'package:fortunity/data/officer_day_details.dart';
import 'package:fortunity/data/element_guidance.dart';
import 'dart:math' as math;

class FortuneGenerator {
  /// Generate complete daily fortune data
  static Map<String, dynamic> generateDailyFortune(DateTime birthDate) {
    DateTime today = DateTime.now();
    
    // Calculate BaZi
    Map<String, dynamic> baziData = BaZiCalculator.getBaZiPillars(birthDate);
    
    // Get Officer Day information
    Map<String, dynamic> officerDayInfo = OfficerDayCalculator.getDayOfficerWithDate(today);
    String officerDayName = officerDayInfo['officer'] ?? 'Unknown';
    
    // Get officer day details
    OfficerDayDetails? officerDetails = officerDayDetails[officerDayName];
    
    // Calculate element balance
    Map<String, int> elementCounts = BaZiCalculator.calculateElementCounts(baziData);
    String dominantElement = BaZiCalculator.getDominantElement(baziData);
    List<String> favorableElements = BaZiCalculator.getFavorableElements(baziData as String);
    
    // Calculate biorhythms
    Map<String, double> biorhythms = BiorhythmCalculator.calculate(birthDate, today);
    
    // Generate daily fortune content
    Map<String, dynamic> dailyFortune = _generateFortuneContent(
      officerDay: officerDayName,
      dominantElement: dominantElement,
      favorableElements: favorableElements,
      biorhythms: biorhythms,
      baziData: baziData,
    );
    
    return {
      'bazi': baziData,
      'officer_day': {
        'name': officerDayName,
        'details': officerDetails != null ? {
          'meaning': officerDetails.meaning,
          'auspicious': officerDetails.auspicious,
          'inauspicious': officerDetails.inauspicious,
        } : null,
        'branch_info': {
          'month': officerDayInfo['monthBranchEng'],
          'day': officerDayInfo['dayBranchEng'],
        },
        'is_jieqi': officerDayInfo['isJieQiDay'] ?? false,
        'jieqi_name': officerDayInfo['jieqiName'],
      },
      'element_balance': elementCounts,
      'dominant_element': dominantElement,
      'favorable_elements': favorableElements,
      'biorhythms': biorhythms,
      'daily_fortune': dailyFortune,
      'generated_at': DateTime.now().toIso8601String(),
    };
  }
  
  /// Generate fortune content based on calculations
  static Map<String, dynamic> _generateFortuneContent({
    required String officerDay,
    required String dominantElement,
    required List<String> favorableElements,
    required Map<String, double> biorhythms,
    required Map<String, dynamic> baziData,
  }) {
    // Calculate fortune stars (1-5)
    int stars = _calculateStars(officerDay, biorhythms);
    
    // Generate personalized message
    String message = _generatePersonalizedMessage(
      officerDay: officerDay,
      dominantElement: dominantElement,
      biorhythms: biorhythms,
    );
    
    // Get element-based recommendations
    Map<String, dynamic> elementGuidance = _getElementGuidance(
      dominantElement: dominantElement,
      favorableElements: favorableElements,
    );
    
    // Generate lucky numbers
    List<int> luckyNumbers = _generateLuckyNumbers(
      dominantElement: dominantElement,
      date: DateTime.now(),
    );
    
    // Get meditation message
    String meditationMessage = _getMeditationMessage(officerDay, dominantElement);
    
    return {
      'stars': stars,
      'overall_fortune': _getOverallFortune(stars),
      'message': message,
      'summary': _generateSummary(officerDay, stars),
      'lucky_colors': elementGuidance['colors'],
      'avoid_colors': elementGuidance['avoidColors'],
      'lucky_numbers': luckyNumbers,
      'lucky_directions': elementGuidance['directions'],
      'power_hours': elementGuidance['powerHours'],
      'element_tips': elementGuidance['tips'],
      'energy_levels': {
        'physical': biorhythms['physical']?.round() ?? 0,
        'emotional': biorhythms['emotional']?.round() ?? 0,
        'intellectual': biorhythms['intellectual']?.round() ?? 0,
      },
      'meditation_message': meditationMessage,
      'action_guide': _getActionGuide(officerDay),
    };
  }
  
  /// Calculate fortune stars (1-5) based on officer day and biorhythms
  static int _calculateStars(String officerDay, Map<String, double> biorhythms) {
    // Base stars based on officer day
    Map<String, int> officerDayStars = {
      'Success': 5,
      'Open': 4,
      'Harvest': 4,
      'Establish': 4,
      'Full': 4,
      'Balance': 3,
      'Stable': 3,
      'Execute': 3,
      'Remove': 3,
      'Close': 2,
      'Danger': 2,
      'Break': 1,
    };
    
    int baseStars = officerDayStars[officerDay] ?? 3;
    
    // Adjust based on biorhythms
    double avgBiorhythm = (
      (biorhythms['physical'] ?? 0) +
      (biorhythms['emotional'] ?? 0) +
      (biorhythms['intellectual'] ?? 0)
    ) / 3;
    
    // If biorhythms are very high (>50), add a star
    // If very low (<-50), subtract a star
    if (avgBiorhythm > 50) {
      baseStars = math.min(5, baseStars + 1);
    } else if (avgBiorhythm < -50) {
      baseStars = math.max(1, baseStars - 1);
    }
    
    return baseStars;
  }
  
  /// Generate personalized message
  static String _generatePersonalizedMessage({
    required String officerDay,
    required String dominantElement,
    required Map<String, double> biorhythms,
  }) {
    // Officer day specific messages
    Map<String, String> officerMessages = {
      'Establish': 'Today\'s energy supports new beginnings. Your $dominantElement nature aligns perfectly with initiating projects.',
      'Remove': 'Release what no longer serves you. Your $dominantElement element helps you clear space for growth.',
      'Full': 'Abundance flows your way! Your $dominantElement energy attracts prosperity and success.',
      'Balance': 'Seek harmony in all interactions. Your $dominantElement nature brings equilibrium to relationships.',
      'Stable': 'Build lasting foundations today. Your $dominantElement element provides the stability you need.',
      'Execute': 'Take decisive action! Your $dominantElement energy empowers you to implement your plans.',
      'Break': 'Avoid major decisions today. Your $dominantElement nature suggests focusing on rest and reflection.',
      'Danger': 'Proceed with caution. Your $dominantElement element guides you to prioritize safety and protection.',
      'Success': 'Everything you touch turns to gold! Your $dominantElement energy is at its peak.',
      'Harvest': 'Reap the rewards of your efforts. Your $dominantElement nature attracts recognition and gains.',
      'Open': 'Welcome new opportunities! Your $dominantElement energy opens doors and hearts.',
      'Close': 'Turn inward for answers. Your $dominantElement element supports meditation and self-reflection.',
    };
    
    String baseMessage = officerMessages[officerDay] ?? 
      'Trust your $dominantElement nature to guide you through today\'s energies.';
    
    // Add biorhythm insight
    String biorhythmInsight = '';
    if (biorhythms['physical']! > 50) {
      biorhythmInsight = ' Your physical energy is high - perfect for active pursuits.';
    } else if (biorhythms['emotional']! > 50) {
      biorhythmInsight = ' Your emotional intelligence shines - trust your feelings.';
    } else if (biorhythms['intellectual']! > 50) {
      biorhythmInsight = ' Your mental clarity is exceptional - solve complex problems.';
    }
    
    return baseMessage + biorhythmInsight;
  }
  
  /// Get element-based guidance
  static Map<String, dynamic> _getElementGuidance({
    required String dominantElement,
    required List<String> favorableElements,
  }) {
    // This would come from your element_guidance.dart file
    Map<String, Map<String, dynamic>> elementData = {
      'Wood': {
        'colors': ['Green', 'Blue', 'Turquoise'],
        'avoidColors': ['White', 'Gold'],
        'directions': ['East', 'Southeast'],
        'powerHours': ['3-5 AM', '5-7 AM'],
        'tips': 'Spend time in nature, practice flexibility',
      },
      'Fire': {
        'colors': ['Red', 'Purple', 'Pink'],
        'avoidColors': ['Black', 'Blue'],
        'directions': ['South'],
        'powerHours': ['9-11 AM', '11 AM-1 PM'],
        'tips': 'Express creativity, share your warmth',
      },
      'Earth': {
        'colors': ['Yellow', 'Brown', 'Beige'],
        'avoidColors': ['Green', 'Blue'],
        'directions': ['Center', 'Southwest', 'Northeast'],
        'powerHours': ['1-3 PM', '7-9 PM'],
        'tips': 'Stay grounded, nurture relationships',
      },
      'Metal': {
        'colors': ['White', 'Gold', 'Silver'],
        'avoidColors': ['Red', 'Purple'],
        'directions': ['West', 'Northwest'],
        'powerHours': ['3-5 PM', '5-7 PM'],
        'tips': 'Focus on organization, appreciate beauty',
      },
      'Water': {
        'colors': ['Black', 'Blue', 'Navy'],
        'avoidColors': ['Yellow', 'Brown'],
        'directions': ['North'],
        'powerHours': ['9-11 PM', '11 PM-1 AM'],
        'tips': 'Go with the flow, trust intuition',
      },
    };
    
    return elementData[dominantElement] ?? elementData['Wood']!;
  }
  
  /// Generate lucky numbers
  static List<int> _generateLuckyNumbers(
    {required String dominantElement, required DateTime date}
  ) {
    Map<String, List<int>> elementNumbers = {
      'Wood': [3, 4, 8],
      'Fire': [2, 7, 9],
      'Earth': [5, 0],
      'Metal': [6, 1],
      'Water': [1, 6],
    };
    
    List<int> baseNumbers = elementNumbers[dominantElement] ?? [1, 2, 3];
    
    // Add date-based variation
    int dayNumber = date.day % 10;
    if (dayNumber > 0 && !baseNumbers.contains(dayNumber)) {
      baseNumbers.add(dayNumber);
    }
    
    return baseNumbers..sort();
  }
  
  /// Get meditation message
  static String _getMeditationMessage(String officerDay, String dominantElement) {
    Map<String, String> messages = {
      'Establish': 'Plant seeds of intention with mindful breathing',
      'Remove': 'Release negativity with each exhale',
      'Full': 'Embrace abundance with gratitude meditation',
      'Balance': 'Find your center through balanced breathing',
      'Stable': 'Root yourself with grounding meditation',
      'Execute': 'Energize your actions with dynamic breathing',
      'Break': 'Rest in stillness and silence',
      'Danger': 'Protect your energy with visualization',
      'Success': 'Celebrate achievements with joy meditation',
      'Harvest': 'Gather insights through reflection',
      'Open': 'Open your heart with loving-kindness',
      'Close': 'Journey inward with deep meditation',
    };
    
    return messages[officerDay] ?? 'Connect with your $dominantElement element through mindful breathing';
  }
  
  /// Get overall fortune description
  static String _getOverallFortune(int stars) {
    switch (stars) {
      case 5:
        return 'Exceptional';
      case 4:
        return 'Very Good';
      case 3:
        return 'Moderate';
      case 2:
        return 'Challenging';
      case 1:
        return 'Difficult';
      default:
        return 'Moderate';
    }
  }
  
  /// Generate summary
  static String _generateSummary(String officerDay, int stars) {
    if (stars >= 4) {
      return 'Today is a $officerDay day bringing excellent opportunities for ${_getOfficerFocus(officerDay)}.';
    } else if (stars >= 3) {
      return 'A $officerDay day with balanced energy. Focus on ${_getOfficerFocus(officerDay)} for best results.';
    } else {
      return 'Today\'s $officerDay energy requires caution. Best to ${_getCautionAdvice(officerDay)}.';
    }
  }
  
  static String _getOfficerFocus(String officerDay) {
    Map<String, String> focus = {
      'Establish': 'new beginnings and fresh starts',
      'Remove': 'letting go and cleansing',
      'Full': 'abundance and prosperity',
      'Balance': 'harmony and cooperation',
      'Stable': 'building foundations',
      'Execute': 'taking action',
      'Break': 'rest and reflection',
      'Danger': 'protection and caution',
      'Success': 'achievements and celebrations',
      'Harvest': 'collecting rewards',
      'Open': 'welcoming opportunities',
      'Close': 'inner reflection',
    };
    return focus[officerDay] ?? 'personal growth';
  }
  
  static String _getCautionAdvice(String officerDay) {
    Map<String, String> advice = {
      'Break': 'avoid major decisions and focus on rest',
      'Danger': 'prioritize safety and avoid risks',
      'Close': 'postpone new ventures and maintain current projects',
    };
    return advice[officerDay] ?? 'proceed carefully';
  }
  
  /// Get action guide based on officer day
  static Map<String, List<String>> _getActionGuide(String officerDay) {
    return {
      'recommended': officerDayDetails[officerDay]?.auspicious.take(5).toList() ?? [],
      'avoid': officerDayDetails[officerDay]?.inauspicious.take(3).toList() ?? [],
    };
  }
}