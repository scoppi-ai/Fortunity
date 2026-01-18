from fastapi import FastAPI, HTTPException, Query
from datetime import datetime, timezone, timedelta, date, time
from lunar_python import Solar, Lunar
from bazi import get_bazi_pillars
from fastapi.middleware.cors import CORSMiddleware
from typing import Optional
from officer_day import get_day_officer, OFFICERS, get_day_officer_with_date
from chinese_zodiac import get_chinese_zodiac, get_chinese_zodiac_from_branch
from western_zodiac import get_western_zodiac
from daily_fortune import generate_daily_fortune
from officer_details import OFFICER_DAY_DETAILS

app = FastAPI(
    title="Fortunity API",
    description="Chinese Metaphysics Calculator for Western Clients",
    version="1.0",
    docs_url="/api-docs"
)

# Enable CORS for your Flutter app
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"]
)

# Officer details dictionary (you mentioned this is in officer_day.py, but if not, here it is)
OFFICER_DETAILS = OFFICER_DAY_DETAILS

@app.get("/")
async def root():
    return {"message": "Fortunity API is running", "status": "ok"}

@app.get("/health")
async def health_check():
    return {"status": "healthy", "timestamp": datetime.now().isoformat()}

@app.get("/api/fortune")
async def get_fortune(
    birth_date: str = Query(..., description="Birth date in YYYY-MM-DD format"),
    birth_time: str = Query("12:00", description="Birth time in HH:MM format"),
    timezone_offset: int = Query(0, description="Timezone offset in hours from UTC")
):
    """Get daily fortune based on birth date and current date"""
    try:
        # Parse birth date and time
        birth_datetime = datetime.strptime(f"{birth_date} {birth_time}", "%Y-%m-%d %H:%M")
        
        # Apply timezone offset to birth datetime
        birth_datetime_local = birth_datetime + timedelta(hours=timezone_offset)
        
        # Get officer day information for BIRTHDATE
        officer_date = birth_datetime_local.date()
        officer_result = get_day_officer_with_date(officer_date)
        officer_name = officer_result.get("officer", "Unknown")
        
        # Handle Jie Qi day - the officer_day.py now handles this automatically
        if officer_result.get("is_jieqi_day", False):
            # The officer is already set to the previous day's officer by officer_day.py
            officer_info = OFFICER_DETAILS.get(officer_name, {
                "meaning": "節氣日 - Solar term day, following previous day's officer",
                "auspicious": ["Follow previous day's guidance"],
                "inauspicious": ["Major new beginnings"]
            })
        else:
            officer_info = OFFICER_DETAILS.get(officer_name, {
                "meaning": "Unknown officer day",
                "auspicious": [],
                "inauspicious": []
            })
        
        # Get Bazi pillars
        pillars = get_bazi_pillars(birth_datetime, timezone_offset=timezone_offset)
        
        # Get Chinese zodiac information
        chinese_zodiac_info = get_chinese_zodiac(birth_datetime)
        
        # Ensure year pillar exists
        if 'year' not in pillars:
            pillars['year'] = {}
            
        # Add zodiac to pillars
        pillars['year']['zodiac'] = chinese_zodiac_info['sign']
        
        # Calculate element strengths - FIXED VERSION
        elements = {"Wood": 0, "Fire": 0, "Earth": 0, "Metal": 0, "Water": 0}
        
        print(f"[DEBUG] Starting element calculation")
        print(f"[DEBUG] Pillars structure: {pillars}")
        
        for pillar_name in ["year", "month", "day", "hour"]:
            if pillar_name in pillars and pillars[pillar_name]:
                pillar_data = pillars[pillar_name]
                print(f"[DEBUG] {pillar_name} pillar: {pillar_data}")
                
                # Check both 'element' and 'elements' keys
                pillar_elements = pillar_data.get("element", pillar_data.get("elements", []))
                
                # If it's a string, convert to list
                if isinstance(pillar_elements, str):
                    pillar_elements = [pillar_elements]
                elif not isinstance(pillar_elements, list):
                    pillar_elements = []
                
                print(f"[DEBUG] {pillar_name} elements: {pillar_elements}")
                
                # Count each element
                for elem in pillar_elements:
                    if elem in elements:
                        elements[elem] += 1
                        print(f"[DEBUG] Added 1 to {elem}, total now: {elements[elem]}")
        
        print(f"[DEBUG] Final element counts: {elements}")
        
        # Get dominant element
        dominant_element = max(elements, key=elements.get) if any(elements.values()) else "Wood"
        
        # If all elements are 0, use day master element
        if all(v == 0 for v in elements.values()):
            print("[DEBUG] All elements are 0, using day master element")
            day_stem = pillars.get("day", {}).get("stem", "")
            stem_to_element = {
                "Jia": "Wood", "Yi": "Wood",
                "Bing": "Fire", "Ding": "Fire",
                "Wu": "Earth", "Ji": "Earth",
                "Geng": "Metal", "Xin": "Metal",
                "Ren": "Water", "Gui": "Water"
            }
            dominant_element = stem_to_element.get(day_stem, "Wood")
            elements[dominant_element] = 1
            print(f"[DEBUG] Set dominant element {dominant_element} based on day stem {day_stem}")
        
        print(f"[DEBUG] Dominant element: {dominant_element}")
        
        return {
            "status": "success",
            "data": {
                "birth_info": {
                    "date": birth_date,
                    "time": birth_time,
                    "timezone_offset": timezone_offset
                },
                "current_date": datetime.now().date().isoformat(),
                "birth_date_used": officer_date.isoformat(),
                "lunar_info": {
                    "date": officer_result.get("lunar_date", ""),
                    "month_branch": officer_result.get("month_branch", ""),
                    "day_branch": officer_result.get("day_branch", "")
                },
                "officer_day": {
                    "name": officer_name,
                    "chinese_name": f"{officer_name}日",
                    "meaning": officer_info.get("meaning", ""),
                    "auspicious": officer_info.get("auspicious", []),
                    "inauspicious": officer_info.get("inauspicious", []),
                    "is_jieqi": officer_result.get("is_jieqi_day", False)
                },
                "bazi_pillars": pillars,
                "elements": elements,
                "dominant_element": dominant_element,
                "chinese_zodiac": chinese_zodiac_info,
                "debug_info": {
                    "officer_calculation": officer_result
                }
            }
        }
    except Exception as e:
        raise HTTPException(status_code=400, detail=str(e))

@app.get("/daily-advice")
async def daily_advice(
    birthdate: str = Query(..., description="Birthday in YYYY-MM-DD format"),
    timezone_offset_minutes: int = Query(0, description="Timezone offset in minutes (e.g. 480 for UTC+8)")
):
    print("🎯 /daily-advice endpoint called")
    print(f"[DEBUG] Parameters: birthdate={birthdate}, timezone_offset={timezone_offset_minutes}")

    try:
        now_utc = datetime.now(timezone.utc)
        local_now = now_utc + timedelta(minutes=timezone_offset_minutes)
        current_date = local_now.date()

        # Parse birthdate safely
        try:
            birth_parsed = datetime.fromisoformat(birthdate)
        except ValueError:
            print(f"[ERROR] Invalid birthdate format: {birthdate}")
            return {"error": "Invalid birthdate format. Use YYYY-MM-DD."}

        if isinstance(birth_parsed, date) and not isinstance(birth_parsed, datetime):
            birth_datetime = datetime.combine(birth_parsed, time(hour=12))
        else:
            birth_datetime = birth_parsed

        birth_datetime_local = birth_datetime + timedelta(minutes=timezone_offset_minutes)

        print(f"[DEBUG] Parsed birth_datetime_local: {birth_datetime_local}")

        try:
            # Get officer day information for BIRTHDATE (not current date)
            officer_date = birth_datetime_local.date()
            officer_result = get_day_officer_with_date(officer_date)
            officer_name = officer_result.get("officer", "Unknown")
            
            print(f"[DEBUG] Officer calculation completed: {officer_name}")
        except Exception as e:
            print(f"[ERROR] Officer calculation failed: {e}")
            import traceback
            traceback.print_exc()
            officer_result = {"officer": "Unknown", "error": str(e)}
            officer_name = "Unknown"
        
        # Handle Jie Qi day - the officer_day.py now handles this automatically
        if officer_result.get("is_jieqi_day", False):
            # The officer is already set to the previous day's officer by officer_day.py
            officer_info = OFFICER_DETAILS.get(officer_name, {
                "meaning": "節氣日 - Solar term day, following previous day's officer",
                "auspicious": ["Follow previous day's guidance"],
                "inauspicious": ["Major new beginnings"]
            })
        else:
            officer_info = OFFICER_DETAILS.get(officer_name, {
                "meaning": "Unknown officer day",
                "auspicious": [],
                "inauspicious": []
            })

        try:
            # Get Bazi pillars
            pillars = get_bazi_pillars(birth_datetime_local, timezone_offset=timezone_offset_minutes // 60)
            print(f"[DEBUG] Bazi pillars calculated successfully")
            print(f"[DEBUG] Pillars structure: {pillars}")
        except Exception as e:
            print(f"[ERROR] Bazi calculation failed: {e}")
            import traceback
            traceback.print_exc()
            pillars = {}

        try:
            # Get Chinese zodiac information
            chinese_zodiac_info = get_chinese_zodiac(birth_datetime_local)
            
            print(f"[DEBUG] Chinese zodiac info: {chinese_zodiac_info}")
            
            # Ensure year pillar exists
            if 'year' not in pillars:
                pillars['year'] = {}
                print(f"[DEBUG] Created empty year pillar")
                
            # Add zodiac to pillars
            pillars['year']['zodiac'] = chinese_zodiac_info['sign']
            print(f"[DEBUG] Added zodiac to pillars: {pillars['year']['zodiac']}")
        except Exception as e:
            print(f"[ERROR] Chinese zodiac calculation failed: {e}")
            import traceback
            traceback.print_exc()
            chinese_zodiac_info = {"sign": "Unknown"}
            
        try:
            # Get Western zodiac information
            western_zodiac_info = get_western_zodiac(birth_datetime_local)
            print(f"[DEBUG] Western zodiac info: {western_zodiac_info}")
        except Exception as e:
            print(f"[ERROR] Western zodiac calculation failed: {e}")
            import traceback
            traceback.print_exc()
            western_zodiac_info = {"sign": "Unknown"}

        # Element strengths - FIXED VERSION
        def compute_element_strengths(pillars: dict):
            strengths = {"Wood": 0, "Fire": 0, "Earth": 0, "Metal": 0, "Water": 0}
            
            print(f"[DEBUG] Computing element strengths from pillars")
            
            for pillar_name in ["year", "month", "day", "hour"]:
                if pillar_name in pillars and pillars[pillar_name]:
                    pillar_data = pillars[pillar_name]
                    print(f"[DEBUG] {pillar_name} pillar data: {pillar_data}")
                    
                    # Check both 'element' and 'elements' keys
                    pillar_elements = pillar_data.get("element", pillar_data.get("elements", []))
                    
                    # If it's a string, convert to list
                    if isinstance(pillar_elements, str):
                        pillar_elements = [pillar_elements]
                    elif not isinstance(pillar_elements, list):
                        pillar_elements = []
                    
                    print(f"[DEBUG] {pillar_name} elements: {pillar_elements}")
                    
                    # Count each element
                    for elem in pillar_elements:
                        if elem in strengths:
                            strengths[elem] += 1
                            print(f"[DEBUG] Added 1 to {elem}, total now: {strengths[elem]}")
            
            return strengths

        elements = compute_element_strengths(pillars)
        print(f"[DEBUG] Final element counts: {elements}")
        
        # Get dominant element
        dominant = max(elements, key=elements.get) if any(elements.values()) else "Wood"
        
        # If all elements are 0, use day master element
        if all(v == 0 for v in elements.values()):
            print("[DEBUG] All elements are 0, using day master element")
            day_stem = pillars.get("day", {}).get("stem", "")
            stem_to_element = {
                "Jia": "Wood", "Yi": "Wood",
                "Bing": "Fire", "Ding": "Fire",
                "Wu": "Earth", "Ji": "Earth",
                "Geng": "Metal", "Xin": "Metal",
                "Ren": "Water", "Gui": "Water"
            }
            dominant = stem_to_element.get(day_stem, "Wood")
            elements[dominant] = 1
            print(f"[DEBUG] Set dominant element {dominant} based on day stem {day_stem}")
        
        weakest = min(elements, key=elements.get) if elements else "Unknown"
        print(f"[DEBUG] Dominant element: {dominant}, Weakest: {weakest}")

        # Use the actual dominant element for advice
        advice_map = {
            "Wood": ("Today is a good day for growth and learning.", "#4CAF50"),
            "Fire": ("Take initiative and be bold.", "#F44336"),
            "Earth": ("Stability and planning are favored.", "#795548"),
            "Metal": ("Be disciplined and structured.", "#9E9E9E"),
            "Water": ("Go with the flow, stay adaptable.", "#2196F3"),
        }
        advice, color = advice_map.get(dominant, ("Follow your intuition today.", "#9C27B0"))

        recommendations = [
            f"Focus on {dominant} activities today.",
            f"Avoid overexerting your {weakest} energy."
        ]

        # Generate comprehensive daily fortune
        try:
            daily_fortune = generate_daily_fortune(
                birth_date=birth_datetime_local,
                current_date=datetime.now(),
                officer_day=officer_name,
                dominant_element=dominant,  # Use the calculated dominant element
                chinese_zodiac=chinese_zodiac_info.get('sign', 'Dragon'),
                western_zodiac=western_zodiac_info.get('sign', 'Aries')
            )
            print(f"[DEBUG] Daily fortune generated successfully with dominant element: {dominant}")
        except Exception as e:
            print(f"[ERROR] Daily fortune generation failed: {e}")
            import traceback
            traceback.print_exc()
            daily_fortune = {}
        
        response = {
            "pillars": pillars,
            "elements": elements,
            "recommendations": recommendations,
            "advice": advice,
            "lucky_color": color,
            "officer_day": {
                "name": f"{officer_name} Day",
                "meaning": officer_info.get("meaning", ""),
                "auspicious": officer_info.get("auspicious", []),
                "inauspicious": officer_info.get("inauspicious", [])
            },
            "lunar_info": {
                "month_branch": officer_result.get("month_branch", ""),
                "day_branch": officer_result.get("day_branch", ""),
                "lunar_date": officer_result.get("lunar_date", "")
            },
            "chinese_zodiac": chinese_zodiac_info,
            "western_zodiac": western_zodiac_info,
            "daily_fortune": daily_fortune
        }
        
        print(f"[DEBUG] Sending response with dominant element: {dominant}")
        return response

    except Exception as e:
        import traceback
        print("[ERROR]", traceback.format_exc())
        return {"error": f"Internal error: {str(e)}"}

@app.get("/test-officers")
async def test_officers():
    """Test endpoint to check officer calculations for multiple dates"""
    from datetime import timedelta
    
    results = []
    base_date = datetime.now().date()
    
    for i in range(-3, 4):  # Test 7 days: 3 before, today, 3 after
        test_date = base_date + timedelta(days=i)
        officer_result = get_day_officer_with_date(test_date)
        results.append({
            "date": test_date.isoformat(),
            "officer": officer_result.get("officer", "Unknown"),
            "month_branch": officer_result.get("month_branch", ""),
            "day_branch": officer_result.get("day_branch", ""),
            "is_jieqi": officer_result.get("is_jieqi_day", False)
        })
    
    return {"results": results, "today": base_date.isoformat()}