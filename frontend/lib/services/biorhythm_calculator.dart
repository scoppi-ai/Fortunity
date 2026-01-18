// lib/services/biorhythm_calculator.dart

import 'dart:math' as math;

class BiorhythmCalculator {
  // Biorhythm cycle lengths in days
  static const int physicalCycle = 23;
  static const int emotionalCycle = 28;
  static const int intellectualCycle = 33;
  
  /// Calculate biorhythm values for a given birth date and target date
  /// Returns values between -100 and 100 for each rhythm
  static Map<String, double> calculate(DateTime birthDate, DateTime targetDate) {
    // Calculate days since birth
    int daysSinceBirth = targetDate.difference(birthDate).inDays;
    
    // Calculate each biorhythm using sine wave formula
    double physical = _calculateRhythm(daysSinceBirth, physicalCycle);
    double emotional = _calculateRhythm(daysSinceBirth, emotionalCycle);
    double intellectual = _calculateRhythm(daysSinceBirth, intellectualCycle);
    
    return {
      'physical': physical,
      'emotional': emotional,
      'intellectual': intellectual,
    };
  }
  
  /// Calculate a single biorhythm value
  static double _calculateRhythm(int daysSinceBirth, int cycleLength) {
    // Biorhythm formula: sin(2π * days / cycle) * 100
    double radians = 2 * math.pi * daysSinceBirth / cycleLength;
    return math.sin(radians) * 100;
  }
  
  /// Get biorhythm interpretation
  static String getInterpretation(double value) {
    if (value > 70) {
      return 'Peak';
    } else if (value > 30) {
      return 'High';
    } else if (value > -30) {
      return 'Neutral';
    } else if (value > -70) {
      return 'Low';
    } else {
      return 'Critical';
    }
  }
  
  /// Get detailed biorhythm analysis
  static Map<String, dynamic> getDetailedAnalysis(
    DateTime birthDate, 
    DateTime targetDate
  ) {
    Map<String, double> rhythms = calculate(birthDate, targetDate);
    
    return {
      'values': rhythms,
      'interpretations': {
        'physical': getInterpretation(rhythms['physical']!),
        'emotional': getInterpretation(rhythms['emotional']!),
        'intellectual': getInterpretation(rhythms['intellectual']!),
      },
      'criticalDays': _checkCriticalDays(birthDate, targetDate),
      'trend': _calculateTrend(birthDate, targetDate),
    };
  }
  
  /// Check if any biorhythms are at critical points (crossing zero)
  static Map<String, bool> _checkCriticalDays(
    DateTime birthDate, 
    DateTime targetDate
  ) {
    int daysSinceBirth = targetDate.difference(birthDate).inDays;
    
    return {
      'physical': _isCriticalDay(daysSinceBirth, physicalCycle),
      'emotional': _isCriticalDay(daysSinceBirth, emotionalCycle),
      'intellectual': _isCriticalDay(daysSinceBirth, intellectualCycle),
    };
  }
  
  /// Check if a specific day is critical (rhythm crosses zero)
  static bool _isCriticalDay(int daysSinceBirth, int cycleLength) {
    // Critical days occur when the sine wave crosses zero
    // This happens at 0, cycle/2, cycle, 3*cycle/2, etc.
    int remainder = daysSinceBirth % cycleLength;
    return remainder == 0 || remainder == cycleLength ~/ 2;
  }
  
  /// Calculate trend (whether rhythms are rising or falling)
  static Map<String, String> _calculateTrend(
    DateTime birthDate, 
    DateTime targetDate
  ) {
    Map<String, double> todayRhythms = calculate(birthDate, targetDate);
    Map<String, double> tomorrowRhythms = calculate(
      birthDate, 
      targetDate.add(Duration(days: 1))
    );
    
    return {
      'physical': _getTrend(
        todayRhythms['physical']!, 
        tomorrowRhythms['physical']!
      ),
      'emotional': _getTrend(
        todayRhythms['emotional']!, 
        tomorrowRhythms['emotional']!
      ),
      'intellectual': _getTrend(
        todayRhythms['intellectual']!, 
        tomorrowRhythms['intellectual']!
      ),
    };
  }
  
  static String _getTrend(double today, double tomorrow) {
    if (tomorrow > today + 1) {
      return 'Rising';
    } else if (tomorrow < today - 1) {
      return 'Falling';
    } else {
      return 'Stable';
    }
  }
  
  /// Get biorhythm chart data for visualization
  static List<Map<String, dynamic>> getChartData(
    DateTime birthDate,
    DateTime startDate,
    int days,
  ) {
    List<Map<String, dynamic>> data = [];
    
    for (int i = 0; i < days; i++) {
      DateTime currentDate = startDate.add(Duration(days: i));
      Map<String, double> rhythms = calculate(birthDate, currentDate);
      
      data.add({
        'date': currentDate,
        'physical': rhythms['physical'],
        'emotional': rhythms['emotional'],
        'intellectual': rhythms['intellectual'],
      });
    }
    
    return data;
  }
}