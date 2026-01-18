// lib/services/officer_day_calculator.dart

import 'package:lunar/lunar.dart';
import 'package:fortunity/data/jieqi_dates.dart';

class OfficerDayCalculator {
  // The 12 Day Officers in correct order
  static const List<String> officers = [
    'Establish', 'Remove', 'Full', 'Balance', 'Stable', 'Execute',
    'Break', 'Danger', 'Success', 'Harvest', 'Open', 'Close'
  ];

  // Earthly Branches in order (English)
  static const List<String> earthlyBranches = [
    'Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si',
    'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai'
  ];

  // Mapping from Chinese characters to English romanization
  static const Map<String, String> chineseToEnglishBranches = {
    '子': 'Zi', '丑': 'Chou', '寅': 'Yin', '卯': 'Mao',
    '辰': 'Chen', '巳': 'Si', '午': 'Wu', '未': 'Wei',
    '申': 'Shen', '酉': 'You', '戌': 'Xu', '亥': 'Hai'
  };

  // The 12 Jie Qi that mark the beginning of each lunar month
  // These are the only Jie Qi where we repeat the previous day's officer
  static const List<String> monthStartJieQi = [
    '立春', // Li Chun - Start of Spring (1st month)
    '惊蛰', // Jing Zhe - Insect Awaken (2nd month)
    '清明', // Qing Ming - Clear and Bright (3rd month)
    '立夏', // Li Xia - Start of Summer (4th month)
    '芒种', // Mang Zhong - Planting Grains (5th month)
    '小暑', // Xiao Shu - Small Summer (6th month)
    '立秋', // Li Qiu - Start of Autumn (7th month)
    '白露', // Bai Lu - White Dew (8th month)
    '寒露', // Han Lu - Cold Dew (9th month)
    '立冬', // Li Dong - Start of Winter (10th month)
    '大雪', // Da Xue - Big Snow (11th month)
    '小寒', // Xiao Han - Small Cold (12th month)
  ];

  /// Normalize a branch name to English format
  static String normalizeBranch(String branch) {
    // If it's already in English format
    if (earthlyBranches.contains(branch)) {
      return branch;
    }
    
    // If it's in Chinese, convert to English
    if (chineseToEnglishBranches.containsKey(branch)) {
      return chineseToEnglishBranches[branch]!;
    }
    
    // If not found, return as is
    return branch;
  }

  /// Calculate the 12-Day Officer using month and day branches
  /// Key rule: The Jian (Establish) day occurs when month_branch == day_branch
  static String getOfficerFromBranches(String monthBranch, String dayBranch) {
    // Normalize branches to English format
    String monthBranchEng = normalizeBranch(monthBranch);
    String dayBranchEng = normalizeBranch(dayBranch);
    
    if (!earthlyBranches.contains(monthBranchEng) || 
        !earthlyBranches.contains(dayBranchEng)) {
      return 'Unknown';
    }

    // Get the indices
    int monthIndex = earthlyBranches.indexOf(monthBranchEng);
    int dayIndex = earthlyBranches.indexOf(dayBranchEng);
    
    // Calculate officer index
    // When day_branch == month_branch, it's "Establish" (index 0)
    int officerIndex = (dayIndex - monthIndex + 12) % 12;
    
    return officers[officerIndex];
  }

  /// Check if the given date is a month-start Jie Qi
  static Map<String, dynamic> isMonthStartJieQi(DateTime date) {
    try {
      // First try using the pre-calculated JieQi dates
      Map<String, dynamic> jieqiCheck = JieQiDates.checkJieQi(date);
      
      if (jieqiCheck['isJieQi']) {
        String jieqiName = jieqiCheck['jieqiName'];
        bool isMonthStart = monthStartJieQi.contains(jieqiName);
        
        return {
          'isJieQi': true,
          'isMonthStart': isMonthStart,
          'jieqiName': jieqiName,
        };
      }
      
      // If not in our lookup table, try using lunar package
      try {
        Lunar lunar = Lunar.fromDate(date);
        
        // Try different methods to get JieQi info
        // Method 1: Try getJie() and getQi()
        String? jie = lunar.getJie();
        String? qi = lunar.getQi();
        
        if (jie != null && jie.isNotEmpty) {
          bool isMonthStart = monthStartJieQi.contains(jie);
          if (isMonthStart) {
            return {
              'isJieQi': true,
              'isMonthStart': true,
              'jieqiName': jie,
            };
          }
        }
        
        if (qi != null && qi.isNotEmpty) {
          bool isMonthStart = monthStartJieQi.contains(qi);
          if (isMonthStart) {
            return {
              'isJieQi': true,
              'isMonthStart': true,
              'jieqiName': qi,
            };
          }
        }
      } catch (e) {
        // Lunar package method failed, continue with fallback
      }
      
      return {
        'isJieQi': false,
        'isMonthStart': false,
        'jieqiName': null,
      };
    } catch (e) {
      print('[DEBUG] Error checking Jie Qi: $e');
      return {
        'isJieQi': false,
        'isMonthStart': false,
        'jieqiName': null,
      };
    }
  }

  /// Get the day officer for a specific date
  /// Takes into account the special Jie Qi rule
  static Map<String, dynamic> getDayOfficerWithDate(DateTime targetDate) {
    try {
      // Get lunar information
      Lunar lunar = Lunar.fromDate(targetDate);
      
      // Get branches (these come back in Chinese)
      String monthBranch = lunar.getMonthZhi();
      String dayBranch = lunar.getDayZhi();
      
      print('[DEBUG] Date: ${targetDate.toString().split(' ')[0]}');
      print('[DEBUG] Month branch: $monthBranch');
      print('[DEBUG] Day branch: $dayBranch');
      
      // Check if it's a month-start Jie Qi day
      Map<String, dynamic> jieqiInfo = isMonthStartJieQi(targetDate);
      bool isMonthStart = jieqiInfo['isMonthStart'];
      String? jieqiName = jieqiInfo['jieqiName'];
      
      // Calculate the officer based on the standard formula
      String calculatedOfficer = getOfficerFromBranches(monthBranch, dayBranch);
      String actualOfficer = calculatedOfficer;
      
      // If it's a month-start Jie Qi day, repeat the previous day's officer
      if (isMonthStart) {
        print('[DEBUG] Month-start Jie Qi detected ($jieqiName), repeating previous day\'s officer');
        
        DateTime yesterday = targetDate.subtract(Duration(days: 1));
        Lunar yesterdayLunar = Lunar.fromDate(yesterday);
        String yesterdayMonthBranch = yesterdayLunar.getMonthZhi();
        String yesterdayDayBranch = yesterdayLunar.getDayZhi();
        
        actualOfficer = getOfficerFromBranches(yesterdayMonthBranch, yesterdayDayBranch);
        print('[DEBUG] Previous day\'s officer: $actualOfficer');
      }
      
      return {
        'date': targetDate.toString().split(' ')[0],
        'monthBranch': monthBranch,
        'monthBranchEng': normalizeBranch(monthBranch),
        'dayBranch': dayBranch,
        'dayBranchEng': normalizeBranch(dayBranch),
        'officer': actualOfficer,
        'isJieQiDay': jieqiInfo['isJieQi'],
        'isMonthStartJieQi': isMonthStart,
        'jieqiName': jieqiName,
        'lunarDate': '${lunar.getYear()}-${lunar.getMonth()}-${lunar.getDay()}',
        'calculatedOfficer': calculatedOfficer, // Original calculation for reference
      };
      
    } catch (e) {
      print('[DEBUG] Error calculating day officer: $e');
      return {
        'date': targetDate.toString().split(' ')[0],
        'officer': 'Unknown',
        'error': e.toString(),
      };
    }
  }

  /// Get the officer day for today
  static String getTodayOfficer() {
    Map<String, dynamic> result = getDayOfficerWithDate(DateTime.now());
    return result['officer'] ?? 'Unknown';
  }

  /// Get officer days for a range of dates
  static List<Map<String, dynamic>> getOfficerDaysRange(
    DateTime startDate, 
    DateTime endDate
  ) {
    List<Map<String, dynamic>> results = [];
    DateTime currentDate = startDate;
    
    while (currentDate.isBefore(endDate) || currentDate.isAtSameMomentAs(endDate)) {
      results.add(getDayOfficerWithDate(currentDate));
      currentDate = currentDate.add(Duration(days: 1));
    }
    
    return results;
  }

  /// Test function to verify the calculation
  static void testOfficerCalculation() {
    print('Testing 12-Day Officer Calculation');
    print('=' * 50);
    
    // Test cases based on the rule: Establish day when month_branch == day_branch
    List<List<String>> testCases = [
      // When month and day branches are the same = Establish
      ['Zi', 'Zi', 'Establish'],
      ['Chou', 'Chou', 'Establish'],
      ['Yin', 'Yin', 'Establish'],
      
      // When day is one position ahead of month = Remove
      ['Zi', 'Chou', 'Remove'],
      ['Chou', 'Yin', 'Remove'],
      
      // When day is two positions ahead = Full
      ['Zi', 'Yin', 'Full'],
      ['Chou', 'Mao', 'Full'],
      
      // Test wrap-around (Hai -> Zi)
      ['Hai', 'Zi', 'Remove'],
      ['Xu', 'Zi', 'Full'],
    ];
    
    print('Manual test cases:');
    for (var testCase in testCases) {
      String month = testCase[0];
      String day = testCase[1];
      String expected = testCase[2];
      String result = getOfficerFromBranches(month, day);
      String status = result == expected ? '✓' : '✗';
      print('$status Month: $month, Day: $day -> $result (expected: $expected)');
    }
    
    // Test with Chinese characters
    print('\nTesting with Chinese characters:');
    print('-' * 30);
    List<List<String>> chineseTestCases = [
      ['子', '子', 'Establish'],
      ['子', '丑', 'Remove'],
      ['子', '寅', 'Full'],
    ];
    
    for (var testCase in chineseTestCases) {
      String month = testCase[0];
      String day = testCase[1];
      String expected = testCase[2];
      String result = getOfficerFromBranches(month, day);
      String status = result == expected ? '✓' : '✗';
      print('$status Month: $month, Day: $day -> $result (expected: $expected)');
    }
    
    print('\nTesting with actual dates:');
    print('-' * 30);
    
    // Test with some actual dates
    List<DateTime> testDates = [
      DateTime(2024, 1, 1),
      DateTime(2024, 2, 15),
      DateTime(2024, 6, 21), // Around summer solstice
      DateTime(2024, 2, 3),
      DateTime(2024, 2, 4),  // Li Chun
      DateTime(2024, 2, 18),
      DateTime(2024, 2, 19), // Yu Shui
      DateTime.now(),
    ];
    
    for (DateTime testDate in testDates) {
      Map<String, dynamic> result = getDayOfficerWithDate(testDate);
      print('Date: ${result['date']}');
      print('  Lunar: ${result['lunarDate'] ?? 'N/A'}');
      if (result.containsKey('monthBranch') && result.containsKey('dayBranch')) {
        print('  Branches: ${result['monthBranch']} (month), ${result['dayBranch']} (day)');
      }
      print('  Officer: ${result['officer'] ?? 'Error'}');
      print('  Month-start Jie Qi: ${result['isMonthStartJieQi'] ?? false}');
      if (result['jieqiName'] != null) {
        print('  Jie Qi Name: ${result['jieqiName']}');
      }
      if (result.containsKey('error')) {
        print('  Error: ${result['error']}');
      }
      print('');
    }
  }
}