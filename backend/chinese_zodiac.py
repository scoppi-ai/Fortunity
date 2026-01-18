from datetime import datetime

# Chinese Zodiac Animals in order
ZODIAC_ANIMALS = ["Rat", "Ox", "Tiger", "Rabbit", "Dragon", "Snake", 
                  "Horse", "Goat", "Monkey", "Rooster", "Dog", "Pig"]

# Zodiac characteristics and attributes
ZODIAC_DETAILS = {
    "Rat": {
        "characteristics": "Quick-witted, resourceful, versatile, kind, smart, and lovely",
        "lucky_flowers": "Lily, African Violet",
        "lucky_colors": ["Blue", "Gold", "Green"],
        "unlucky_colors": ["Yellow", "Brown"],
        "lucky_numbers": [2, 3],
        "unlucky_numbers": [5, 9],
        "compatible_signs": ["Ox", "Dragon", "Monkey"],
        "incompatible_signs": ["Horse", "Rooster"]
    },
    "Ox": {
        "characteristics": "Diligent, dependable, strong, determined, loyal, reliable",
        "lucky_flowers": "Tulip, Peach Blossom",
        "lucky_colors": ["White", "Yellow", "Green"],
        "unlucky_colors": ["Blue"],
        "lucky_numbers": [1, 4],
        "unlucky_numbers": [5, 6],
        "compatible_signs": ["Rat", "Snake", "Rooster"],
        "incompatible_signs": ["Tiger", "Dragon", "Horse", "Goat"]
    },
    "Tiger": {
        "characteristics": "Brave, confident, competitive, unpredictable, and self-assured",
        "lucky_flowers": "Yellow Lily, Cineraria",
        "lucky_colors": ["Blue", "Grey", "Orange"],
        "unlucky_colors": ["Brown"],
        "lucky_numbers": [1, 3, 4],
        "unlucky_numbers": [6, 7, 8],
        "compatible_signs": ["Dragon", "Horse", "Pig"],
        "incompatible_signs": ["Ox", "Snake", "Monkey"]
    },
    "Rabbit": {
        "characteristics": "Quiet, elegant, kind, responsible, patient, and tender",
        "lucky_flowers": "Plantain Lily, Jasmine",
        "lucky_colors": ["Red", "Pink", "Purple", "Blue"],
        "unlucky_colors": ["Dark Brown", "Dark Yellow", "White"],
        "lucky_numbers": [3, 4, 6],
        "unlucky_numbers": [1, 7, 8],
        "compatible_signs": ["Goat", "Monkey", "Dog", "Pig"],
        "incompatible_signs": ["Snake", "Rooster"]
    },
    "Dragon": {
        "characteristics": "Confident, intelligent, enthusiastic, charismatic, and ambitious",
        "lucky_flowers": "Bleeding Heart, Dragon Flower",
        "lucky_colors": ["Gold", "Silver", "Grey", "Yellow"],
        "unlucky_colors": ["Blue", "Green"],
        "lucky_numbers": [1, 6, 7],
        "unlucky_numbers": [3, 8],
        "compatible_signs": ["Rooster", "Rat", "Monkey"],
        "incompatible_signs": ["Ox", "Goat", "Dog"]
    },
    "Snake": {
        "characteristics": "Enigmatic, intelligent, wise, charming, and romantic",
        "lucky_flowers": "Orchid, Cactus",
        "lucky_colors": ["Black", "Red", "Yellow"],
        "unlucky_colors": ["Brown", "Gold", "White"],
        "lucky_numbers": [2, 8, 9],
        "unlucky_numbers": [1, 6, 7],
        "compatible_signs": ["Dragon", "Rooster"],
        "incompatible_signs": ["Tiger", "Rabbit", "Goat", "Pig"]
    },
    "Horse": {
        "characteristics": "Animated, active, energetic, optimistic, and freedom-loving",
        "lucky_flowers": "Calla Lily, Jasmine",
        "lucky_colors": ["Yellow", "Green"],
        "unlucky_colors": ["Blue", "White"],
        "lucky_numbers": [2, 3, 7],
        "unlucky_numbers": [1, 5, 6],
        "compatible_signs": ["Tiger", "Goat", "Rabbit"],
        "incompatible_signs": ["Rat", "Ox", "Rooster"]
    },
    "Goat": {
        "characteristics": "Calm, gentle, creative, thoughtful, and sympathetic",
        "lucky_flowers": "Carnation, Primrose",
        "lucky_colors": ["Brown", "Red", "Purple"],
        "unlucky_colors": ["Blue", "Black"],
        "lucky_numbers": [2, 7],
        "unlucky_numbers": [4, 9],
        "compatible_signs": ["Horse", "Rabbit", "Pig"],
        "incompatible_signs": ["Ox", "Dragon", "Snake", "Dog"]
    },
    "Monkey": {
        "characteristics": "Sharp, smart, curious, mischievous, and clever",
        "lucky_flowers": "Chrysanthemum",
        "lucky_colors": ["White", "Blue", "Gold"],
        "unlucky_colors": ["Red", "Pink"],
        "lucky_numbers": [4, 9],
        "unlucky_numbers": [2, 7],
        "compatible_signs": ["Ox", "Rabbit"],
        "incompatible_signs": ["Tiger", "Pig"]
    },
    "Rooster": {
        "characteristics": "Observant, hardworking, resourceful, courageous, and talented",
        "lucky_flowers": "Gladiola, Cockscomb",
        "lucky_colors": ["Gold", "Brown", "Yellow"],
        "unlucky_colors": ["Red", "Orange", "Purple"],
        "lucky_numbers": [5, 7, 8],
        "unlucky_numbers": [1, 3, 9],
        "compatible_signs": ["Ox", "Snake"],
        "incompatible_signs": ["Rat", "Horse", "Rabbit", "Dog"]
    },
    "Dog": {
        "characteristics": "Loyal, honest, responsible, reliable, and understanding",
        "lucky_flowers": "Rose, Cymbidium Orchid",
        "lucky_colors": ["Red", "Green", "Purple"],
        "unlucky_colors": ["Blue", "White", "Gold"],
        "lucky_numbers": [3, 4, 9],
        "unlucky_numbers": [1, 6, 7],
        "compatible_signs": ["Rabbit"],
        "incompatible_signs": ["Dragon", "Goat", "Rooster"]
    },
    "Pig": {
        "characteristics": "Generous, compassionate, diligent, patient, and understanding",
        "lucky_flowers": "Hydrangea, Daisy",
        "lucky_colors": ["Yellow", "Grey", "Brown"],
        "unlucky_colors": ["Red", "Blue", "Green"],
        "lucky_numbers": [2, 5, 8],
        "unlucky_numbers": [1, 7],
        "compatible_signs": ["Tiger", "Rabbit", "Goat"],
        "incompatible_signs": ["Snake", "Monkey"]
    }
}

def get_chinese_zodiac(birth_date: datetime) -> dict:
    """
    Calculate Chinese zodiac sign based on birth date.
    Note: This uses a simplified calculation based on year only.
    For accurate results, lunar calendar conversion should be used.
    
    Args:
        birth_date: Birth date as datetime object
        
    Returns:
        Dictionary with zodiac sign and all related information
    """
    year = birth_date.year
    
    # Chinese zodiac cycle starts from year 4 (Rat year)
    # The cycle repeats every 12 years
    zodiac_index = (year - 4) % 12
    zodiac_sign = ZODIAC_ANIMALS[zodiac_index]
    
    # Get detailed information for this zodiac sign
    details = ZODIAC_DETAILS.get(zodiac_sign, {})
    
    return {
        "sign": zodiac_sign,
        "characteristics": details.get("characteristics", ""),
        "lucky_flowers": details.get("lucky_flowers", ""),
        "lucky_colors": details.get("lucky_colors", []),
        "unlucky_colors": details.get("unlucky_colors", []),
        "lucky_numbers": details.get("lucky_numbers", []),
        "unlucky_numbers": details.get("unlucky_numbers", []),
        "compatible_signs": details.get("compatible_signs", []),
        "incompatible_signs": details.get("incompatible_signs", [])
    }

def get_chinese_zodiac_from_branch(branch: str) -> str:
    """
    Get Chinese zodiac from earthly branch.
    
    Args:
        branch: Earthly branch in Chinese or English
        
    Returns:
        Zodiac animal name
    """
    branch_to_zodiac = {
        'Zi': 'Rat', '子': 'Rat',
        'Chou': 'Ox', '丑': 'Ox',
        'Yin': 'Tiger', '寅': 'Tiger',
        'Mao': 'Rabbit', '卯': 'Rabbit',
        'Chen': 'Dragon', '辰': 'Dragon',
        'Si': 'Snake', '巳': 'Snake',
        'Wu': 'Horse', '午': 'Horse',
        'Wei': 'Goat', '未': 'Goat',
        'Shen': 'Monkey', '申': 'Monkey',
        'You': 'Rooster', '酉': 'Rooster',
        'Xu': 'Dog', '戌': 'Dog',
        'Hai': 'Pig', '亥': 'Pig',
    }
    
    return branch_to_zodiac.get(branch, 'Unknown')

# Test function
if __name__ == "__main__":
    # Test with some birth dates
    test_dates = [
        datetime(1990, 5, 15),  # Horse
        datetime(2000, 1, 1),   # Rabbit (Dragon after Chinese New Year)
        datetime(1988, 7, 25),  # Dragon
        datetime(2023, 3, 10),  # Rabbit
    ]
    
    for date in test_dates:
        result = get_chinese_zodiac(date)
        print(f"Date: {date.strftime('%Y-%m-%d')}")
        print(f"Zodiac: {result['sign']}")
        print(f"Characteristics: {result['characteristics']}")
        print(f"Lucky Colors: {', '.join(result['lucky_colors'])}")
        print(f"Lucky Numbers: {', '.join(map(str, result['lucky_numbers']))}")
        print("-" * 50)