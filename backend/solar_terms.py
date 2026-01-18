from datetime import datetime, timedelta
from zhdate import ZhDate
from constants import TIANGAN, DIZHI, ZODIAC


# 更精确的节气分界（按公历日期估算）
MONTH_TRANSITIONS = {
    1: ("小寒", 5),    # 1月5日左右小寒→丑月
    2: ("立春", 4),    # 2月4日左右立春→寅月
    3: ("惊蛰", 5),    
    4: ("清明", 5),
    5: ("立夏", 5),
    6: ("芒种", 6),
    7: ("小暑", 7),
    8: ("立秋", 8),
    9: ("白露", 8),
    10: ("寒露", 8),
    11: ("立冬", 7),
    12: ("大雪", 7)
}

def get_month_branch(date: datetime) -> str:
    """精确的节气月分支判断"""
    month = date.month
    day = date.day
    
    # 获取当月节气分界
    term_name, cutoff_day = MONTH_TRANSITIONS.get(month, ("", 0))
    
    if day >= cutoff_day:
        return DIZHI[month % 12]  # 当月地支
    else:
        return DIZHI[(month - 1) % 12]  # 上月地支