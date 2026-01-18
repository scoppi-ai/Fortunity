// lib/data/daily_fortune_data.dart

class DailyFortuneData {
  // Officer Day Fortune Influences
  static const Map<String, Map<String, dynamic>> officerDayFortune = {
    "Establish": {
      "energy": "Initiating",
      "fortune_boost": ["career", "new_ventures"],
      "caution_areas": ["travel", "health"],
      "daily_theme":
          "Today favors new beginnings and laying foundations. Your initiative will be rewarded.",
      "meditation":
          "Plant seeds of intention today, for they will grow into tomorrow's success."
    },
    "Remove": {
      "energy": "Cleansing",
      "fortune_boost": ["health", "relationships"],
      "caution_areas": ["partnerships", "contracts"],
      "daily_theme":
          "Release what no longer serves you. Clearing obstacles opens new pathways.",
      "meditation":
          "Let go of the old to make room for blessings waiting to enter your life."
    },
    "Full": {
      "energy": "Abundant",
      "fortune_boost": ["wealth", "social"],
      "caution_areas": ["new_ventures", "health"],
      "daily_theme":
          "Abundance flows to you today. Celebrate completions and share your joy.",
      "meditation":
          "Gratitude multiplies blessings. Count your fortunes and they shall increase."
    },
    "Balance": {
      "energy": "Harmonizing",
      "fortune_boost": ["relationships", "negotiations"],
      "caution_areas": ["risks", "extremes"],
      "daily_theme":
          "Seek middle ground in all matters. Balance brings lasting success.",
      "meditation":
          "In stillness, find your center. From balance, all things flow harmoniously."
    },
    "Stable": {
      "energy": "Grounding",
      "fortune_boost": ["commitments", "planning"],
      "caution_areas": ["changes", "travel"],
      "daily_theme":
          "Commitments made today have lasting power. Build on solid ground.",
      "meditation":
          "Like a mountain, be unmoved by passing storms. Stability is your strength."
    },
    "Execute": {
      "energy": "Decisive",
      "fortune_boost": ["leadership", "implementation"],
      "caution_areas": ["flexibility", "creativity"],
      "daily_theme":
          "Take decisive action on pending matters. Your determination shapes destiny.",
      "meditation":
          "The warrior acts with purpose. Channel your will into focused action."
    },
    "Break": {
      "energy": "Transforming",
      "fortune_boost": ["change", "endings"],
      "caution_areas": ["new_beginnings", "stability"],
      "daily_theme":
          "Breaking old patterns creates space for growth. Embrace necessary endings.",
      "meditation":
          "Sometimes we must break to breakthrough. Trust the transformation process."
    },
    "Danger": {
      "energy": "Cautious",
      "fortune_boost": ["awareness", "protection"],
      "caution_areas": ["risks", "investments"],
      "daily_theme":
          "Heightened awareness protects you today. Proceed with wisdom and care.",
      "meditation":
          "The wise navigator sees rocks beneath calm waters. Caution is not fear, but wisdom."
    },
    "Success": {
      "energy": "Achieving",
      "fortune_boost": ["goals", "recognition"],
      "caution_areas": ["conflicts", "legal"],
      "daily_theme":
          "Success crowns your efforts today. Step forward to claim your achievements.",
      "meditation":
          "Success is not a destination but a journey. Celebrate each milestone."
    },
    "Harvest": {
      "energy": "Receiving",
      "fortune_boost": ["income", "collections"],
      "caution_areas": ["giving", "new_investments"],
      "daily_theme":
          "Reap the rewards of past efforts. What you've sown now returns to you.",
      "meditation":
          "The harvest teaches patience. Every season has its purpose and reward."
    },
    "Open": {
      "energy": "Expanding",
      "fortune_boost": ["opportunities", "networking"],
      "caution_areas": ["closures", "endings"],
      "daily_theme":
          "Doors open before you today. Welcome new opportunities with open arms.",
      "meditation":
          "An open heart attracts infinite possibilities. Be receptive to universal gifts."
    },
    "Close": {
      "energy": "Reflecting",
      "fortune_boost": ["rest", "meditation"],
      "caution_areas": ["new_ventures", "social"],
      "daily_theme":
          "Rest and reflection restore your spirit. Honor the need for sacred pause.",
      "meditation":
          "In closing one chapter, we prepare to write the next. Rest is sacred preparation."
    }
  };

  // Chinese Zodiac Daily Influences
  static const Map<String, Map<String, dynamic>> chineseZodiacDaily = {
    "Rat": {
      "best_hours": "11 PM - 1 AM",
      "lucky_activities": ["networking", "planning", "research"],
      "daily_mantra": "Resourcefulness and charm open doors today."
    },
    "Ox": {
      "best_hours": "1 AM - 3 AM",
      "lucky_activities": ["hard work", "building", "investing"],
      "daily_mantra": "Steady progress leads to lasting success."
    },
    "Tiger": {
      "best_hours": "3 AM - 5 AM",
      "lucky_activities": ["leadership", "sports", "adventure"],
      "daily_mantra": "Courage and confidence conquer all challenges."
    },
    "Rabbit": {
      "best_hours": "5 AM - 7 AM",
      "lucky_activities": ["diplomacy", "arts", "home improvement"],
      "daily_mantra": "Grace and intuition guide your path today."
    },
    "Dragon": {
      "best_hours": "7 AM - 9 AM",
      "lucky_activities": ["presentations", "launches", "leadership"],
      "daily_mantra": "Your natural magnetism attracts success."
    },
    "Snake": {
      "best_hours": "9 AM - 11 AM",
      "lucky_activities": ["strategy", "research", "meditation"],
      "daily_mantra": "Wisdom and intuition reveal hidden opportunities."
    },
    "Horse": {
      "best_hours": "11 AM - 1 PM",
      "lucky_activities": ["travel", "exercise", "socializing"],
      "daily_mantra": "Freedom and enthusiasm fuel your journey."
    },
    "Goat": {
      "best_hours": "1 PM - 3 PM",
      "lucky_activities": ["creativity", "relaxation", "beauty"],
      "daily_mantra": "Artistic expression brings joy and prosperity."
    },
    "Monkey": {
      "best_hours": "3 PM - 5 PM",
      "lucky_activities": ["problem-solving", "innovation", "humor"],
      "daily_mantra": "Cleverness and adaptability create opportunities."
    },
    "Rooster": {
      "best_hours": "5 PM - 7 PM",
      "lucky_activities": ["organization", "precision work", "speaking"],
      "daily_mantra": "Attention to detail brings recognition."
    },
    "Dog": {
      "best_hours": "7 PM - 9 PM",
      "lucky_activities": ["helping others", "loyalty", "protection"],
      "daily_mantra": "Loyalty and honesty attract true allies."
    },
    "Pig": {
      "best_hours": "9 PM - 11 PM",
      "lucky_activities": ["enjoyment", "generosity", "comfort"],
      "daily_mantra": "Abundance flows to those who share freely."
    }
  };

  // Western Zodiac Energy Cycles
  static const Map<String, Map<String, String>> westernZodiacDaily = {
    "Aries": {
      "power_day": "Tuesday",
      "energy_peak": "Morning",
      "focus": "Initiative"
    },
    "Taurus": {
      "power_day": "Friday",
      "energy_peak": "Afternoon",
      "focus": "Stability"
    },
    "Gemini": {
      "power_day": "Wednesday",
      "energy_peak": "Variable",
      "focus": "Communication"
    },
    "Cancer": {
      "power_day": "Monday",
      "energy_peak": "Evening",
      "focus": "Emotions"
    },
    "Leo": {
      "power_day": "Sunday",
      "energy_peak": "Noon",
      "focus": "Leadership"
    },
    "Virgo": {
      "power_day": "Wednesday",
      "energy_peak": "Morning",
      "focus": "Details"
    },
    "Libra": {
      "power_day": "Friday",
      "energy_peak": "Afternoon",
      "focus": "Harmony"
    },
    "Scorpio": {
      "power_day": "Tuesday",
      "energy_peak": "Night",
      "focus": "Transformation"
    },
    "Sagittarius": {
      "power_day": "Thursday",
      "energy_peak": "Morning",
      "focus": "Adventure"
    },
    "Capricorn": {
      "power_day": "Saturday",
      "energy_peak": "Evening",
      "focus": "Achievement"
    },
    "Aquarius": {
      "power_day": "Saturday",
      "energy_peak": "Variable",
      "focus": "Innovation"
    },
    "Pisces": {
      "power_day": "Thursday",
      "energy_peak": "Night",
      "focus": "Intuition"
    }
  };

  // Daily Activities Recommendations
  static const Map<String, Map<String, List<String>>> dailyActivities = {
    "career": {
      "auspicious": [
        "Schedule important meetings",
        "Submit applications or proposals",
        "Network with colleagues",
        "Start new projects",
        "Ask for promotions"
      ],
      "inauspicious": [
        "Make hasty career changes",
        "Burn bridges with colleagues",
        "Take unnecessary risks",
        "Ignore details in contracts"
      ]
    },
    "relationships": {
      "auspicious": [
        "Express feelings openly",
        "Plan romantic gestures",
        "Resolve old conflicts",
        "Meet new people",
        "Strengthen family bonds"
      ],
      "inauspicious": [
        "Start arguments",
        "Make ultimatums",
        "Bring up past grievances",
        "Force connections"
      ]
    },
    "health": {
      "auspicious": [
        "Start new health routines",
        "Schedule check-ups",
        "Try healing therapies",
        "Focus on nutrition",
        "Practice mindfulness"
      ],
      "inauspicious": [
        "Overexert yourself",
        "Ignore warning signs",
        "Start extreme diets",
        "Skip medications"
      ]
    },
    "wealth": {
      "auspicious": [
        "Review investments",
        "Start savings plans",
        "Negotiate deals",
        "Collect debts",
        "Plan budgets"
      ],
      "inauspicious": [
        "Gamble or speculate",
        "Make impulsive purchases",
        "Lend money carelessly",
        "Ignore financial planning"
      ]
    }
  };

  // Color mappings - EXPANDED for more options
  static const Map<String, List<String>> elementColors = {
    "Wood": ["Green", "Turquoise", "Teal", "Emerald", "Light Blue", "Mint"],
    "Fire": ["Red", "Purple", "Pink", "Coral", "Magenta", "Crimson"],
    "Earth": ["Yellow", "Brown", "Beige", "Sand", "Tan", "Ochre"],
    "Metal": ["White", "Silver", "Gold", "Platinum", "Pearl", "Chrome"],
    "Water": ["Black", "Blue", "Navy", "Indigo", "Aqua", "Midnight Blue"]
  };

  static const Map<String, String> officerColors = {
    "Success": "Gold",
    "Full": "Orange",
    "Open": "Light Blue",
    "Danger": "Grey"
  };

  static const Map<String, String> avoidColors = {
    "Wood": "White", // Metal cuts Wood
    "Fire": "Black", // Water extinguishes Fire
    "Earth": "Green", // Wood depletes Earth
    "Metal": "Red", // Fire melts Metal
    "Water": "Yellow" // Earth absorbs Water
  };

  static const Map<String, String> zodiacEnvironmentColors = {
    "Aries": "Bright Red",
    "Taurus": "Forest Green",
    "Gemini": "Yellow",
    "Cancer": "Silver",
    "Leo": "Gold",
    "Virgo": "Navy Blue",
    "Libra": "Pink",
    "Scorpio": "Maroon",
    "Sagittarius": "Turquoise",
    "Capricorn": "Brown",
    "Aquarius": "Electric Blue",
    "Pisces": "Sea Green"
  };

  // Wellness tips by element
  static const Map<String, List<String>> wellnessTips = {
    "Wood": [
      "Stretch your body to maintain flexibility",
      "Take a walk in nature to recharge",
      "Practice deep breathing exercises",
      "Try gentle yoga or tai chi movements",
      "Spend time gardening or with plants",
      "Journal your thoughts and feelings",
      "Practice morning stretches by a window"
    ],
    "Fire": [
      "Engage in cardio exercise to channel energy",
      "Express creativity through art or music",
      "Share laughter with loved ones",
      "Dance to your favorite music",
      "Try a new creative hobby",
      "Host a gathering with friends",
      "Practice gratitude meditation"
    ],
    "Earth": [
      "Eat grounding foods like root vegetables",
      "Practice meditation for inner stability",
      "Create a comfortable, organized space",
      "Take a mindful walk barefoot on grass",
      "Prepare a nourishing home-cooked meal",
      "Practice gentle self-massage",
      "Declutter one area of your home"
    ],
    "Metal": [
      "Practice breathing exercises for clarity",
      "Declutter your space for mental clarity",
      "Journal to process thoughts",
      "Try aromatherapy with eucalyptus or mint",
      "Organize your daily schedule",
      "Practice mindful breathing techniques",
      "Take a refreshing cool shower"
    ],
    "Water": [
      "Stay hydrated throughout the day",
      "Take a relaxing bath or swim",
      "Practice flowing movements like tai chi",
      "Listen to calming water sounds",
      "Try gentle swimming or water aerobics",
      "Meditate near water if possible",
      "Keep a water bottle with you always"
    ]
  };
}