from datetime import datetime
import random
# Import at the top of the file
import math

# Daily Fortune Components based on various factors

# Officer Day Influences
OFFICER_DAY_FORTUNE = {
    "Establish": {
        "energy": "Initiating",
        "fortune_boost": ["career", "new_ventures"],
        "caution_areas": ["travel", "health"],
        "daily_theme": "Today favors new beginnings and laying foundations. Your initiative will be rewarded.",
        "meditation": "Plant seeds of intention today, for they will grow into tomorrow's success."
    },
    "Remove": {
        "energy": "Cleansing",
        "fortune_boost": ["health", "relationships"],
        "caution_areas": ["partnerships", "contracts"],
        "daily_theme": "Release what no longer serves you. Clearing obstacles opens new pathways.",
        "meditation": "Let go of the old to make room for blessings waiting to enter your life."
    },
    "Full": {
        "energy": "Abundant",
        "fortune_boost": ["wealth", "social"],
        "caution_areas": ["new_ventures", "health"],
        "daily_theme": "Abundance flows to you today. Celebrate completions and share your joy.",
        "meditation": "Gratitude multiplies blessings. Count your fortunes and they shall increase."
    },
    "Balance": {
        "energy": "Harmonizing",
        "fortune_boost": ["relationships", "negotiations"],
        "caution_areas": ["risks", "extremes"],
        "daily_theme": "Seek middle ground in all matters. Balance brings lasting success.",
        "meditation": "In stillness, find your center. From balance, all things flow harmoniously."
    },
    "Stable": {
        "energy": "Grounding",
        "fortune_boost": ["commitments", "planning"],
        "caution_areas": ["changes", "travel"],
        "daily_theme": "Commitments made today have lasting power. Build on solid ground.",
        "meditation": "Like a mountain, be unmoved by passing storms. Stability is your strength."
    },
    "Execute": {
        "energy": "Decisive",
        "fortune_boost": ["leadership", "implementation"],
        "caution_areas": ["flexibility", "creativity"],
        "daily_theme": "Take decisive action on pending matters. Your determination shapes destiny.",
        "meditation": "The warrior acts with purpose. Channel your will into focused action."
    },
    "Break": {
        "energy": "Transforming",
        "fortune_boost": ["change", "endings"],
        "caution_areas": ["new_beginnings", "stability"],
        "daily_theme": "Breaking old patterns creates space for growth. Embrace necessary endings.",
        "meditation": "Sometimes we must break to breakthrough. Trust the transformation process."
    },
    "Danger": {
        "energy": "Cautious",
        "fortune_boost": ["awareness", "protection"],
        "caution_areas": ["risks", "investments"],
        "daily_theme": "Heightened awareness protects you today. Proceed with wisdom and care.",
        "meditation": "The wise navigator sees rocks beneath calm waters. Caution is not fear, but wisdom."
    },
    "Success": {
        "energy": "Achieving",
        "fortune_boost": ["goals", "recognition"],
        "caution_areas": ["conflicts", "legal"],
        "daily_theme": "Success crowns your efforts today. Step forward to claim your achievements.",
        "meditation": "Success is not a destination but a journey. Celebrate each milestone."
    },
    "Harvest": {
        "energy": "Receiving",
        "fortune_boost": ["income", "collections"],
        "caution_areas": ["giving", "new_investments"],
        "daily_theme": "Reap the rewards of past efforts. What you've sown now returns to you.",
        "meditation": "The harvest teaches patience. Every season has its purpose and reward."
    },
    "Open": {
        "energy": "Expanding",
        "fortune_boost": ["opportunities", "networking"],
        "caution_areas": ["closures", "endings"],
        "daily_theme": "Doors open before you today. Welcome new opportunities with open arms.",
        "meditation": "An open heart attracts infinite possibilities. Be receptive to universal gifts."
    },
    "Close": {
        "energy": "Reflecting",
        "fortune_boost": ["rest", "meditation"],
        "caution_areas": ["new_ventures", "social"],
        "daily_theme": "Rest and reflection restore your spirit. Honor the need for sacred pause.",
        "meditation": "In closing one chapter, we prepare to write the next. Rest is sacred preparation."
    }
}

# Element-based Daily Guidance
ELEMENT_GUIDANCE = {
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
}

# Chinese Zodiac Daily Influences
CHINESE_ZODIAC_DAILY = {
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
}

# Western Zodiac Energy Cycles
WESTERN_ZODIAC_DAILY = {
    "Aries": {"power_day": "Tuesday", "energy_peak": "Morning", "focus": "Initiative"},
    "Taurus": {"power_day": "Friday", "energy_peak": "Afternoon", "focus": "Stability"},
    "Gemini": {"power_day": "Wednesday", "energy_peak": "Variable", "focus": "Communication"},
    "Cancer": {"power_day": "Monday", "energy_peak": "Evening", "focus": "Emotions"},
    "Leo": {"power_day": "Sunday", "energy_peak": "Noon", "focus": "Leadership"},
    "Virgo": {"power_day": "Wednesday", "energy_peak": "Morning", "focus": "Details"},
    "Libra": {"power_day": "Friday", "energy_peak": "Afternoon", "focus": "Harmony"},
    "Scorpio": {"power_day": "Tuesday", "energy_peak": "Night", "focus": "Transformation"},
    "Sagittarius": {"power_day": "Thursday", "energy_peak": "Morning", "focus": "Adventure"},
    "Capricorn": {"power_day": "Saturday", "energy_peak": "Evening", "focus": "Achievement"},
    "Aquarius": {"power_day": "Saturday", "energy_peak": "Variable", "focus": "Innovation"},
    "Pisces": {"power_day": "Thursday", "energy_peak": "Night", "focus": "Intuition"}
}

# Daily Activities Recommendations
DAILY_ACTIVITIES = {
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
}

def generate_daily_fortune(birth_date: datetime, 
                         current_date: datetime,
                         officer_day: str,
                         dominant_element: str,
                         chinese_zodiac: str,
                         western_zodiac: str) -> dict:
    """
    Generate comprehensive daily fortune based on all factors.
    
    Args:
        birth_date: User's birth date
        current_date: Today's date
        officer_day: Today's officer day name
        dominant_element: User's dominant element
        chinese_zodiac: User's Chinese zodiac
        western_zodiac: User's Western zodiac
        
    Returns:
        Dictionary with complete daily fortune
    """
    
    # Get base fortune from officer day
    officer_fortune = OFFICER_DAY_FORTUNE.get(officer_day.replace(" Day", ""), 
                                             OFFICER_DAY_FORTUNE["Balance"])
    
    # Get element guidance
    element_guide = ELEMENT_GUIDANCE.get(dominant_element, ELEMENT_GUIDANCE["Earth"])
    
    # Get zodiac influences
    chinese_daily = CHINESE_ZODIAC_DAILY.get(chinese_zodiac, {})
    western_daily = WESTERN_ZODIAC_DAILY.get(western_zodiac, {})
    
    # Calculate biorhythm (simplified)
    days_lived = (current_date - birth_date).days
    physical = abs(math.sin(2 * math.pi * days_lived / 23))
    emotional = abs(math.sin(2 * math.pi * days_lived / 28))
    intellectual = abs(math.sin(2 * math.pi * days_lived / 33))
    
    # Generate lucky numbers (based on date and personal factors)
    random.seed(current_date.toordinal() + birth_date.toordinal())
    lucky_numbers = sorted(random.sample(range(1, 50), 3))
    
    # Determine overall fortune level (1-5 stars)
    fortune_score = 3  # Base score
    if officer_day in ["Success", "Full", "Harvest", "Open"]:
        fortune_score += 1
    if officer_day in ["Danger", "Break"]:
        fortune_score -= 1
    if physical > 0.8 or emotional > 0.8:
        fortune_score += 1
    fortune_score = max(1, min(5, fortune_score))  # Keep between 1-5
    
    # Generate personalized message
    personal_message = f"As a {chinese_zodiac} born under {western_zodiac}, " \
                      f"today's {officer_fortune['energy']} energy enhances your natural " \
                      f"{element_guide['affirmation'].split()[1]} qualities. "
    
    # Activity recommendations based on officer day
    activities = DAILY_ACTIVITIES.copy()
    boost_areas = officer_fortune.get("fortune_boost", [])
    caution_areas = officer_fortune.get("caution_areas", [])
    
    recommended_activities = []
    avoid_activities = []
    
    for area in boost_areas:
        if area in activities:
            recommended_activities.extend(activities[area]["auspicious"][:2])
    
    for area in caution_areas:
        if area in activities:
            avoid_activities.extend(activities[area]["inauspicious"][:2])
    
    return {
        "date": current_date.strftime("%Y-%m-%d"),
        "overall_fortune": fortune_score,
        "fortune_summary": officer_fortune["daily_theme"],
        "personal_message": personal_message,
        "meditation": officer_fortune["meditation"],
        
        "energy_reading": {
            "physical": round(physical * 100),
            "emotional": round(emotional * 100),
            "intellectual": round(intellectual * 100)
        },
        
        "element_guidance": {
            "morning_ritual": element_guide["morning_ritual"],
            "power_hours": element_guide["power_hours"],
            "lucky_directions": element_guide["lucky_directions"],
            "enhancement_tip": element_guide["enhance"],
            "avoid": element_guide["avoid"]
        },
        
        "zodiac_insights": {
            "chinese_zodiac": {
                "best_hours": chinese_daily.get("best_hours", ""),
                "lucky_activities": chinese_daily.get("lucky_activities", []),
                "daily_mantra": chinese_daily.get("daily_mantra", "")
            },
            "western_zodiac": {
                "power_day": western_daily.get("power_day", ""),
                "energy_peak": western_daily.get("energy_peak", ""),
                "focus_area": western_daily.get("focus", "")
            }
        },
        
        "daily_numbers": {
            "lucky_numbers": lucky_numbers,
            "power_hour": chinese_daily.get("best_hours", "").split(" - ")[0] if chinese_daily else "9 AM"
        },
        
        "action_guide": {
            "recommended": recommended_activities[:3],
            "avoid": avoid_activities[:3],
            "best_decision_time": element_guide["power_hours"].split(", ")[0],
            "meditation_time": "Before sleep"
        },
        
        "color_therapy": {
            "wear": _get_lucky_color(dominant_element, officer_day),
            "avoid": _get_avoid_color(dominant_element),
            "environment": _get_environment_color(western_zodiac)
        },
        
        "wellness_tip": _generate_wellness_tip(dominant_element, officer_day, current_date.weekday()),
        
        "affirmation": element_guide["affirmation"]
    }

def _get_lucky_color(element: str, officer_day: str) -> str:
    """Get lucky color based on element and officer day."""
    element_colors = {
        "Wood": ["Green", "Turquoise"],
        "Fire": ["Red", "Purple"],
        "Earth": ["Yellow", "Brown"],
        "Metal": ["White", "Silver"],
        "Water": ["Black", "Blue"]
    }
    
    officer_colors = {
        "Success": "Gold",
        "Full": "Orange",
        "Open": "Light Blue",
        "Danger": "Grey"
    }
    
    base_colors = element_colors.get(element, ["Grey"])
    special_color = officer_colors.get(officer_day.replace(" Day", ""))
    
    if special_color:
        return f"{base_colors[0]} with {special_color} accents"
    return base_colors[0]

def _get_avoid_color(element: str) -> str:
    """Get color to avoid based on element conflicts."""
    avoid_colors = {
        "Wood": "White",  # Metal cuts Wood
        "Fire": "Black",  # Water extinguishes Fire
        "Earth": "Green", # Wood depletes Earth
        "Metal": "Red",   # Fire melts Metal
        "Water": "Yellow" # Earth absorbs Water
    }
    return avoid_colors.get(element, "None")

def _get_environment_color(zodiac: str) -> str:
    """Get environment color based on Western zodiac."""
    zodiac_colors = {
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
    }
    return zodiac_colors.get(zodiac, "White")

def _generate_wellness_tip(element: str, officer_day: str, weekday: int) -> str:
    """Generate daily wellness tip."""
    tips = {
        "Wood": [
            "Stretch your body to maintain flexibility",
            "Take a walk in nature to recharge",
            "Practice deep breathing exercises"
        ],
        "Fire": [
            "Engage in cardio exercise to channel energy",
            "Express creativity through art or music",
            "Share laughter with loved ones"
        ],
        "Earth": [
            "Eat grounding foods like root vegetables",
            "Practice meditation for inner stability",
            "Create a comfortable, organized space"
        ],
        "Metal": [
            "Practice breathing exercises for clarity",
            "Declutter your space for mental clarity",
            "Journal to process thoughts"
        ],
        "Water": [
            "Stay hydrated throughout the day",
            "Take a relaxing bath or swim",
            "Practice flowing movements like tai chi"
        ]
    }
    
    element_tips = tips.get(element, tips["Earth"])
    return element_tips[weekday % len(element_tips)]