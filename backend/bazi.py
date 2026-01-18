from datetime import datetime, time, date
from zhdate import ZhDate
from pytz import timezone
from timezone_utils import convert_to_beijing_time
from solar_terms import get_month_branch
from constants import get_element, get_favorable_elements

# 天干地支定义
TIANGAN = ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui']
DIZHI = ['Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai']
ZODIAC = ["Rat", "Ox", "Tiger", "Rabbit", "Dragon", "Snake", "Horse", "Goat", "Monkey", "Rooster", "Dog", "Pig"]

def calculate_year_pillar(gregorian_date: datetime) -> dict:
    """计算年柱（考虑立春分界）"""
    year = gregorian_date.year
    tz = gregorian_date.tzinfo
    spring_cutoff = datetime(year, 2, 4, tzinfo=tz)
    
    if gregorian_date < spring_cutoff:
        year -= 1

    index = (year - 1984) % 60
    return {
        "stem": TIANGAN[index % 10],
        "branch": DIZHI[index % 12],
        "zodiac": ZODIAC[index % 12]
    }

def calculate_day_pillar(user_time, **kwargs) -> dict:
    print(f"[DEBUG] [calculate_day_pillar] user_time type: {type(user_time)}, value: {user_time}")

    if isinstance(user_time, date) and not isinstance(user_time, datetime):
        user_time = datetime.combine(user_time, time(hour=12))

    beijing_time = convert_to_beijing_time(user_time, **kwargs)
    base_date = datetime(2000, 1, 1, tzinfo=beijing_time.tzinfo)
    days_passed = (beijing_time.date() - base_date.date()).days
    index = (54 + days_passed) % 60

    return {
        "stem": TIANGAN[index % 10],
        "branch": DIZHI[index % 12],
        "lunar_date": str(ZhDate.from_datetime(beijing_time.replace(tzinfo=None)))
    }


def get_month_stem(year_stem: str, month_branch: str) -> str:
    """五虎遁规则（已验证）"""
    rules = {
        'Jia': ['Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding'],
        'Ji':  ['Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding'],
        'Yi':  ['Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji'],
        'Geng':['Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji'],
        'Bing':['Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin'],
        'Xin': ['Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin'],
        'Ding':['Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'],
        'Ren': ['Ren', 'Gui', 'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui'],
        'Wu':  ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi'],
        'Gui': ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui', 'Jia', 'Yi']
    }
        # Lunar month index: start from Yin (index 2 in DIZHI)
    lunar_month_index = (DIZHI.index(month_branch) - 2) % 12
    return rules[year_stem][lunar_month_index]


def calculate_month_pillar(user_time: datetime, year_pillar: dict, **kwargs) -> dict:
    """计算月柱（唯一正确定义）"""
    beijing_time = convert_to_beijing_time(user_time, **kwargs)
    month_branch = get_month_branch(beijing_time)
    month_stem = get_month_stem(year_pillar["stem"], month_branch)
    
    return {
        "stem": month_stem,
        "branch": month_branch,
        "debug_info": {
            "calculation_date": beijing_time.strftime("%Y-%m-%d"),
            "year_stem": year_pillar["stem"],
            "month_branch_index": DIZHI.index(month_branch)
        }
    }

def get_bazi_pillars(user_time: datetime, timezone_offset: int = 0) -> dict:
    """Calculate Bazi pillars with timezone adjustment."""
    
    print(f"[DEBUG] [get_bazi_pillars] user_time type: {type(user_time)}, value: {user_time}")
    
    # ✅ Enforce datetime
    if isinstance(user_time, datetime):
        pass
    elif isinstance(user_time, date):
        user_time = datetime.combine(user_time, time(hour=12))
    else:
        raise ValueError("user_time must be a datetime or date object")
    
    # Optional debug print
    print(f"[DEBUG] Normalized user_time: {user_time}, type: {type(user_time)}")

    kwargs = {"timezone_offset": timezone_offset}

    beijing_time = convert_to_beijing_time(user_time, **kwargs)

    year_pillar = calculate_year_pillar(beijing_time)
    month_pillar = calculate_month_pillar(user_time, year_pillar, **kwargs)
    day_pillar = calculate_day_pillar(user_time, **kwargs)

    def enrich(pillar: dict) -> dict:
        return {
            **pillar,
            "element": [get_element(pillar["stem"]), get_element(pillar["branch"])],
            "zodiac": ZODIAC[DIZHI.index(pillar["branch"])]
        }

    return {
        "year": enrich(year_pillar),
        "month": enrich(month_pillar),
        "day": enrich(day_pillar),
        "lunar_date": str(ZhDate.from_datetime(beijing_time.replace(tzinfo=None)))
    }