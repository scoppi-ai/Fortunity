// lib/data/bazi_constants.dart

class BaZiConstants {
  static const List<String> tianGan = [
    'Jia', 'Yi', 'Bing', 'Ding', 'Wu', 
    'Ji', 'Geng', 'Xin', 'Ren', 'Gui'
  ];
  
  static const List<String> diZhi = [
    'Zi', 'Chou', 'Yin', 'Mao', 'Chen', 'Si', 
    'Wu', 'Wei', 'Shen', 'You', 'Xu', 'Hai'
  ];
  
  static const List<String> zodiac = [
    'Rat', 'Ox', 'Tiger', 'Rabbit', 'Dragon', 'Snake', 
    'Horse', 'Goat', 'Monkey', 'Rooster', 'Dog', 'Pig'
  ];
  
  static const Map<String, List<String>> favorableElementMap = {
    'Jia': ['Water', 'Wood'],
    'Yi': ['Water', 'Wood'],
    'Bing': ['Wood', 'Fire'],
    'Ding': ['Wood', 'Fire'],
    'Wu': ['Fire', 'Earth'],
    'Ji': ['Fire', 'Earth'],
    'Geng': ['Earth', 'Metal'],
    'Xin': ['Earth', 'Metal'],
    'Ren': ['Metal', 'Water'],
    'Gui': ['Metal', 'Water'],
  };
  
  static const Map<String, String> stemElements = {
    'Jia': 'Wood', 'Yi': 'Wood',
    'Bing': 'Fire', 'Ding': 'Fire',
    'Wu': 'Earth', 'Ji': 'Earth',
    'Geng': 'Metal', 'Xin': 'Metal',
    'Ren': 'Water', 'Gui': 'Water',
  };
  
  static const Map<String, String> branchElements = {
    'Zi': 'Water', 'Chou': 'Earth',
    'Yin': 'Wood', 'Mao': 'Wood',
    'Chen': 'Earth', 'Si': 'Fire',
    'Wu': 'Fire', 'Wei': 'Earth',
    'Shen': 'Metal', 'You': 'Metal',
    'Xu': 'Earth', 'Hai': 'Water',
  };
  
  static List<String> getFavorableElements(String dayStem) {
    return favorableElementMap[dayStem] ?? [];
  }
  
  static String? getElement(String name) {
    // Check if it's a stem first, then branch
    return stemElements[name] ?? branchElements[name];
  }
}