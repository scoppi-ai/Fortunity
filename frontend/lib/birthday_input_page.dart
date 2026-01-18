import 'package:flutter/material.dart';
import 'package:fortunity/screens/settings/settings_screen.dart';
import 'package:fortunity/screens/result/result_screen.dart';
import 'package:intl/intl.dart';
import 'dart:math' as math;
// Local calculation imports
import 'package:fortunity/services/bazi_calculator.dart';
import 'package:fortunity/services/officer_day_calculator.dart';
import 'package:fortunity/services/zodiac_service.dart';
import 'package:fortunity/services/biorhythm_calculator.dart';
import 'package:fortunity/services/daily_fortune_service.dart';
import 'package:fortunity/data/officer_day_details.dart';

class BirthdayInputPage extends StatefulWidget {
  const BirthdayInputPage({super.key});

  @override
  State<StatefulWidget> createState() => _BirthdayInputPageState();
}

class _BirthdayInputPageState extends State<BirthdayInputPage> with TickerProviderStateMixin {
  DateTime _selectedDate = DateTime.now();
  final String _timezone = 'UTC+8';
  late AnimationController _animationController;
  late AnimationController _swirlController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _scaleAnimation;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );
    
    _swirlController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeIn,
    ));
    
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 2 * math.pi,
    ).animate(CurvedAnimation(
      parent: _swirlController,
      curve: Curves.fastOutSlowIn,
    ));
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _swirlController,
      curve: Curves.easeInExpo,
    ));
    
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _swirlController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      helpText: 'SELECT YOUR BIRTHDAY',
      cancelText: 'CANCEL',
      confirmText: 'CONFIRM',
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.deepPurple,
              onPrimary: Colors.white,
              onSurface: Colors.deepPurple[900]!,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Colors.deepPurple,
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _getFortune() async {
    setState(() {
      _isLoading = true;
    });
    
    // Start the swirl animation
    _swirlController.forward();

    try {
      // Add a minimum delay to show the animation
      await Future.delayed(const Duration(milliseconds: 600));
      
      // Calculate all fortune data locally
      final DateTime currentDate = DateTime.now();
      
      // Use birth date with default time (noon) for better accuracy
      final DateTime birthDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        12, // Default to noon if time not provided
        0,  // 0 minutes
      );
      
      // 1. Calculate BaZi pillars
      final Map<String, dynamic> baziPillars = BaZiCalculator.getBaZiPillars(birthDateTime, timezoneOffset: 8);
      
      // Transform BaZi data to expected format
      final Map<String, dynamic> baziData = {
        'year_pillar': baziPillars['year'],
        'month_pillar': baziPillars['month'],
        'day_pillar': baziPillars['day'],
        'hour_pillar': {
          'stem': 'Not calculated',
          'branch': 'Not calculated',
          'element': ['Not calculated', 'Not calculated'],
        },
        'element_counts': BaZiCalculator.calculateElementCounts(baziPillars),
        'dominant_element': BaZiCalculator.getDominantElement(baziPillars),
        'lunar_date': baziPillars['lunar_date'],
      };
      
      // 2. Calculate Officer Day based on BIRTH DATE
      final Map<String, dynamic> officerDayResult = OfficerDayCalculator.getDayOfficerWithDate(_selectedDate);
      final String officerDayName = officerDayResult['officer'] ?? 'Unknown';
      
      // Get officer day details from officer_day_details.dart
      final OfficerDayDetails? officerDetails = officerDayDetails[officerDayName];
      
      // 3. Get Zodiac information
      final Map<String, dynamic> zodiacInfo = ZodiacService.getZodiacInfo(_selectedDate);
      
      // 4. Calculate Biorhythm
      final Map<String, double> biorhythm = BiorhythmCalculator.calculate(_selectedDate, currentDate);
      
      // 5. Generate Daily Fortune
      final Map<String, dynamic> dailyFortune = DailyFortuneService.generateDailyFortune(
        birthDate: _selectedDate,
        currentDate: currentDate,
        officerDay: officerDayName,
        dominantElement: baziData['dominant_element'] ?? 'Earth',
        chineseZodiac: zodiacInfo['chinese']['sign'] ?? 'Unknown',
        westernZodiac: zodiacInfo['western']['sign'] ?? 'Unknown',
      );
      
      // 6. Get favorable elements and lucky colors
      final String dominantElement = baziData['dominant_element'] ?? 'Earth';
      // Use BaZiCalculator's method with day stem
      final String? dayStem = baziData['day_pillar']?['stem'];
      final List<String> favorableElements = dayStem != null 
          ? BaZiCalculator.getFavorableElements(dayStem)
          : ['Earth', 'Metal']; // Default if no day stem
      
      final List<String> luckyColors = [];
      final Map<String, List<String>> elementColors = {
        'Wood': ['Green', 'Turquoise'],
        'Fire': ['Red', 'Purple'],
        'Earth': ['Yellow', 'Brown'],
        'Metal': ['White', 'Silver'],
        'Water': ['Black', 'Blue'],
      };
      
      for (String element in favorableElements) {
        luckyColors.addAll(elementColors[element] ?? []);
      }
      
      // Transform data to match the expected format for ResultScreen
      final transformedAdvice = {
        'pillars': {
          'year': baziData['year_pillar'],
          'month': baziData['month_pillar'],
          'day': baziData['day_pillar'],
          'hour': baziData['hour_pillar'],
          'full_pillars': baziData,
        },
        'elements': baziData['element_counts'],
        'dominant_element': baziData['dominant_element'],
        'recommendations': {
          'favourable': officerDetails?.auspicious.take(5).toList() ?? [],
          'unfavourable': officerDetails?.inauspicious.toList() ?? [],
        },
        'lucky_color': luckyColors.join(', '),
        'advice': dailyFortune['fortune_summary'] ?? 'Follow your intuition today.',
        'officer_of_day': {
          'name': officerDayName,
          'meaning': officerDetails?.meaning ?? 'No description available',
          'description': officerDetails?.meaning ?? 'No description available',
          'auspicious': officerDetails?.auspicious ?? [],
          'inauspicious': officerDetails?.inauspicious ?? [],
        },
        'lunar_info': {
          'lunar_date': baziPillars['lunar_date'] ?? 'Coming soon',
          'lunar_month': 'Coming soon',
          'lunar_year': 'Coming soon',
        },
        'chinese_zodiac': zodiacInfo['chinese'],
        'western_zodiac': zodiacInfo['western'],
        'full_pillars': baziData,
        'daily_fortune': dailyFortune,
        'biorhythm': biorhythm,
      };

      print('📊 Generated local fortune data successfully');
      print('🎯 Birth Officer Day: $officerDayName');

      if (!context.mounted) return;
      
      // Navigate to results screen
      await Navigator.push(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => ResultScreen(
            birthday: _selectedDate,
            advice: transformedAdvice,
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: const Duration(milliseconds: 200),
        ),
      );
      
      // Reset animation for next use
      _swirlController.reset();
      
    } catch (e) {
      _swirlController.reset();
      if (!context.mounted) return;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Oops!'),
          content: Text('Failed to calculate fortune. \n${e.toString()}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            )
          ],
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple[400]!,
              Colors.deepPurple[800]!,
              Colors.purple[900]!,
            ],
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  // Custom App Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 48), // Balance the layout
                        Text(
                          'Fortunity',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                blurRadius: 10.0,
                                color: Colors.black.withOpacity(0.3),
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SettingsScreen(),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.settings,
                            color: Colors.white,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Main Content
                  Expanded(
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Mystical Icon
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.3),
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.deepPurple.withOpacity(0.3),
                                    blurRadius: 20,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                              child: Icon(
                                Icons.auto_awesome,
                                size: 60,
                                color: Colors.white.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 40),
                            
                            // Title
                            Text(
                              'Discover Your Daily Energy',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 0.5,
                                shadows: [
                                  Shadow(
                                    blurRadius: 10.0,
                                    color: Colors.black.withOpacity(0.3),
                                    offset: const Offset(2, 2),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 12),
                            
                            // Subtitle
                            Text(
                              'Unlock insights from Eastern & Western astrology',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white.withOpacity(0.8),
                                letterSpacing: 0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 50),
                            
                            // Date Selection Card
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.95),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.2),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    'Enter Your Birthday',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.deepPurple[800],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  
                                  // Date Display Button
                                  InkWell(
                                    onTap: () => _selectDate(context),
                                    borderRadius: BorderRadius.circular(15),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 24,
                                        vertical: 16,
                                      ),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.deepPurple[300]!,
                                            Colors.deepPurple[400]!,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.deepPurple.withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Icon(
                                            Icons.calendar_today,
                                            color: Colors.white,
                                          ),
                                          const SizedBox(width: 12),
                                          Text(
                                            DateFormat('MMMM d, yyyy').format(_selectedDate),
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  
                                  const SizedBox(height: 16),
                                  Text(
                                    'Tap to change',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.grey[600],
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // Timezone Notice
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.2),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 16,
                                    color: Colors.white.withOpacity(0.8),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Beijing Time (UTC+8)',
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.8),
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            
                            const SizedBox(height: 40),
                            
                            // Get Fortune Button
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: _isLoading ? null : _getFortune,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.amber[600],
                                  foregroundColor: Colors.white,
                                  elevation: 8,
                                  shadowColor: Colors.amber.withOpacity(0.5),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.stars, size: 24),
                                    SizedBox(width: 12),
                                    Text(
                                      'REVEAL MY FORTUNE',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.2,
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
                  ),
                ],
              ),
              
              // Loading Overlay with Swirl Animation
              if (_isLoading)
                AnimatedBuilder(
                  animation: _swirlController,
                  builder: (context, child) {
                    return Container(
                      color: Colors.black.withOpacity(0.6),
                      child: Center(
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..rotateZ(_rotationAnimation.value)
                            ..scale(_scaleAnimation.value),
                          child: Container(
                            width: 150,
                            height: 150,
                            child: CustomPaint(
                              painter: SwirlPainter(
                                progress: _swirlController.value,
                              ),
                              child: Center(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.auto_awesome,
                                      size: 32,
                                      color: Colors.white.withOpacity(0.9),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'Reading the stars...',
                                      style: TextStyle(
                                        color: Colors.white.withOpacity(0.9),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// Custom painter for the swirl effect
class SwirlPainter extends CustomPainter {
  final double progress;
  final List<Offset> sparklePositions;
  
  SwirlPainter({required this.progress})
      : sparklePositions = _generateSparklePositions();
  
  static List<Offset> _generateSparklePositions() {
    final random = math.Random(42);
    final positions = <Offset>[];
    for (int i = 0; i < 8; i++) {
      final angle = random.nextDouble() * 2 * math.pi;
      final distance = random.nextDouble();
      positions.add(Offset(angle, distance));
    }
    return positions;
  }
  
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    // Draw multiple swirls
    for (int i = 0; i < 2; i++) {
      final paint = Paint()
        ..color = Colors.amber.withOpacity(0.6 - (i * 0.2))
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.0 - (i * 1.5);
      
      final path = Path();
      final startAngle = i * math.pi;
      
      for (double t = 0; t <= progress * 2 * math.pi; t += 0.15) {
        final r = (radius * 0.9) * (1 - t / (2 * math.pi));
        final x = center.dx + r * math.cos(t + startAngle);
        final y = center.dy + r * math.sin(t + startAngle);
        
        if (t == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      
      canvas.drawPath(path, paint);
    }
    
    // Draw sparkles
    for (int i = 0; i < sparklePositions.length; i++) {
      final sparkleProgress = (progress * 2 - i / sparklePositions.length).clamp(0.0, 1.0);
      if (sparkleProgress > 0) {
        final pos = sparklePositions[i];
        final angle = pos.dx;
        final distance = pos.dy * radius;
        final x = center.dx + distance * math.cos(angle) * sparkleProgress;
        final y = center.dy + distance * math.sin(angle) * sparkleProgress;
        
        final paint = Paint()
          ..color = Colors.white.withOpacity(sparkleProgress * 0.9);
        
        canvas.drawCircle(Offset(x, y), 1.5, paint);
      }
    }
  }
  
  @override
  bool shouldRepaint(SwirlPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}