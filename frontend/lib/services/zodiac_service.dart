import '../data/chinese_zodiac_data.dart';
import '../data/western_zodiac_data.dart';

class ZodiacService {
  /// Get Chinese zodiac information based on birth date
  static Map<String, dynamic> getChineseZodiac(DateTime birthDate) {
    // Chinese zodiac cycle starts from year 4 (Rat year)
    // The cycle repeats every 12 years
    int zodiacIndex = (birthDate.year - 4) % 12;
    String zodiacSign = ChineseZodiacData.zodiacAnimals[zodiacIndex];
    
    // Get detailed information for this zodiac sign
    Map<String, dynamic> details = ChineseZodiacData.zodiacDetails[zodiacSign] ?? {};
    
    return {
      "sign": zodiacSign,
      "characteristics": details["characteristics"] ?? "",
      "lucky_flowers": details["lucky_flowers"] ?? "",
      "lucky_colors": List<String>.from(details["lucky_colors"] ?? []),
      "unlucky_colors": List<String>.from(details["unlucky_colors"] ?? []),
      "lucky_numbers": List<int>.from(details["lucky_numbers"] ?? []),
      "unlucky_numbers": List<int>.from(details["unlucky_numbers"] ?? []),
      "compatible_signs": List<String>.from(details["compatible_signs"] ?? []),
      "incompatible_signs": List<String>.from(details["incompatible_signs"] ?? []),
    };
  }

  /// Get Chinese zodiac from earthly branch
  static String getChineseZodiacFromBranch(String branch) {
    return ChineseZodiacData.branchToZodiac[branch] ?? 'Unknown';
  }

  /// Get Western zodiac information based on birth date
  static Map<String, dynamic> getWesternZodiac(DateTime birthDate) {
    int month = birthDate.month;
    int day = birthDate.day;
    
    // Find zodiac sign
    String zodiacSign = "Unknown";
    
    for (ZodiacDateRange range in WesternZodiacData.zodiacDateRanges) {
      // Handle Capricorn special case (spans across year end)
      if (range.startMonth == 12 && month == 12 && day >= range.startDay) {
        zodiacSign = range.sign;
        break;
      } else if (range.endMonth == 1 && month == 1 && day <= range.endDay) {
        zodiacSign = "Capricorn";
        break;
      } else if ((month == range.startMonth && day >= range.startDay) || 
                 (month == range.endMonth && day <= range.endDay)) {
        zodiacSign = range.sign;
        break;
      }
    }
    
    // Get detailed information
    Map<String, dynamic> details = WesternZodiacData.zodiacDetails[zodiacSign] ?? {};
    
    return {
      "sign": zodiacSign,
      "symbol": details["symbol"] ?? "",
      "element": details["element"] ?? "",
      "ruler": details["ruler"] ?? "",
      "date_range": details["date_range"] ?? "",
      "strengths": details["strengths"] ?? "",
      "weaknesses": details["weaknesses"] ?? "",
      "lucky_color": details["lucky_color"] ?? "",
      "lucky_numbers": List<int>.from(details["lucky_numbers"] ?? []),
      "lucky_day": details["lucky_day"] ?? "",
      "jewelry": details["jewelry"] ?? "",
      "best_match": List<String>.from(details["best_match"] ?? []),
      "celebrities": List<String>.from(details["celebrities"] ?? []),
    };
  }

  /// Get both Chinese and Western zodiac information
  static Map<String, dynamic> getZodiacInfo(DateTime birthDate) {
    return {
      "chinese": getChineseZodiac(birthDate),
      "western": getWesternZodiac(birthDate),
    };
  }
}