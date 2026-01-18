from datetime import datetime
from lunar_python import Lunar, EightChar

# Convert a datetime into BaZi pillars
def get_bazi_pillars(dt: datetime, timezone_offset: int = 0):
    lunar = Lunar.fromDate(dt)
    eight_char = EightChar.fromLunar(lunar)

    return {
        "year": {"stem": eight_char.getYearGan(), "branch": eight_char.getYearZhi()},
        "month": {"stem": eight_char.getMonthGan(), "branch": eight_char.getMonthZhi()},
        "day": {"stem": eight_char.getDayGan(), "branch": eight_char.getDayZhi()},
        "time": {"stem": eight_char.getTimeGan(), "branch": eight_char.getTimeZhi()}
    }

# Map each Heavenly Stem to its corresponding element
STEM_TO_ELEMENT = {
    "Jia": "Wood", "Yi": "Wood",
    "Bing": "Fire", "Ding": "Fire",
    "Wu": "Earth", "Ji": "Earth",
    "Geng": "Metal", "Xin": "Metal",
    "Ren": "Water", "Gui": "Water"
}

# Map each Earthly Branch to its primary element
BRANCH_TO_ELEMENT = {
    "Zi": "Water", "Chou": "Earth", "Yin": "Wood", "Mao": "Wood",
    "Chen": "Earth", "Si": "Fire", "Wu": "Fire", "Wei": "Earth",
    "Shen": "Metal", "You": "Metal", "Xu": "Earth", "Hai": "Water"
}

# Get the element of a given stem/branch
def get_element(stem_or_branch: str) -> str:
    return STEM_TO_ELEMENT.get(stem_or_branch) or BRANCH_TO_ELEMENT.get(stem_or_branch)

# Example simple mapping of favorable elements per Day Stem
DAY_STEM_FAVORABLE = {
    "Jia": ["Water", "Wood"],
    "Yi": ["Water", "Wood"],
    "Bing": ["Wood", "Fire"],
    "Ding": ["Wood", "Fire"],
    "Wu": ["Fire", "Earth"],
    "Ji": ["Fire", "Earth"],
    "Geng": ["Earth", "Metal"],
    "Xin": ["Earth", "Metal"],
    "Ren": ["Metal", "Water"],
    "Gui": ["Metal", "Water"]
}

# Determine which elements are favorable based on the user's Day Stem
def get_favorable_elements(day_stem: str):
    return DAY_STEM_FAVORABLE.get(day_stem, [])
