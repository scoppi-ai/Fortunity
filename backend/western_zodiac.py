from datetime import datetime

# Western Zodiac signs with date ranges and details
WESTERN_ZODIAC_DETAILS = {
    "Capricorn": {
        "symbol": "Goat",
        "element": "Earth",
        "ruler": "Saturn",
        "date_range": "December 22 - January 19",
        "strengths": "Responsible, disciplined, self-control, good managers, ambitious, patient",
        "weaknesses": "Know-it-all, unforgiving, condescending, expecting the worst",
        "lucky_color": "Brown, Black",
        "lucky_numbers": [4, 8, 13, 22],
        "lucky_day": "Saturday",
        "jewelry": "Black Pearl",
        "best_match": ["Taurus", "Virgo", "Scorpio", "Pisces"],
        "celebrities": ["Michelle Obama", "Stephen Hawking", "Martin Luther King Jr.", "Isaac Newton", "LeBron James", "Timothée Chalamet", "Dolly Parton", "Zayn Malik"]
    },
    "Aquarius": {
        "symbol": "Water Bearer",
        "element": "Air",
        "ruler": "Uranus",
        "date_range": "January 20 - February 18",
        "strengths": "Progressive, original, independent, humanitarian, intellectual, innovative",
        "weaknesses": "Runs from emotional expression, temperamental, uncompromising, aloof",
        "lucky_color": "Light Blue, Silver",
        "lucky_numbers": [4, 7, 11, 22, 29],
        "lucky_day": "Saturday",
        "jewelry": "Amethyst",
        "best_match": ["Gemini", "Libra", "Sagittarius", "Aries"],
        "celebrities": ["Oprah Winfrey", "Abraham Lincoln", "Bob Marley", "Jennifer Aniston", "Harry Styles", "Shakira", "The Weeknd", "Cristiano Ronaldo"]
    },
    "Pisces": {
        "symbol": "Fish",
        "element": "Water",
        "ruler": "Neptune",
        "date_range": "February 19 - March 20",
        "strengths": "Compassionate, artistic, intuitive, gentle, wise, musical",
        "weaknesses": "Fearful, overly trusting, sad, desire to escape reality",
        "lucky_color": "Mauve, Lilac, Purple, Violet, Sea Green",
        "lucky_numbers": [3, 9, 12, 15, 18, 24],
        "lucky_day": "Thursday",
        "jewelry": "Aquamarine",
        "best_match": ["Cancer", "Scorpio", "Taurus", "Capricorn"],
        "celebrities": ["Albert Einstein", "Rihanna", "Steve Jobs", "George Washington", "Rihanna", "Justin Bieber", "Bad Bunny", "Millie Bobby Brown", "Camila Cabello"]
    },
    "Aries": {
        "symbol": "Ram",
        "element": "Fire",
        "ruler": "Mars",
        "date_range": "March 21 - April 19",
        "strengths": "Courageous, determined, confident, enthusiastic, optimistic, passionate",
        "weaknesses": "Impatient, moody, short-tempered, impulsive, aggressive",
        "lucky_color": "Red",
        "lucky_numbers": [1, 8, 17],
        "lucky_day": "Tuesday",
        "jewelry": "Diamond",
        "best_match": ["Leo", "Sagittarius", "Gemini", "Aquarius"],
        "celebrities": ["Leonardo da Vinci", "Charlie Chaplin", "Robert Downey Jr.", "Lady Gaga", "Emma Watson", "Chance the Rapper", "Kristen Stewart"]
    },
    "Taurus": {
        "symbol": "Bull",
        "element": "Earth",
        "ruler": "Venus",
        "date_range": "April 20 - May 20",
        "strengths": "Reliable, patient, practical, devoted, responsible, stable",
        "weaknesses": "Stubborn, possessive, uncompromising, materialistic",
        "lucky_color": "Green, Pink",
        "lucky_numbers": [2, 6, 9, 12, 24],
        "lucky_day": "Friday",
        "jewelry": "Emerald",
        "best_match": ["Cancer", "Virgo", "Capricorn", "Pisces"],
        "celebrities": ["Queen Elizabeth II", "William Shakespeare", "Audrey Hepburn", "Mark Zuckerberg", "Dwayne Johnson", "Gigi Hadid", "Lizzo", "Travis Scott", "Gal Gadot"]
    },
    "Gemini": {
        "symbol": "Twins",
        "element": "Air",
        "ruler": "Mercury",
        "date_range": "May 21 - June 20",
        "strengths": "Multifarious, perspicacious, smart, cheerful, quick-witted, charming",
        "weaknesses": "Fickle, gossipy, amphibian",
        "lucky_color": "Yellow",
        "lucky_numbers": [5, 7, 14, 23],
        "lucky_day": "Wednesday",
        "jewelry": "Opal",
        "best_match": ["Aquarius", "Libra", "Aries", "Leo"],
        "celebrities": ["John F. Kennedy", "Marilyn Monroe", "Queen Victoria", "Bob Dylan", "Tom Holland", "Kanye West", "Kendrick Lamar", "Chris Evans"]
    },
    "Cancer": {
        "symbol": "Crab",
        "element": "Water",
        "ruler": "Moon",
        "date_range": "June 21 - July 22",
        "strengths": "Tenacious, highly imaginative, loyal, emotional, sympathetic, persuasive",
        "weaknesses": "Moody, pessimistic, suspicious, manipulative, insecure",
        "lucky_color": "White",
        "lucky_numbers": [2, 3, 15, 20],
        "lucky_day": "Monday",
        "jewelry": "Pearl",
        "best_match": ["Taurus", "Pisces", "Scorpio", "Virgo"],
        "celebrities": ["Nelson Mandela", "Princess Diana", "Tom Hanks", "Meryl Streep", "Ariana Grande", "Post Malone", "Selena Gomez", "Margot Robbie", "Chris Pratt"]
    },
    "Leo": {
        "symbol": "Lion",
        "element": "Fire",
        "ruler": "Sun",
        "date_range": "July 23 - August 22",
        "strengths": "Creative, passionate, generous, warm-hearted, cheerful, humorous",
        "weaknesses": "Arrogant, stubborn, self-centered, lazy, inflexible",
        "lucky_color": "Gold, Yellow, Orange",
        "lucky_numbers": [1, 3, 10, 19],
        "lucky_day": "Sunday",
        "jewelry": "Ruby",
        "best_match": ["Aries", "Sagittarius", "Gemini", "Libra"],
        "celebrities": ["Barack Obama", "Madonna", "Jennifer Lawrence", "Daniel Radcliffe", "Kylie Jenner", "Shawn Mendes", "Dua Lipa", "Jason Momoa"]
    },
    "Virgo": {
        "symbol": "Virgin",
        "element": "Earth",
        "ruler": "Mercury",
        "date_range": "August 23 - September 22",
        "strengths": "Loyal, analytical, kind, hardworking, practical, detail-oriented",
        "weaknesses": "Shyness, worry, overly critical of self and others, all work and no play",
        "lucky_color": "Grey, Beige, Pale Yellow",
        "lucky_numbers": [5, 14, 15, 23, 32],
        "lucky_day": "Wednesday",
        "jewelry": "Sapphire",
        "best_match": ["Taurus", "Cancer", "Scorpio", "Capricorn"],
        "celebrities": ["Beyoncé", "Warren Buffett", "Mother Teresa", "Stephen King", "Zendaya", "Keanu Reeves", "Blake Lively", "Nick Jonas"]
    },
    "Libra": {
        "symbol": "Scales",
        "element": "Air",
        "ruler": "Venus",
        "date_range": "September 23 - October 22",
        "strengths": "Cooperative, diplomatic, gracious, fair-minded, social, charming",
        "weaknesses": "Indecisive, avoids confrontations, self-pity, carries grudges",
        "lucky_color": "Pink, Green",
        "lucky_numbers": [4, 6, 13, 15, 24],
        "lucky_day": "Friday",
        "jewelry": "Opal",
        "best_match": ["Gemini", "Leo", "Sagittarius", "Aquarius"],
        "celebrities": ["John Lennon", "Gandhi", "Oscar Wilde", "Kim Kardashian", "Bruno Mars", "Cardi B", "Will Smith", "Bella Hadid"]
    },
    "Scorpio": {
        "symbol": "Scorpion",
        "element": "Water",
        "ruler": "Mars & Pluto",
        "date_range": "October 23 - November 21",
        "strengths": "Resourceful, brave, passionate, stubborn, a true friend, mysterious",
        "weaknesses": "Distrusting, jealous, secretive, violent, manipulative",
        "lucky_color": "Scarlet, Red, Rust",
        "lucky_numbers": [8, 11, 18, 22],
        "lucky_day": "Tuesday",
        "jewelry": "Topaz",
        "best_match": ["Cancer", "Virgo", "Capricorn", "Pisces"],
        "celebrities": ["Marie Curie", "Pablo Picasso", "Bill Gates", "Hillary Clinton", "Drake", "Kendall Jenner", "SZA", "Pete Davidson", "Emma Stone"]
    },
    "Sagittarius": {
        "symbol": "Archer",
        "element": "Fire",
        "ruler": "Jupiter",
        "date_range": "November 22 - December 21",
        "strengths": "Generous, idealistic, great sense of humor, adventurous, optimistic",
        "weaknesses": "Promises more than can deliver, impatient, will say anything",
        "lucky_color": "Blue",
        "lucky_numbers": [3, 7, 9, 12, 21],
        "lucky_day": "Thursday",
        "jewelry": "Turquoise",
        "best_match": ["Aries", "Leo", "Libra", "Aquarius"],
        "celebrities": ["Walt Disney", "Winston Churchill", "Taylor Swift", "Billie Eilish", "Nicki Minaj", "Miley Cyrus", "Brad Pitt"]
    }
}

def get_western_zodiac(birth_date: datetime) -> dict:
    """
    Calculate Western zodiac sign based on birth date.
    
    Args:
        birth_date: Birth date as datetime object
        
    Returns:
        Dictionary with zodiac sign and all related information
    """
    month = birth_date.month
    day = birth_date.day
    
    # Zodiac date ranges
    zodiac_dates = [
        ((12, 22), (1, 19), "Capricorn"),
        ((1, 20), (2, 18), "Aquarius"),
        ((2, 19), (3, 20), "Pisces"),
        ((3, 21), (4, 19), "Aries"),
        ((4, 20), (5, 20), "Taurus"),
        ((5, 21), (6, 20), "Gemini"),
        ((6, 21), (7, 22), "Cancer"),
        ((7, 23), (8, 22), "Leo"),
        ((8, 23), (9, 22), "Virgo"),
        ((9, 23), (10, 22), "Libra"),
        ((10, 23), (11, 21), "Scorpio"),
        ((11, 22), (12, 21), "Sagittarius")
    ]
    
    # Find zodiac sign
    zodiac_sign = "Unknown"
    for start_date, end_date, sign in zodiac_dates:
        start_month, start_day = start_date
        end_month, end_day = end_date
        
        if start_month == 12 and month == 12 and day >= start_day:
            zodiac_sign = sign
            break
        elif end_month == 1 and month == 1 and day <= end_day:
            zodiac_sign = "Capricorn"
            break
        elif (month == start_month and day >= start_day) or (month == end_month and day <= end_day):
            zodiac_sign = sign
            break
    
    # Get detailed information
    details = WESTERN_ZODIAC_DETAILS.get(zodiac_sign, {})
    
    return {
        "sign": zodiac_sign,
        "symbol": details.get("symbol", ""),
        "element": details.get("element", ""),
        "ruler": details.get("ruler", ""),
        "date_range": details.get("date_range", ""),
        "strengths": details.get("strengths", ""),
        "weaknesses": details.get("weaknesses", ""),
        "lucky_color": details.get("lucky_color", ""),
        "lucky_numbers": details.get("lucky_numbers", []),
        "lucky_day": details.get("lucky_day", ""),
        "jewelry": details.get("jewelry", ""),
        "best_match": details.get("best_match", []),
        "celebrities": details.get("celebrities", [])
    }

# Test function
if __name__ == "__main__":
    test_dates = [
        datetime(1990, 5, 27),  # Gemini
        datetime(2000, 12, 25), # Capricorn
        datetime(1988, 8, 15),  # Leo
        datetime(2023, 10, 10), # Libra
    ]
    
    for date in test_dates:
        result = get_western_zodiac(date)
        print(f"Date: {date.strftime('%Y-%m-%d')}")
        print(f"Zodiac: {result['sign']} ({result['symbol']})")
        print(f"Element: {result['element']}, Ruler: {result['ruler']}")
        print(f"Strengths: {result['strengths']}")
        print("-" * 50)