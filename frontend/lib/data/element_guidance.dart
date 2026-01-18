// lib/data/element_guidance.dart

class ElementGuidance {
  static const Map<String, Map<String, dynamic>> guidance = {
    "Wood": {
      "morning_ritual": "Start your day with stretching or yoga to promote flexibility",
      "power_hours": "5-7 AM, 3-5 PM",
      "lucky_directions": "East, Southeast",
      "avoid": "Excessive metal energy - avoid conflicts and sharp objects",
      "enhance": "Surround yourself with plants or wear green accessories",
      "affirmation": "I grow with purpose and flexibility, bending but never breaking."
    },
    "Fire": {
      "morning_ritual": "Light a candle or watch the sunrise to ignite your inner flame",
      "power_hours": "9-11 AM, 11 AM-1 PM",
      "lucky_directions": "South",
      "avoid": "Excessive water energy - avoid emotional overwhelm",
      "enhance": "Wear red or purple, engage in passionate activities",
      "affirmation": "My inner fire illuminates my path and warms those around me."
    },
    "Earth": {
      "morning_ritual": "Ground yourself with meditation or a nutritious breakfast",
      "power_hours": "7-9 AM, 1-3 PM, 7-9 PM",
      "lucky_directions": "Center, Northeast, Southwest",
      "avoid": "Excessive wood energy - avoid overcommitment",
      "enhance": "Wear yellow or brown, work with crystals or stones",
      "affirmation": "I am centered and stable, nurturing growth in myself and others."
    },
    "Metal": {
      "morning_ritual": "Practice breathwork or organize your space for clarity",
      "power_hours": "5-7 PM, 7-9 PM",
      "lucky_directions": "West, Northwest",
      "avoid": "Excessive fire energy - avoid heated arguments",
      "enhance": "Wear white or metallic colors, use metal accessories",
      "affirmation": "I cut through confusion with clarity and refined purpose."
    },
    "Water": {
      "morning_ritual": "Drink water mindfully or take a refreshing shower",
      "power_hours": "9-11 PM, 11 PM-1 AM",
      "lucky_directions": "North",
      "avoid": "Excessive earth energy - avoid stagnation",
      "enhance": "Wear black or blue, spend time near water",
      "affirmation": "I flow with life's currents, adapting and persevering with grace."
    }
  };

  static Map<String, dynamic> getGuidance(String element) {
    return guidance[element] ?? guidance["Earth"]!;
  }

  static String getAffirmation(String element) {
    return guidance[element]?["affirmation"] ?? 
           "I am balanced and centered in my purpose.";
  }

  static String getMorningRitual(String element) {
    return guidance[element]?["morning_ritual"] ?? 
           "Start your day with mindful breathing.";
  }

  static String getPowerHours(String element) {
    return guidance[element]?["power_hours"] ?? "9 AM - 12 PM";
  }

  static String getLuckyDirections(String element) {
    return guidance[element]?["lucky_directions"] ?? "All directions";
  }

  static String getEnhancementTip(String element) {
    return guidance[element]?["enhance"] ?? 
           "Focus on balance and harmony.";
  }

  static String getAvoidanceTip(String element) {
    return guidance[element]?["avoid"] ?? 
           "Avoid extremes in all matters.";
  }
}