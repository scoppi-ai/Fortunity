import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fortunity/screens/result/widgets/date_display_section.dart';
import 'package:fortunity/screens/result/widgets/officer_day_section.dart';
import 'package:fortunity/screens/result/widgets/chinese_zodiac_section.dart';
import 'package:fortunity/screens/result/widgets/western_zodiac_section.dart';
import 'package:fortunity/screens/result/widgets/daily_fortune_section.dart';
import 'package:fortunity/screens/result/widgets/element_balance_section.dart';

class ResultScreen extends StatefulWidget {
  final DateTime birthday;
  final Map<String, dynamic> advice;

  const ResultScreen({
    super.key,
    required this.birthday,
    required this.advice,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  @override
  void initState() {
    super.initState();
    // Comprehensive debug logging
    print("========== RESULT SCREEN DEBUG ==========");
    print("Full advice data keys: ${widget.advice.keys.toList()}");
    print("Birthday: ${widget.birthday}");
    
    // Check each major data component
    print("\n--- Officer Day ---");
    print("officer_day: ${widget.advice['officer_day']}");
    print("officer_of_day: ${widget.advice['officer_of_day']}");
    
    print("\n--- Zodiac Data ---");
    print("chinese_zodiac: ${widget.advice['chinese_zodiac']}");
    print("western_zodiac: ${widget.advice['western_zodiac']}");
    
    print("\n--- Daily Fortune ---");
    print("daily_fortune exists: ${widget.advice.containsKey('daily_fortune')}");
    print("daily_fortune type: ${widget.advice['daily_fortune'].runtimeType}");
    print("daily_fortune: ${widget.advice['daily_fortune']}");
    
    print("\n--- Other Data ---");
    print("pillars: ${widget.advice['pillars']}");
    print("recommendations: ${widget.advice['recommendations']}");
    print("elements: ${widget.advice['elements']}");
    print("========================================");
  }

  @override
  Widget build(BuildContext context) {
    // Extract all data with detailed null checking
    final officerDay = widget.advice['officer_day'] ?? widget.advice['officer_of_day'] ?? {};
    final chineseZodiac = widget.advice['chinese_zodiac'] ?? {};
    final westernZodiac = widget.advice['western_zodiac'] ?? {};
    final pillars = widget.advice['pillars'] ?? {};
    final fullPillars = widget.advice['full_pillars'] ?? pillars;
    final lunarInfo = widget.advice['lunar_info'] ?? {};
    final elements = widget.advice['elements'] ?? {};
    final recommendations = widget.advice['recommendations'] ?? {};
    final advice = widget.advice['advice'] ?? 'Follow your intuition today.';
    final luckyColor = widget.advice['lucky_color'] ?? '#4CAF50';
    
    // Extract daily fortune - check if it exists and is not null
    final dailyFortuneRaw = widget.advice['daily_fortune'];
    final Map<String, dynamic> dailyFortune = 
        (dailyFortuneRaw != null && dailyFortuneRaw is Map<String, dynamic>) 
        ? dailyFortuneRaw 
        : <String, dynamic>{};
    
    print("Extracted dailyFortune isEmpty: ${dailyFortune.isEmpty}");
    print("Extracted dailyFortune keys: ${dailyFortune.keys.toList()}");
    
    // Extract recommendations lists
    final favourableList = (recommendations['favourable'] as List<dynamic>?) ?? [];
    final unfavourableList = (recommendations['unfavourable'] as List<dynamic>?) ?? [];
    
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.deepPurple[400]!,
              Colors.deepPurple[50]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Custom App Bar
              _buildAppBar(context),
              
              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      // Date Display Section
                      DateDisplaySection(
                        birthday: widget.birthday,
                        lunarInfo: lunarInfo,
                      ),
                      
                      // Content Cards
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            // Officer Day Card
                            OfficerDaySection(
                              officerDay: officerDay,
                            ),
                            const SizedBox(height: 16),
                            
                            // Zodiac Cards Row
                            Row(
                              children: [
                                Expanded(
                                  child: ChineseZodiacSection(
                                    pillars: fullPillars,
                                    zodiacInfo: chineseZodiac,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: WesternZodiacSection(
                                    birthday: widget.birthday,
                                    zodiacInfo: westernZodiac,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            
                            // Always show DailyFortuneSection, let it handle empty data
                            DailyFortuneSection(
                              luckyColor: luckyColor,
                              advice: advice,
                              favourable: favourableList,
                              unfavourable: unfavourableList,
                              dailyFortune: dailyFortune,
                            ),
                            const SizedBox(height: 16),
                            
                            // Element Balance
                            ElementBalanceSection(
                              elements: elements,
                            ),
                            
                            // Debug Info Card (temporary for debugging)
                            if (dailyFortune.isEmpty) ...[
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.red[50],
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.red[200]!),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Debug: Daily Fortune Data Missing',
                                      style: TextStyle(
                                        color: Colors.red[800],
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Keys in advice: ${widget.advice.keys.join(', ')}',
                                      style: TextStyle(
                                        color: Colors.red[700],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildAppBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          const Expanded(
            child: Text(
              'Your Fortune Reading',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: _shareResult,
          ),
        ],
      ),
    );
  }

  Future<void> _shareResult() async {
    try {
      final officer = widget.advice['officer_day'] ?? widget.advice['officer_of_day'] ?? {};
      final dailyFortune = widget.advice['daily_fortune'] ?? {};
      final fortuneSummary = dailyFortune['fortune_summary'] ?? widget.advice['advice'] ?? '';
      final stars = dailyFortune['overall_fortune'] ?? 0;
      
      final textToShare = '''
Your Fortune Reading - ${widget.birthday.toString().split(' ')[0]}

Fortune Rating: ${'⭐' * stars}
Officer of the Day: ${officer['name'] ?? 'Unknown'}
${officer['meaning'] ?? ''}

Today's Fortune: $fortuneSummary

Generated by Fortunity App
''';
      await Clipboard.setData(ClipboardData(text: textToShare));
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Copied to clipboard!'),
          backgroundColor: Colors.green[600],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to share: $e'),
          backgroundColor: Colors.red[600],
        ),
      );
    }
  }
}