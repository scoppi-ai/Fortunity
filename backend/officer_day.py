from datetime import datetime, time, date
from lunar_python import Solar

# The 12 Day Officers in correct order
OFFICERS = [
    "Establish", "Remove", "Full", "Balance", "Stable", "Execute",
    "Break", "Danger", "Success", "Harvest", "Open", "Close"
]

# Earthly Branches in order (English)
EARTHLY_BRANCHES = ["Zi", "Chou", "Yin", "Mao", "Chen", "Si",
                    "Wu", "Wei", "Shen", "You", "Xu", "Hai"]

# Mapping from Chinese characters to English romanization
CHINESE_TO_ENGLISH_BRANCHES = {
    "子": "Zi",    "丑": "Chou",   "寅": "Yin",    "卯": "Mao",
    "辰": "Chen",  "巳": "Si",     "午": "Wu",     "未": "Wei",
    "申": "Shen",  "酉": "You",    "戌": "Xu",     "亥": "Hai"
}

# The 12 Jie Qi that mark the beginning of each lunar month (repeat previous day's officer)
MONTH_START_JIEQI = [
    "立春",  # Li Chun - Start of Spring (1st month)
    "惊蛰",  # Jing Zhe - Insect Awaken (2nd month)
    "清明",  # Qing Ming - Clear and Bright (3rd month)
    "立夏",  # Li Xia - Start of Summer (4th month)
    "芒种",  # Mang Zhong - Planting Grains (5th month)
    "小暑",  # Xiao Shu - Small Summer (6th month)
    "立秋",  # Li Qiu - Start of Autumn (7th month)
    "白露",  # Bai Lu - White Dew (8th month)
    "寒露",  # Han Lu - Cold Dew (9th month)
    "立冬",  # Li Dong - Start of Winter (10th month)
    "大雪",  # Da Xue - Big Snow (11th month)
    "小寒",  # Xiao Han - Small Cold (12th month)
]

def is_month_start_jieqi(check_date: date) -> tuple[bool, str]:
    """
    Check if the given date is a Jieqi that marks the beginning of a lunar month.
    Only these 12 Jie Qi days should repeat the previous day's officer.
    
    Returns:
        Tuple of (is_month_start_jieqi, jieqi_name)
    """
    try:
        # Ensure check_date is a datetime with dummy time (noon)
        check_datetime = datetime.combine(check_date, time(12, 0))
        
        solar = Solar.fromDate(check_datetime)
        lunar = solar.getLunar()
        jieqi_table = lunar.getJieQiTable()

        # Check if any solar term falls on this date
        target_date_str = check_date.strftime('%Y-%m-%d')
        for jieqi_name, jieqi_datetime in jieqi_table.items():
            if jieqi_datetime.toYmd() == target_date_str:
                # Check if this Jie Qi is one of the 12 that mark month beginnings
                if jieqi_name in MONTH_START_JIEQI:
                    print(f"[DEBUG] {check_date} is a month-start Jie Qi day: {jieqi_name}")
                    return True, jieqi_name
                else:
                    print(f"[DEBUG] {check_date} is a Jie Qi day ({jieqi_name}) but not a month-start")
                    return False, jieqi_name
        
        return False, ""
    except Exception as e:
        print(f"[DEBUG] Error checking Jie Qi: {e}")
        return False, ""


def normalize_branch(branch: str) -> str:
    """
    Normalize a branch name to English format.
    Handles both Chinese characters and English romanization.
    """
    # If it's already in English format
    if branch in EARTHLY_BRANCHES:
        return branch
    
    # If it's in Chinese, convert to English
    if branch in CHINESE_TO_ENGLISH_BRANCHES:
        return CHINESE_TO_ENGLISH_BRANCHES[branch]
    
    # If not found, return as is (will be caught by validation)
    return branch

def get_day_officer(month_branch: str, day_branch: str) -> str:
    """
    Calculate the 12-Day Officer using the month's Earthly Branch and the day's Earthly Branch.
    
    Key rule: The Jian (Establish) day occurs when month_branch == day_branch
    Then the cycle continues in order.
    
    Args:
        month_branch: Month's earthly branch (Chinese or English format)
        day_branch: Day's earthly branch (Chinese or English format)
    
    Returns:
        The day officer name
    """
    # Normalize branches to English format
    month_branch_eng = normalize_branch(month_branch)
    day_branch_eng = normalize_branch(day_branch)
    
    print(f"[DEBUG] Original branches: month='{month_branch}', day='{day_branch}'")
    print(f"[DEBUG] Normalized branches: month='{month_branch_eng}', day='{day_branch_eng}'")
    
    if month_branch_eng not in EARTHLY_BRANCHES or day_branch_eng not in EARTHLY_BRANCHES:
        print(f"[DEBUG] Invalid branches after normalization")
        return "Unknown"

    # Get the indices
    month_index = EARTHLY_BRANCHES.index(month_branch_eng)
    day_index = EARTHLY_BRANCHES.index(day_branch_eng)
    
    print(f"[DEBUG] Month '{month_branch_eng}' index: {month_index}")
    print(f"[DEBUG] Day '{day_branch_eng}' index: {day_index}")
    
    # Calculate officer index
    # When day_branch == month_branch, it's "Establish" (index 0)
    # The cycle progresses as days advance
    officer_index = (day_index - month_index) % 12
    
    print(f"[DEBUG] Officer index: {officer_index}")
    print(f"[DEBUG] Officer: {OFFICERS[officer_index]}")
    
    return OFFICERS[officer_index]


def is_jieqi_day(check_date: date) -> bool:
    """
    Check if the given date is a Jieqi solar term day.
    """
    try:
        # Ensure check_date is a datetime with dummy time (noon)
        check_datetime = datetime.combine(check_date, time(12, 0))
        
        solar = Solar.fromDate(check_datetime)
        lunar = solar.getLunar()
        jieqi_table = lunar.getJieQiTable()

        # Check if any solar term falls on this date
        target_date_str = check_date.strftime('%Y-%m-%d')
        for jieqi_name, jieqi_datetime in jieqi_table.items():
            if jieqi_datetime.toYmd() == target_date_str:
                print(f"[DEBUG] {check_date} is a Jie Qi day: {jieqi_name}")
                return True
        
        return False
    except Exception as e:
        print(f"[DEBUG] Error checking Jie Qi: {e}")
        return False


def get_day_officer_with_date(target_date: date) -> dict:
    """
    Get the day officer for a specific date, taking into account Jie Qi rules.
    
    According to the rules:
    1. The Jian (Establish) day occurs when month_branch == day_branch
    2. The cycle continues in order through the 12 officers
    3. EXCEPT: On month-start Jie Qi days (12 specific solar terms), repeat the previous day's officer
    
    Args:
        target_date: The date to calculate for
        
    Returns:
        Dictionary with officer information and debug data
    """
    try:
        # Convert to datetime for lunar_python
        check_datetime = datetime.combine(target_date, time(12, 0))
        
        # Get lunar information
        solar = Solar.fromDate(check_datetime)
        lunar = solar.getLunar()
        
        # Get branches (these come back in Chinese)
        month_branch = lunar.getMonthZhi()  # Month's earthly branch
        day_branch = lunar.getDayZhi()      # Day's earthly branch
        
        print(f"[DEBUG] Date: {target_date}")
        print(f"[DEBUG] Month branch from lunar: '{month_branch}'")
        print(f"[DEBUG] Day branch from lunar: '{day_branch}'")
        
        # Check if it's a month-start Jie Qi day (only 12 specific ones)
        is_month_start, jieqi_name = is_month_start_jieqi(target_date)
        
        # Calculate the officer based on the standard formula
        officer = get_day_officer(month_branch, day_branch)
        
        # If it's a month-start Jie Qi day, we need to repeat the previous day's officer
        if is_month_start:
            print(f"[DEBUG] Month-start Jie Qi day detected ({jieqi_name}), repeating previous day's officer")
            from datetime import timedelta
            yesterday = target_date - timedelta(days=1)
            
            # Get yesterday's result
            yesterday_datetime = datetime.combine(yesterday, time(12, 0))
            yesterday_solar = Solar.fromDate(yesterday_datetime)
            yesterday_lunar = yesterday_solar.getLunar()
            yesterday_month_branch = yesterday_lunar.getMonthZhi()
            yesterday_day_branch = yesterday_lunar.getDayZhi()
            
            # Calculate yesterday's officer
            actual_officer = get_day_officer(yesterday_month_branch, yesterday_day_branch)
            print(f"[DEBUG] Previous day's officer: {actual_officer}")
        else:
            actual_officer = officer
        
        return {
            "date": target_date.strftime('%Y-%m-%d'),
            "month_branch": month_branch,
            "day_branch": day_branch,
            "officer": actual_officer,
            "is_jieqi_day": is_month_start,
            "jieqi_name": jieqi_name if jieqi_name else None,
            "lunar_date": f"{lunar.getYear()}-{lunar.getMonth()}-{lunar.getDay()}",
            "calculated_officer": officer  # Keep the original calculation for reference
        }
        
    except Exception as e:
        print(f"[DEBUG] Error calculating day officer: {e}")
        import traceback
        traceback.print_exc()
        return {
            "date": target_date.strftime('%Y-%m-%d'),
            "officer": "Unknown",
            "error": str(e)
        }


# Test function to verify the calculation
def test_officer_calculation():
    """
    Test the officer calculation with some known examples.
    """
    print("Testing 12-Day Officer Calculation")
    print("=" * 50)
    
    # Test cases based on the rule: Establish day when month_branch == day_branch
    test_cases = [
        # When month and day branches are the same = Establish
        ("Zi", "Zi", "Establish"),
        ("Chou", "Chou", "Establish"), 
        ("Yin", "Yin", "Establish"),
        
        # When day is one position ahead of month = Remove
        ("Zi", "Chou", "Remove"),
        ("Chou", "Yin", "Remove"),
        
        # When day is two positions ahead = Full
        ("Zi", "Yin", "Full"),
        ("Chou", "Mao", "Full"),
        
        # Test wrap-around (Hai -> Zi)
        ("Hai", "Zi", "Remove"),
        ("Xu", "Zi", "Full"),
    ]
    
    print("Manual test cases:")
    for month, day, expected in test_cases:
        result = get_day_officer(month, day)
        status = "✓" if result == expected else "✗"
        print(f"{status} Month: {month}, Day: {day} -> {result} (expected: {expected})")
    
    # Test with Chinese characters
    print("\nTesting with Chinese characters:")
    print("-" * 30)
    chinese_test_cases = [
        ("子", "子", "Establish"),
        ("子", "丑", "Remove"),
        ("子", "寅", "Full"),
    ]
    
    for month, day, expected in chinese_test_cases:
        result = get_day_officer(month, day)
        status = "✓" if result == expected else "✗"
        print(f"{status} Month: {month}, Day: {day} -> {result} (expected: {expected})")
    
    print("\nTesting with actual dates:")
    print("-" * 30)
    
    # Test with some actual dates
    test_dates = [
        date(2024, 1, 1),
        date(2024, 2, 15),
        date(2024, 6, 21),  # Around summer solstice
        date(2024, 2, 3),
        date(2024, 2, 4),
        date(2024, 2, 18),
        date(2024, 2, 19),
        date.today()
    ]
    
    for test_date in test_dates:
        result = get_day_officer_with_date(test_date)
        print(f"Date: {result['date']}")
        print(f"  Lunar: {result.get('lunar_date', 'N/A')}")
        if 'month_branch' in result and 'day_branch' in result:
            print(f"  Branches: {result['month_branch']} (month), {result['day_branch']} (day)")
        print(f"  Officer: {result.get('officer', 'Error')}")
        print(f"  Month-start Jie Qi: {result.get('is_jieqi_day', False)}")
        if result.get('jieqi_name'):
            print(f"  Jie Qi Name: {result['jieqi_name']}")
        if 'error' in result:
            print(f"  Error: {result['error']}")
        print()


if __name__ == "__main__":
    test_officer_calculation()