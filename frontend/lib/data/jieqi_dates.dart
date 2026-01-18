// lib/data/jieqi_dates.dart

class JieQiDates {
  // Pre-calculated JieQi dates for 2024-2026
  // Format: DateTime objects for exact JieQi moments
  static final Map<int, Map<String, DateTime>> jieqiDates = {
    2024: {
      '小寒': DateTime(2024, 1, 6, 4, 49),
      '大寒': DateTime(2024, 1, 20, 22, 7),
      '立春': DateTime(2024, 2, 4, 16, 27),
      '雨水': DateTime(2024, 2, 19, 12, 13),
      '惊蛰': DateTime(2024, 3, 5, 10, 23),
      '春分': DateTime(2024, 3, 20, 11, 6),
      '清明': DateTime(2024, 4, 4, 15, 2),
      '谷雨': DateTime(2024, 4, 19, 22, 0),
      '立夏': DateTime(2024, 5, 5, 8, 10),
      '小满': DateTime(2024, 5, 20, 20, 0),
      '芒种': DateTime(2024, 6, 5, 12, 10),
      '夏至': DateTime(2024, 6, 21, 4, 51),
      '小暑': DateTime(2024, 7, 6, 22, 20),
      '大暑': DateTime(2024, 7, 22, 15, 44),
      '立秋': DateTime(2024, 8, 7, 8, 9),
      '处暑': DateTime(2024, 8, 22, 22, 55),
      '白露': DateTime(2024, 9, 7, 11, 11),
      '秋分': DateTime(2024, 9, 22, 20, 44),
      '寒露': DateTime(2024, 10, 8, 2, 0),
      '霜降': DateTime(2024, 10, 23, 6, 15),
      '立冬': DateTime(2024, 11, 7, 6, 20),
      '小雪': DateTime(2024, 11, 22, 3, 56),
      '大雪': DateTime(2024, 12, 6, 23, 17),
      '冬至': DateTime(2024, 12, 21, 17, 21),
    },
    2025: {
      '小寒': DateTime(2025, 1, 5, 10, 33),
      '大寒': DateTime(2025, 1, 20, 3, 59),
      '立春': DateTime(2025, 2, 3, 22, 10),
      '雨水': DateTime(2025, 2, 18, 18, 6),
      '惊蛰': DateTime(2025, 3, 5, 16, 7),
      '春分': DateTime(2025, 3, 20, 17, 1),
      '清明': DateTime(2025, 4, 4, 20, 48),
      '谷雨': DateTime(2025, 4, 20, 3, 56),
      '立夏': DateTime(2025, 5, 5, 13, 57),
      '小满': DateTime(2025, 5, 21, 1, 55),
      '芒种': DateTime(2025, 6, 5, 17, 56),
      '夏至': DateTime(2025, 6, 21, 10, 42),
      '小暑': DateTime(2025, 7, 7, 4, 5),
      '大暑': DateTime(2025, 7, 22, 21, 29),
      '立秋': DateTime(2025, 8, 7, 13, 52),
      '处暑': DateTime(2025, 8, 23, 4, 34),
      '白露': DateTime(2025, 9, 7, 16, 52),
      '秋分': DateTime(2025, 9, 23, 2, 19),
      '寒露': DateTime(2025, 10, 8, 7, 41),
      '霜降': DateTime(2025, 10, 23, 11, 51),
      '立冬': DateTime(2025, 11, 7, 11, 59),
      '小雪': DateTime(2025, 11, 22, 9, 35),
      '大雪': DateTime(2025, 12, 7, 4, 53),
      '冬至': DateTime(2025, 12, 21, 23, 3),
    },
  };
  
  /// Check if a date is a JieQi day and which one
  static Map<String, dynamic> checkJieQi(DateTime date) {
    int year = date.year;
    
    if (!jieqiDates.containsKey(year)) {
      return {
        'isJieQi': false,
        'jieqiName': null,
      };
    }
    
    Map<String, DateTime> yearJieQi = jieqiDates[year]!;
    
    // Check each JieQi for this year
    for (String jieqiName in yearJieQi.keys) {
      DateTime jieqiDate = yearJieQi[jieqiName]!;
      
      // Check if it's the same day (ignoring time)
      if (date.year == jieqiDate.year &&
          date.month == jieqiDate.month &&
          date.day == jieqiDate.day) {
        return {
          'isJieQi': true,
          'jieqiName': jieqiName,
        };
      }
    }
    
    return {
      'isJieQi': false,
      'jieqiName': null,
    };
  }
  
  /// Get the JieQi table for a specific year
  static Map<String, DateTime>? getJieQiTable(int year) {
    return jieqiDates[year];
  }
}