# constants.py
TIANGAN = ['Jia', 'Yi', 'Bing', 'Ding', 'Wu', 'Ji', 'Geng', 'Xin', 'Ren', 'Gui']
DIZHI = ['Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai']
ZODIAC = ["Rat", "Ox", "Tiger", "Rabbit", "Dragon", "Snake", "Horse", "Goat", "Monkey", "Rooster", "Dog", "Pig"]


favorable_element_map = {
    'Jia': ['Water', 'Wood'],
    'Yi': ['Water', 'Wood'],
    'Bing': ['Wood', 'Fire'],
    'Ding': ['Wood', 'Fire'],
    'Wu': ['Fire', 'Earth'],
    'Ji': ['Fire', 'Earth'],
    'Geng': ['Earth', 'Metal'],
    'Xin': ['Earth', 'Metal'],
    'Ren': ['Metal', 'Water'],
    'Gui': ['Metal', 'Water']
}

element_from_stem_branch = {
    'Jia': 'Wood', 'Yi': 'Wood',
    'Bing': 'Fire', 'Ding': 'Fire',
    'Wu': 'Earth', 'Ji': 'Earth',
    'Geng': 'Metal', 'Xin': 'Metal',
    'Ren': 'Water', 'Gui': 'Water',
    'Zi': 'Water', 'Chou': 'Earth',
    'Yin': 'Wood', 'Mao': 'Wood',
    'Chen': 'Earth', 'Si': 'Fire',
    'Wu': 'Fire', 'Wei': 'Earth',
    'Shen': 'Metal', 'You': 'Metal',
    'Xu': 'Earth', 'Hai': 'Water'
}

def get_favorable_elements(day_stem):
    return favorable_element_map.get(day_stem, [])

def get_element(name):  # name = stem or branch
    return element_from_stem_branch.get(name)
