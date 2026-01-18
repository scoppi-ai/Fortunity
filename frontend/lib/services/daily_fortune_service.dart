// lib/services/daily_fortune_service.dart

import 'dart:math';
import '../data/element_guidance.dart';
import '../data/daily_fortune_data.dart';
import '../data/officer_day_details.dart';

class DailyFortuneService {
  static Map<String, dynamic> generateDailyFortune({
    required DateTime birthDate,
    required DateTime currentDate,
    required String officerDay,
    required String dominantElement,
    required String chineseZodiac,
    required String westernZodiac,
  }) {
    // Get detailed officer day information from officer_day_details.dart
    final OfficerDayDetails? officerDetails = officerDayDetails[officerDay];
    
    // Create officer fortune data from the detailed information
    Map<String, dynamic> officerFortune = {
      'energy': _getOfficerEnergy(officerDay),
      'fortune_boost': _getFortuneBoostAreas(officerDay),
      'caution_areas': _getCautionAreas(officerDay),
      'daily_theme': DailyFortuneData.officerDayFortune[officerDay]?['daily_theme'] ?? 
      'Today brings balanced energy for steady progress.',
      'meditation': _getOfficerMeditation(officerDay),
    };
    
    // Get element guidance
    Map<String, dynamic> elementGuide = ElementGuidance.getGuidance(dominantElement);
    
    // Get zodiac influences
    Map<String, dynamic> chineseDaily = 
        DailyFortuneData.chineseZodiacDaily[chineseZodiac] ?? {};
    Map<String, String> westernDaily = 
        DailyFortuneData.westernZodiacDaily[westernZodiac] ?? {};
    
    // Calculate biorhythm
    int daysLived = currentDate.difference(birthDate).inDays;
    double physical = (sin(2 * pi * daysLived / 23)).abs();
    double emotional = (sin(2 * pi * daysLived / 28)).abs();
    double intellectual = (sin(2 * pi * daysLived / 33)).abs();
    
    // Generate lucky numbers based on birth date and officer day
    Random random = Random(birthDate.millisecondsSinceEpoch + officerDay.hashCode);
    List<int> luckyNumbers = List.generate(3, (_) => random.nextInt(49) + 1)..sort();
    
    // Determine overall fortune level (1-5 stars)
    int fortuneScore = 3; // Base score
    if (["Success", "Full", "Harvest", "Open"].contains(officerDay)) {
      fortuneScore += 1;
    }
    if (["Danger", "Break"].contains(officerDay)) {
      fortuneScore -= 1;
    }
    if (physical > 0.8 || emotional > 0.8) {
      fortuneScore += 1;
    }
    fortuneScore = fortuneScore.clamp(1, 5);
    
    // Generate personalized message based on birth officer day
    final personalMessage = "As a $chineseZodiac born under $westernZodiac, "
    "today's ${officerFortune['energy']} energy enhances your natural "
    "${elementGuide['affirmation'].split(' ')[1]} qualities.";
    
    // Get recommended activities from officer day details
    List<String> recommendedActivities = officerDetails?.auspicious.take(5).toList() ?? [];
    List<String> avoidActivities = officerDetails?.inauspicious.toList() ?? [];
    
    return {
      "date": "${currentDate.year}-${currentDate.month.toString().padLeft(2, '0')}-${currentDate.day.toString().padLeft(2, '0')}",
      "birth_officer_day": officerDay,
      "overall_fortune": fortuneScore,
      "fortune_summary": officerFortune['daily_theme'],
      "personal_message": personalMessage,
      "meditation": officerFortune['meditation'],
      
      "energy_reading": {
        "physical": (physical * 100).round(),
        "emotional": (emotional * 100).round(),
        "intellectual": (intellectual * 100).round()
      },
      
      "element_guidance": {
        "morning_ritual": elementGuide['morning_ritual'],
        "power_hours": elementGuide['power_hours'],
        "lucky_directions": elementGuide['lucky_directions'],
        "enhancement_tip": elementGuide['enhance'],
        "avoid": elementGuide['avoid']
      },
      
      "zodiac_insights": {
        "chinese_zodiac": {
          "best_hours": chineseDaily['best_hours'] ?? "",
          "lucky_activities": List<String>.from(chineseDaily['lucky_activities'] ?? []),
          "daily_mantra": chineseDaily['daily_mantra'] ?? ""
        },
        "western_zodiac": {
          "power_day": westernDaily['power_day'] ?? "",
          "energy_peak": westernDaily['energy_peak'] ?? "",
          "focus_area": westernDaily['focus'] ?? ""
        }
      },
      
      "daily_numbers": {
        "lucky_numbers": luckyNumbers,
        "power_hour": chineseDaily['best_hours']?.split(" - ")[0] ?? "9 AM"
      },
      
      "action_guide": {
        "recommended": recommendedActivities,
        "avoid": avoidActivities,
        "best_decision_time": elementGuide['power_hours'].split(", ")[0],
        "meditation_time": "Before sleep"
      },
      
      "color_therapy": {
        "wear": _getLuckyColor(dominantElement, officerDay),
        "avoid": _getAvoidColor(dominantElement),
        "environment": _getEnvironmentColor(westernZodiac)
      },
      
      "wellness_tip": _generateWellnessTipPersonalized(dominantElement, officerDay, currentDate, birthDate),
      
      "affirmation": elementGuide['affirmation']
    };
  }
  
  // Helper methods for officer day energy and attributes
  static String _getOfficerEnergy(String officerDay) {
    const Map<String, String> energyMap = {
      'Establish': 'Initiating',
      'Remove': 'Cleansing',
      'Full': 'Abundant',
      'Balance': 'Harmonizing',
      'Stable': 'Grounding',
      'Execute': 'Decisive',
      'Break': 'Transforming',
      'Danger': 'Cautious',
      'Success': 'Achieving',
      'Harvest': 'Receiving',
      'Open': 'Expanding',
      'Close': 'Reflecting',
    };
    return energyMap[officerDay] ?? 'Balanced';
  }
  
  static List<String> _getFortuneBoostAreas(String officerDay) {
    const Map<String, List<String>> boostMap = {
      'Establish': ['career', 'new_ventures'],
      'Remove': ['health', 'relationships'],
      'Full': ['wealth', 'social'],
      'Balance': ['relationships', 'negotiations'],
      'Stable': ['commitments', 'planning'],
      'Execute': ['leadership', 'implementation'],
      'Break': ['change', 'endings'],
      'Danger': ['awareness', 'protection'],
      'Success': ['goals', 'recognition'],
      'Harvest': ['income', 'collections'],
      'Open': ['opportunities', 'networking'],
      'Close': ['rest', 'meditation'],
    };
    return boostMap[officerDay] ?? ['general'];
  }
  
  static List<String> _getCautionAreas(String officerDay) {
    const Map<String, List<String>> cautionMap = {
      'Establish': ['endings', 'ceremonies'],
      'Remove': ['beginnings', 'partnerships'],
      'Full': ['downsizing', 'separations'],
      'Balance': ['competition', 'disputes'],
      'Stable': ['travel', 'temporary'],
      'Execute': ['rest', 'postponing'],
      'Break': ['building', 'celebrations'],
      'Danger': ['investments', 'ceremonies'],
      'Success': ['endings', 'destruction'],
      'Harvest': ['giving', 'lending'],
      'Open': ['privacy', 'closures'],
      'Close': ['expansion', 'social'],
    };
    return cautionMap[officerDay] ?? ['extremes'];
  }
  
  static String _getOfficerMeditation(String officerDay) {
    const Map<String, String> meditationMap = {
      'Establish': 'Plant seeds of intention today, for they will grow into tomorrow\'s success.',
      'Remove': 'Let go of the old to make room for blessings waiting to enter your life.',
      'Full': 'Gratitude multiplies blessings. Count your fortunes and they shall increase.',
      'Balance': 'In stillness, find your center. From balance, all things flow harmoniously.',
      'Stable': 'Like a mountain, be unmoved by passing storms. Stability is your strength.',
      'Execute': 'The warrior acts with purpose. Channel your will into focused action.',
      'Break': 'Sometimes we must break to breakthrough. Trust the transformation process.',
      'Danger': 'The wise navigator sees rocks beneath calm waters. Caution is not fear, but wisdom.',
      'Success': 'Success is not a destination but a journey. Celebrate each milestone.',
      'Harvest': 'The harvest teaches patience. Every season has its purpose and reward.',
      'Open': 'An open heart attracts infinite possibilities. Be receptive to universal gifts.',
      'Close': 'In closing one chapter, we prepare to write the next. Rest is sacred preparation.',
    };
    return meditationMap[officerDay] ?? 'Trust in the journey and embrace today\'s energy.';
  }
  
  static String _getPersonalizedAdvice(String officerDay, String element) {
    const Map<String, Map<String, String>> adviceMap = {
      'Establish': {
        'Wood': 'your natural growth energy is amplified for new beginnings.',
        'Fire': 'your passionate nature ignites powerful initiatives.',
        'Earth': 'your grounding presence creates lasting foundations.',
        'Metal': 'your precision ensures successful launches.',
        'Water': 'your adaptability flows into new opportunities.',
      },
      'Remove': {
        'Wood': 'use your flexibility to release what no longer serves.',
        'Fire': 'burn away obstacles with transformative energy.',
        'Earth': 'clear space for new growth with patient determination.',
        'Metal': 'cut cleanly through what must be released.',
        'Water': 'flow around and wash away impediments.',
      },
      'Full': {
        'Wood': 'your growth reaches peak abundance.',
        'Fire': 'your radiance attracts prosperity.',
        'Earth': 'your nurturing nature bears fruit.',
        'Metal': 'your refinement creates valuable outcomes.',
        'Water': 'your depths overflow with blessings.',
      },
      'Harvest': {
        'Wood': 'gather the fruits of your patient growth.',
        'Fire': 'your efforts blaze into rewarding results.',
        'Earth': 'reap what you have carefully cultivated.',
        'Metal': 'collect the refined treasures of your work.',
        'Water': 'receive the flow of accumulated benefits.',
      },
    };
    
    return adviceMap[officerDay]?[element] ?? 'your unique energy pattern shapes your destiny.';
  }
  
  static String _getLuckyColor(String element, String officerDay) {
    // Special colors for birth officer days
    const Map<String, String> officerDayColors = {
      'Establish': 'Green',
      'Remove': 'White',
      'Full': 'Gold',
      'Balance': 'Purple',
      'Stable': 'Brown',
      'Execute': 'Red',
      'Break': 'Black',
      'Danger': 'Grey',
      'Success': 'Golden Yellow',
      'Harvest': 'Orange',
      'Open': 'Sky Blue',
      'Close': 'Navy Blue',
    };
    
    // Get the officer day color
    String officerColor = officerDayColors[officerDay] ?? 'Grey';
    
    // Get the avoid color for this element
    String avoidColor = DailyFortuneData.avoidColors[element] ?? '';
    
    // Check for conflicts and provide alternatives
    if (_colorsConflict(officerColor, avoidColor)) {
      // Get alternative colors based on element's favorable colors
      List<String> elementColors = DailyFortuneData.elementColors[element] ?? [];
      
      // Try to find a non-conflicting color from element colors
      for (String altColor in elementColors) {
        if (!_colorsConflict(altColor, avoidColor)) {
          return altColor;
        }
      }
      
      // If still conflicting, use element-specific safe alternatives
      return _getSafeAlternativeColor(element, officerDay);
    }
    
    return officerColor;
  }
  
  // Helper method to check if colors conflict
  static bool _colorsConflict(String color1, String color2) {
    // Normalize color names for comparison
    String normalized1 = _normalizeColorName(color1);
    String normalized2 = _normalizeColorName(color2);
    
    return normalized1 == normalized2;
  }
  
  // Helper to normalize color names
  static String _normalizeColorName(String color) {
    // Handle compound colors and variations
    Map<String, String> colorGroups = {
      'Green': 'Green',
      'Forest Green': 'Green',
      'Light Green': 'Green',
      'Turquoise': 'Green', // Can be considered greenish
      'White': 'White',
      'Silver': 'White',
      'Black': 'Black',
      'Dark': 'Black',
      'Navy Blue': 'Black', // Dark enough to conflict
      'Red': 'Red',
      'Crimson': 'Red',
      'Yellow': 'Yellow',
      'Golden Yellow': 'Yellow',
      'Gold': 'Yellow',
      'Brown': 'Brown',
      'Purple': 'Purple',
      'Blue': 'Blue',
      'Sky Blue': 'Blue',
      'Orange': 'Orange',
      'Grey': 'Grey',
      'Gray': 'Grey',
    };
    
    for (var entry in colorGroups.entries) {
      if (color.contains(entry.key)) {
        return entry.value;
      }
    }
    
    return color;
  }
  
  // Get safe alternative colors when there's a conflict
  static String _getSafeAlternativeColor(String element, String officerDay) {
    // Element-based safe alternatives that respect Five Elements theory
    const Map<String, Map<String, String>> safeAlternatives = {
      'Wood': {
        'default': 'Teal',         // Water-Wood combination
        'Establish': 'Emerald',    // Different shade of green
        'Remove': 'Light Blue',    // Water element supports Wood
      },
      'Fire': {
        'default': 'Pink',         // Softer fire color
        'Break': 'Magenta',        // Fire with creativity
        'Execute': 'Coral',        // Fire-Earth blend
        'Close': 'Crimson',        // Different from Navy Blue
      },
      'Earth': {
        'default': 'Beige',        // Neutral earth
        'Establish': 'Sand',       // Earth tone instead of Green
        'Stable': 'Tan',           // Another earth variant
      },
      'Metal': {
        'default': 'Silver',       // Pure metal
        'Execute': 'Gold',         // Noble metal instead of Red
        'Full': 'Platinum',        // Premium metal
      },
      'Water': {
        'default': 'Indigo',       // Deep water
        'Success': 'Midnight Blue', // Water depth instead of Yellow
        'Harvest': 'Aqua',         // Light water instead of Orange
        'Full': 'Deep Blue',       // Instead of Gold/Yellow
      },
    };
    
    return safeAlternatives[element]?[officerDay] ?? 
           safeAlternatives[element]?['default'] ?? 
           'Grey';
  }
  
  static String _getAvoidColor(String element) {
    return DailyFortuneData.avoidColors[element] ?? "None";
  }
  
  static String _getEnvironmentColor(String zodiac) {
    return DailyFortuneData.zodiacEnvironmentColors[zodiac] ?? "White";
  }
  
  static String _generateWellnessTipPersonalized(
    String element, 
    String officerDay, 
    DateTime currentDate,
    DateTime birthDate,
  ) {
    List<String> elementTips = DailyFortuneData.wellnessTips[element] ?? 
                               DailyFortuneData.wellnessTips["Earth"]!;
    
    if (elementTips.isEmpty) return "Take time for self-care today.";
    
    // Use multiple factors to create variety:
    // 1. Current day of year
    // 2. Birth date factors
    // 3. Officer day
    int dayOfYear = currentDate.difference(DateTime(currentDate.year, 1, 1)).inDays;
    int birthDayHash = birthDate.day + birthDate.month * 31;
    int officerDayHash = officerDay.hashCode.abs();
    
    // Combine all factors for a unique but consistent index
    int combinedHash = dayOfYear + birthDayHash + officerDayHash;
    int tipIndex = combinedHash % elementTips.length;
    
    return elementTips[tipIndex];
  }
  
  // Helper method to get fortune rating description
  static String getFortuneRatingDescription(int rating) {
    switch (rating) {
      case 1:
        return "Challenging - Extra caution advised";
      case 2:
        return "Mixed - Proceed with awareness";
      case 3:
        return "Balanced - Steady progress";
      case 4:
        return "Favorable - Good opportunities";
      case 5:
        return "Excellent - Exceptional fortune";
      default:
        return "Unknown";
    }
  }
  
  // Helper to get star display
  static String getStarDisplay(int rating) {
    return '⭐' * rating + '☆' * (5 - rating);
  }
}