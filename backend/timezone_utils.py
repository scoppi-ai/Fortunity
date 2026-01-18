from datetime import datetime, date, time, timedelta
from pytz import timezone, all_timezones
import pytz
from timezonefinder import TimezoneFinder

BEIJING_TZ = timezone('Asia/Shanghai')
tf = TimezoneFinder()

def convert_to_beijing_time(user_time: datetime, user_tz=None, lat=None, lng=None, timezone_offset=None) -> datetime:
    """Convert any user time to Beijing time."""

    print(f"[DEBUG] Raw user_time: {user_time} ({type(user_time)}), user_tz: {user_tz}, offset: {timezone_offset}")

    # 🔒 Step 1: Make sure it's a datetime
    if isinstance(user_time, date) and not isinstance(user_time, datetime):
        user_time = datetime.combine(user_time, time(hour=12))

    # 🔒 Step 2: Handle string timezone
    if isinstance(user_tz, str):
        user_tz = timezone(user_tz) if user_tz in all_timezones else None

    # 🔒 Step 3: Handle manual offset (e.g. from Flutter)
    if user_tz is None and timezone_offset is not None:
        try:
            offset_minutes = int(timezone_offset)
            # Convert to UTC
            user_time_utc = user_time - timedelta(minutes=offset_minutes)
            # Convert to Beijing
            beijing_time = user_time_utc + timedelta(hours=8)
            # Attach tzinfo explicitly
            return BEIJING_TZ.localize(beijing_time.replace(tzinfo=None))
        except Exception as e:
            raise ValueError(f"Invalid timezone_offset: {timezone_offset}. Error: {e}")

    # 🔒 Step 4: If still no tzinfo, assume it's local and try to attach one
    if user_time.tzinfo is None:
        if user_tz:
            user_time = user_tz.localize(user_time)
        else:
            user_time = pytz.UTC.localize(user_time)  # fallback: assume UTC

    # 🔒 Step 5: Finally convert to Beijing Time
    return user_time.astimezone(BEIJING_TZ)