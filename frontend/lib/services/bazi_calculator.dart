// lib/services/bazi_calculator.dart

import 'package:lunar/lunar.dart';

class BaZiCalculator {
  // 天干 (Heavenly Stems)
  static const List<String> tianGan = [
    'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 
    'Ji', 'Geng', 'Xin', 'Ren', 'Gui'
  ];
  
  // 地支 (Earthly Branches)
  static const List<String> diZhi = [
    'Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 
    'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai'
  ];
  
  // 生肖 (Zodiac)
  static const List<String> zodiac = [
    'Rat', 'Ox', 'Tiger', 'Rabbit', 'Dragon', 'Snake', 
    'Horse', 'Goat', 'Monkey', 'Rooster', 'Dog', 'Pig'
  ];
  
  // Element mapping for stems and branches
  static const Map<String, String> elementMap = {
    // Heavenly Stems
    'Jia': 'Wood', 'Yi': 'Wood',
    'Bing': 'Fire', 'Ding': 'Fire',
    'Wu': 'Earth', 'Ji': 'Earth',
    'Geng': 'Metal', 'Xin': 'Metal',
    'Ren': 'Water', 'Gui': 'Water',
    // Earthly Branches
    'Zi': 'Water', 'Chou': 'Earth',
    'Yin': 'Wood', 'Mao': 'Wood',
    'Chen': 'Earth', 'Si': 'Fire',
    // Note: Wu appears twice in Python (stem and branch), handled separately
    'Wei': 'Earth', 'Shen': 'Metal',
    'You': 'Metal', 'Xu': 'Earth',
    'Hai': 'Water',
  };
  
  // Hidden Stems in Earthly Branches (藏干)
  // Each branch contains hidden heavenly stems with their strength percentages
  static const Map<String, List<Map<String, dynamic>>> hiddenStems = {
    'Zi': [{'stem': 'Gui', 'element': 'Water', 'strength': 100}],
    'Chou': [
      {'stem': 'Ji', 'element': 'Earth', 'strength': 60},
      {'stem': 'Gui', 'element': 'Water', 'strength': 30},
      {'stem': 'Xin', 'element': 'Metal', 'strength': 10}
    ],
    'Yin': [
      {'stem': 'Jia', 'element': 'Wood', 'strength': 60},
      {'stem': 'Bing', 'element': 'Fire', 'strength': 30},
      {'stem': 'Wu', 'element': 'Earth', 'strength': 10}
    ],
    'Mao': [{'stem': 'Yi', 'element': 'Wood', 'strength': 100}],
    'Chen': [
      {'stem': 'Wu', 'element': 'Earth', 'strength': 60},
      {'stem': 'Yi', 'element': 'Wood', 'strength': 30},
      {'stem': 'Gui', 'element': 'Water', 'strength': 10}
    ],
    'Si': [
      {'stem': 'Bing', 'element': 'Fire', 'strength': 60},
      {'stem': 'Wu', 'element': 'Earth', 'strength': 30},
      {'stem': 'Geng', 'element': 'Metal', 'strength': 10}
    ],
    'Wu': [
      {'stem': 'Ding', 'element': 'Fire', 'strength': 70},
      {'stem': 'Ji', 'element': 'Earth', 'strength': 30}
    ],
    'Wei': [
      {'stem': 'Ji', 'element': 'Earth', 'strength': 60},
      {'stem': 'Ding', 'element': 'Fire', 'strength': 30},
      {'stem': 'Yi', 'element': 'Wood', 'strength': 10}
    ],
    'Shen': [
      {'stem': 'Geng', 'element': 'Metal', 'strength': 60},
      {'stem': 'Ren', 'element': 'Water', 'strength': 30},
      {'stem': 'Wu', 'element': 'Earth', 'strength': 10}
    ],
    'You': [{'stem': 'Xin', 'element': 'Metal', 'strength': 100}],
    'Xu': [
      {'stem': 'Wu', 'element': 'Earth', 'strength': 60},
      {'stem': 'Xin', 'element': 'Metal', 'strength': 30},
      {'stem': 'Ding', 'element': 'Fire', 'strength': 10}
    ],
    'Hai': [
      {'stem': 'Ren', 'element': 'Water', 'strength': 70},
      {'stem': 'Jia', 'element': 'Wood', 'strength': 30}
    ],
  };
  
  // Favorable elements based on day stem
  static const Map<String, List<String>> favorableElementMap = {
    'Jia': ['Water', 'Wood'],
    'Yi': ['Water', 'Wood'],
    'Bing': ['Wood', 'Fire'],
    'Ding': ['Wood', 'Fire'],
    'Wu': ['Fire', 'Earth'],
    'Ji': ['Fire', 'Earth'],
    'Geng': ['Earth', 'Metal'],
    'Xin': ['Earth', 'Metal'],
    'Ren': ['Metal', 'Water'],
    'Gui': ['Metal', 'Water'],
  };
  
  // Solar terms month transitions (month -> (term name, cutoff day))
  static const Map<int, List<dynamic>> monthTransitions = {
    1: ['小寒', 5],   // Xiaohan around Jan 5
    2: ['立春', 4],   // Lichun around Feb 4
    3: ['惊蛰', 5],   // Jingzhe around Mar 5
    4: ['清明', 5],   // Qingming around Apr 5
    5: ['立夏', 5],   // Lixia around May 5
    6: ['芒种', 6],   // Mangzhong around Jun 6
    7: ['小暑', 7],   // Xiaoshu around Jul 7
    8: ['立秋', 8],   // Liqiu around Aug 8
    9: ['白露', 8],   // Bailu around Sep 8
    10: ['寒露', 8],  // Hanlu around Oct 8
    11: ['立冬', 7],  // Lidong around Nov 7
    12: ['大雪', 7],  // Daxue around Dec 7
  };
  
  /// Main function to calculate BaZi pillars
  static Map<String, dynamic> getBaZiPillars(DateTime userTime, {int timezoneOffset = 0}) {
    print('[DEBUG] [getBaZiPillars] userTime: $userTime');
    
    // Ensure we have a DateTime object
    if (userTime is! DateTime) {
      throw ArgumentError('userTime must be a DateTime object');
    }
    
    // Convert to Beijing time (UTC+8)
    DateTime beijingTime = convertToBeijingTime(userTime, timezoneOffset);
    print('[DEBUG] Beijing time: $beijingTime');
    
    // Calculate pillars
    Map<String, dynamic> yearPillar = calculateYearPillar(beijingTime);
    Map<String, dynamic> monthPillar = calculateMonthPillar(beijingTime, yearPillar);
    Map<String, dynamic> dayPillar = calculateDayPillar(beijingTime);
    
    // Get lunar date
    String lunarDate = getLunarDate(beijingTime);
    
    return {
      'year': enrichPillar(yearPillar),
      'month': enrichPillar(monthPillar),
      'day': enrichPillar(dayPillar),
      'lunar_date': lunarDate,
    };
  }
  
  /// Convert to Beijing time (UTC+8)
  static DateTime convertToBeijingTime(DateTime dateTime, int timezoneOffset) {
    // First convert to UTC by subtracting the timezone offset
    DateTime utcTime = dateTime.subtract(Duration(hours: timezoneOffset));
    // Then add 8 hours for Beijing time
    return utcTime.add(Duration(hours: 8));
  }
  
  /// Calculate year pillar (considering 立春 Spring Festival)
  static Map<String, dynamic> calculateYearPillar(DateTime gregorianDate) {
    int year = gregorianDate.year;
    
    // Check if before Spring Festival (立春, around Feb 4)
    DateTime springCutoff = DateTime(year, 2, 4);
    if (gregorianDate.isBefore(springCutoff)) {
      year -= 1;
    }
    
    // Calculate stem-branch index (1984 is 甲子年, index 0)
    int index = (year - 1984) % 60;
    
    return {
      'stem': tianGan[index % 10],
      'branch': diZhi[index % 12],
      'zodiac': zodiac[index % 12],
    };
  }
  
  /// Get month branch based on solar terms
  static String getMonthBranch(DateTime date) {
    int month = date.month;
    int day = date.day;
    
    // Get the solar term cutoff for this month
    List<dynamic>? transition = monthTransitions[month];
    if (transition == null) {
      // Fallback to simple calculation
      return diZhi[month % 12];
    }
    
    String termName = transition[0];
    int cutoffDay = transition[1];
    
    // If we're past the solar term date, use current month's branch
    if (day >= cutoffDay) {
      return diZhi[month % 12];
    } else {
      // Otherwise use previous month's branch
      return diZhi[(month - 1) % 12];
    }
  }
  
  /// Calculate month pillar using 五虎遁 (Five Tigers Escape) rules
  static Map<String, dynamic> calculateMonthPillar(DateTime beijingTime, Map<String, dynamic> yearPillar) {
    String monthBranch = getMonthBranch(beijingTime);
    String yearStem = yearPillar['stem'];
    String monthStem = getMonthStem(yearStem, monthBranch);
    
    return {
      'stem': monthStem,
      'branch': monthBranch,
      'debug_info': {
        'calculation_date': beijingTime.toString().split(' ')[0],
        'year_stem': yearStem,
        'month_branch_index': diZhi.indexOf(monthBranch),
      },
    };
  }
  
  /// Get month stem using 五虎遁 (Five Tigers Escape) rules
  static String getMonthStem(String yearStem, String monthBranch) {
    Map<String, List<String>> rules = {
      'Jia': ['Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding'],
      'Ji':  ['Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding'],
      'Yi':  ['Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji'],
      'Geng':['Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji'],
      'Bing':['Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin'],
      'Xin': ['Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin'],
      'Ding':['Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'],
      'Ren': ['Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'],
      'Wu':  ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi'],
      'Gui': ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi'],
    };
    
    // Lunar month index: start from Yin (index 2 in diZhi)
    int lunarMonthIndex = (diZhi.indexOf(monthBranch) - 2) % 12;
    List<String>? ruleList = rules[yearStem];
    
    if (ruleList == null || lunarMonthIndex < 0 || lunarMonthIndex >= ruleList.length) {
      // Fallback
      return 'Jia';
    }
    
    return ruleList[lunarMonthIndex];
  }
  
  /// Calculate day pillar
  static Map<String, dynamic> calculateDayPillar(DateTime beijingTime) {
    // Base date: January 1, 2000 was Wu-Wu day (index 54)
    DateTime baseDate = DateTime(2000, 1, 1);
    int daysPassed = beijingTime.difference(baseDate).inDays;
    
    // The stem-branch cycle is 60 days
    int index = (54 + daysPassed) % 60;
    
    return {
      'stem': tianGan[index % 10],
      'branch': diZhi[index % 12],
    };
  }
  
  /// Enrich pillar with element and zodiac information
  static Map<String, dynamic> enrichPillar(Map<String, dynamic> pillar) {
    String stem = pillar['stem'];
    String branch = pillar['branch'];
    
    // Get elements
    String? stemElement = getElement(stem);
    String? branchElement = getElement(branch);
    
    Map<String, dynamic> enriched = Map<String, dynamic>.from(pillar);
    enriched['element'] = [stemElement, branchElement];
    
    // Add zodiac if not already present
    if (!enriched.containsKey('zodiac')) {
      int branchIndex = diZhi.indexOf(branch);
      if (branchIndex >= 0) {
        enriched['zodiac'] = zodiac[branchIndex];
      }
    }
    
    return enriched;
  }
  
  /// Get element for a stem or branch
  static String? getElement(String name) {
    // Special handling for Wu (午) branch which is Fire
    if (name == 'Wu' || name == '午') {
      // Check context - if it's one of the branches, it's Fire
      // This is a simplified approach - in production you might want to pass context
      return 'Fire';
    }
    return elementMap[name];
  }
  
  /// Get favorable elements based on day stem - Updated to handle both stem and element
  static List<String> getFavorableElements(String input) {
    // First check if it's a stem name
    if (favorableElementMap.containsKey(input)) {
      return favorableElementMap[input]!;
    }
    
    // If it's an element name, return favorable elements for that element
    Map<String, List<String>> elementFavorables = {
      'Wood': ['Water', 'Wood'],
      'Fire': ['Wood', 'Fire'],
      'Earth': ['Fire', 'Earth'],
      'Metal': ['Earth', 'Metal'],
      'Water': ['Metal', 'Water'],
    };
    
    return elementFavorables[input] ?? ['Earth', 'Metal'];
  }
  
  /// Get lunar date string
  static String getLunarDate(DateTime date) {
  try {
    // Using lunar package
    Lunar lunar = Lunar.fromDate(date);
    
    // Get numeric values
    int lunarYear = lunar.getYear();
    int lunarMonth = lunar.getMonth();
    int lunarDay = lunar.getDay();
    
    // Format as "YYYY/MM/DD"
    return '${lunarYear}/${lunarMonth.toString().padLeft(2, '0')}/${lunarDay.toString().padLeft(2, '0')}';
    
    // Alternative formats you can choose:
    // return '$lunarYear.$lunarMonth.$lunarDay';  // "2025.5.8" (dot separator)
    // return '$lunarYear-${lunarMonth.toString().padLeft(2, '0')}-${lunarDay.toString().padLeft(2, '0')}';  // "2025-05-08" (dash separator)
    
  } catch (e) {
    // Fallback to simple format
    return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
  }
}
  
  /// Calculate element counts from BaZi data with hidden stems
  static Map<String, double> calculateElementCountsWithHiddenStems(Map<String, dynamic> baziData) {
    Map<String, double> elementCounts = {
      'Wood': 0.0,
      'Fire': 0.0,
      'Earth': 0.0,
      'Metal': 0.0,
      'Water': 0.0,
    };
    
    // Count elements from each pillar
    for (String pillar in ['year', 'month', 'day']) {
      if (baziData.containsKey(pillar)) {
        Map<String, dynamic> pillarData = baziData[pillar];
        
        // Count stem element (full strength)
        String? stem = pillarData['stem'];
        if (stem != null) {
          String? stemElement = getElement(stem);
          if (stemElement != null && elementCounts.containsKey(stemElement)) {
            elementCounts[stemElement] = elementCounts[stemElement]! + 1.0;
          }
        }
        
        // Count branch main element (full strength)
        String? branch = pillarData['branch'];
        if (branch != null) {
          String? branchElement = getElement(branch);
          if (branchElement != null && elementCounts.containsKey(branchElement)) {
            elementCounts[branchElement] = elementCounts[branchElement]! + 1.0;
          }
          
          // Count hidden stems with their strength percentages
          List<Map<String, dynamic>>? branchHiddenStems = hiddenStems[branch];
          if (branchHiddenStems != null) {
            for (Map<String, dynamic> hiddenStem in branchHiddenStems) {
              String element = hiddenStem['element'];
              double strength = (hiddenStem['strength'] as int) / 100.0;
              elementCounts[element] = elementCounts[element]! + strength;
            }
          }
        }
      }
    }
    
    return elementCounts;
  }
  
  /// Calculate element counts from BaZi data (legacy method for compatibility)
  static Map<String, int> calculateElementCounts(Map<String, dynamic> baziData) {
    // Get the detailed counts with hidden stems
    Map<String, double> detailedCounts = calculateElementCountsWithHiddenStems(baziData);
    
    // Convert to integer counts by rounding
    Map<String, int> intCounts = {};
    detailedCounts.forEach((element, count) {
      intCounts[element] = count.round();
    });
    
    return intCounts;
  }
  
  /// Get element percentages with hidden stems
  static Map<String, double> getElementPercentages(Map<String, dynamic> baziData) {
    Map<String, double> elementCounts = calculateElementCountsWithHiddenStems(baziData);
    
    // Calculate total
    double total = 0;
    elementCounts.forEach((_, count) {
      total += count;
    });
    
    // Convert to percentages
    Map<String, double> percentages = {};
    if (total > 0) {
      elementCounts.forEach((element, count) {
        percentages[element] = (count / total) * 100;
      });
    } else {
      // Default to equal distribution if no elements found
      ['Wood', 'Fire', 'Earth', 'Metal', 'Water'].forEach((element) {
        percentages[element] = 20.0;
      });
    }
    
    return percentages;
  }
  
  /// Get element percentages that always sum to 100%
  static Map<String, int> getElementPercentagesNormalized(Map<String, dynamic> baziData) {
    Map<String, double> rawPercentages = getElementPercentages(baziData);
    Map<String, int> normalizedPercentages = {};
    
    // First, round all percentages
    int totalRounded = 0;
    rawPercentages.forEach((element, percentage) {
      int rounded = percentage.round();
      normalizedPercentages[element] = rounded;
      totalRounded += rounded;
    });
    
    // If total is not 100, adjust the largest value
    if (totalRounded != 100) {
      int difference = 100 - totalRounded;
      
      // Find the element with the largest percentage
      String largestElement = '';
      int largestValue = 0;
      normalizedPercentages.forEach((element, percentage) {
        if (percentage > largestValue) {
          largestValue = percentage;
          largestElement = element;
        }
      });
      
      // Adjust the largest element
      if (largestElement.isNotEmpty) {
        normalizedPercentages[largestElement] = normalizedPercentages[largestElement]! + difference;
      }
    }
    
    return normalizedPercentages;
  }
  
  /// Get dominant element
  static String getDominantElement(Map<String, dynamic> baziData) {
    Map<String, double> counts = calculateElementCountsWithHiddenStems(baziData);
    
    String dominant = 'Wood';
    double maxCount = 0;
    
    counts.forEach((element, count) {
      if (count > maxCount) {
        maxCount = count;
        dominant = element;
      }
    });
    
    // If no clear dominant, use day stem element
    if (maxCount == 0) {
      String? dayStem = baziData['day']?['stem'];
      if (dayStem != null) {
        String? dayStemElement = getElement(dayStem);
        if (dayStemElement != null) {
          dominant = dayStemElement;
        }
      }
    }
    
    return dominant;
  }
  
  /// Get favorable elements from BaZi data
  static List<String> getFavorableElementsFromBaZi(Map<String, dynamic> baziData) {
    String? dayStem = baziData['day']?['stem'];
    if (dayStem != null) {
      return getFavorableElements(dayStem);
    }
    return [];
  }
  
  // ===== WRAPPER METHODS FOR COMPATIBILITY =====
  
  /// Wrapper method to match the expected interface in birthday_input_page.dart
  static Map<String, dynamic> calculateBaZi(DateTime birthDateTime) {
    return getBaZiPillars(birthDateTime, timezoneOffset: 8);
  }
}