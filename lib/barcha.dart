import 'package:flutter/material.dart';

void main() {
  runApp(QuizProApp());
}

class QuizProApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuizPro',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: Color(0xFFF5F5F5),
        fontFamily: 'Poppins',
      ),
      home: SplashScreen(),
    );
  }
}

// --- 1. SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OnboardingScreen()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green.shade300, Colors.green.shade700],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.quiz, size: 80, color: Colors.white),
              ),
              SizedBox(height: 20),
              Text(
                "QuizPro",
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                  shadows: [
                    Shadow(
                      blurRadius: 10,
                      color: Colors.black26,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Bilimingizni sinang",
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 2. ONBOARDING (INTRO) ---
class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange.shade100, Colors.orange.shade300],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 220,
                width: 220,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(Icons.emoji_events, size: 120, color: Colors.white),
                ),
              ),
              SizedBox(height: 50),
              Text(
                "Bilimingizni sinang!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(blurRadius: 5, color: Colors.black26)],
                ),
              ),
              SizedBox(height: 15),
              Text(
                "Har kuni yangi bilimlar oling va natijalaringizni kuzatib boring.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white70),
              ),
              SizedBox(height: 60),
              ElevatedButton(
                onPressed: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.orange.shade700,
                  minimumSize: Size(double.infinity, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  "Boshlaymiz",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 3. HOME SCREEN ---
class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "O'zbekiston tarixi", "icon": Icons.account_balance, "color": Colors.blue, "bgColor": Colors.blue.shade50},
    {"name": "Matematika", "icon": Icons.calculate, "color": Colors.purple, "bgColor": Colors.purple.shade50},
    {"name": "Biologiya", "icon": Icons.biotech, "color": Colors.green, "bgColor": Colors.green.shade50},
    {"name": "Dasturlash", "icon": Icons.code, "color": Colors.orange, "bgColor": Colors.orange.shade50},
    {"name": "Adabiyot", "icon": Icons.menu_book, "color": Colors.red, "bgColor": Colors.red.shade50},
    {"name": "Fizika", "icon": Icons.science, "color": Colors.teal, "bgColor": Colors.teal.shade50},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF0F2F5),
      appBar: AppBar(
        title: Text(
          "Kategoriyalar",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 2,
        centerTitle: true,
        leading: Icon(Icons.menu, color: Colors.black87),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications_none, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.1,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ActiveQuizScreen(category: categories[index]['name']),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: categories[index]['bgColor'],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
                border: Border.all(color: Colors.white.withOpacity(0.5), width: 2),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: categories[index]['color'].withOpacity(0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      categories[index]['icon'],
                      size: 40,
                      color: categories[index]['color'],
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    categories[index]['name'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: categories[index]['color'],
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "${index + 2} ta test",
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- 4. ACTIVE QUIZ SCREEN ---
class ActiveQuizScreen extends StatefulWidget {
  final String category;

  ActiveQuizScreen({required this.category});

  @override
  _ActiveQuizScreenState createState() => _ActiveQuizScreenState();
}

class _ActiveQuizScreenState extends State<ActiveQuizScreen> {
  int currentQuestionIndex = 0;
  int selectedOption = -1;
  int score = 0;
  int secondsRemaining = 300; // 5 daqiqa
  bool quizCompleted = false;

  final List<Map<String, dynamic>> allQuestions = [
    // O'zbekiston tarixi
    {
      "category": "O'zbekiston tarixi",
      "q": "Amir Temur qachon tug'ilgan?",
      "options": ["1336", "1337", "1335", "1338"],
      "correct": 0
    },
    {
      "category": "O'zbekiston tarixi",
      "q": "Samarqanddagi Registon maydonida nechta madrasa bor?",
      "options": ["2", "3", "4", "1"],
      "correct": 1
    },
    {
      "category": "O'zbekiston tarixi",
      "q": "Mirzo Ulug'bek kimning nabirasi?",
      "options": ["Amir Temur", "Jaloliddin Manguberdi", "Alisher Navoiy", "Bobur"],
      "correct": 0
    },

    // Matematika
    {
      "category": "Matematika",
      "q": "5! (faktorial) nechaga teng?",
      "options": ["120", "60", "24", "100"],
      "correct": 0
    },
    {
      "category": "Matematika",
      "q": "Kvadratning tomoni 5 sm bo'lsa, uning perimetri?",
      "options": ["20 sm", "25 sm", "15 sm", "30 sm"],
      "correct": 0
    },
    {
      "category": "Matematika",
      "q": "√64 nechaga teng?",
      "options": ["6", "7", "8", "9"],
      "correct": 2
    },

    // Biologiya
    {
      "category": "Biologiya",
      "q": "Inson yuragi necha kamerali?",
      "options": ["2", "3", "4", "5"],
      "correct": 2
    },
    {
      "category": "Biologiya",
      "q": "Fotosintez jarayonida qanday gaz ajraladi?",
      "options": ["Kislorod", "Karbonat angidrid", "Azot", "Vodorod"],
      "correct": 0
    },

    // Dasturlash
    {
      "category": "Dasturlash",
      "q": "Flutter qaysi dasturlash tilida yozilgan?",
      "options": ["Dart", "Java", "Kotlin", "C++"],
      "correct": 0
    },
    {
      "category": "Dasturlash",
      "q": "'Hello World' ni chop etish uchun qaysi funksiya ishlatiladi?",
      "options": ["print()", "echo()", "console.log()", "System.out.println()"],
      "correct": 0
    },
  ];

  late List<Map<String, dynamic>> questions;

  @override
  void initState() {
    super.initState();
    // Tanlangan kategoriyaga oid savollarni filtrlash
    questions = allQuestions.where((q) => q['category'] == widget.category).toList();

    // Vaqtni boshlash
    startTimer();
  }

  void startTimer() {
    Future.delayed(Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          if (secondsRemaining > 0 && !quizCompleted) {
            secondsRemaining--;
            startTimer();
          } else if (secondsRemaining == 0 && !quizCompleted) {
            // Vaqt tugadi
            showTimeOutDialog();
          }
        });
      }
    });
  }

  void showTimeOutDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text("Vaqt tugadi!"),
        content: Text("Berilgan vaqt ichida testni yakunlay olmadingiz."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => ResultScreen(
                    score: score,
                    totalQuestions: questions.length,
                  ),
                ),
              );
            },
            child: Text("Natijani ko'rish"),
          ),
        ],
      ),
    );
  }

  void nextQuestion() {
    if (selectedOption != -1) {
      // To'g'ri javobni tekshirish
      if (selectedOption == questions[currentQuestionIndex]['correct']) {
        score++;
      }

      if (currentQuestionIndex < questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
          selectedOption = -1;
        });
      } else {
        // Quiz tugadi
        setState(() {
          quizCompleted = true;
        });
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              score: score,
              totalQuestions: questions.length,
            ),
          ),
        );
      }
    } else {
      // Javob tanlanmagan
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Iltimos, javobni tanlang!"),
          backgroundColor: Colors.orange,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    double progress = (currentQuestionIndex + 1) / questions.length;

    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(
          widget.category,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 2,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: secondsRemaining < 60 ? Colors.red.shade50 : Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: secondsRemaining < 60 ? Colors.red : Colors.green,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.timer,
                  size: 18,
                  color: secondsRemaining < 60 ? Colors.red : Colors.green,
                ),
                SizedBox(width: 5),
                Text(
                  formatTime(secondsRemaining),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: secondsRemaining < 60 ? Colors.red : Colors.green,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Color(0xFFF5F7FA)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // Progress bar
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Text(
                      "Savol ${currentQuestionIndex + 1}/${questions.length}",
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 8,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.green),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              // Savol
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                  border: Border.all(color: Colors.green.shade100, width: 1),
                ),
                child: Text(
                  questions[currentQuestionIndex]['q'],
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              SizedBox(height: 25),

              // Javob variantlari
              Expanded(
                child: ListView.builder(
                  itemCount: 4,
                  itemBuilder: (context, index) {
                    bool isSelected = selectedOption == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedOption = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.symmetric(vertical: 8),
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: isSelected
                              ? LinearGradient(
                            colors: [Colors.green.shade400, Colors.green.shade600],
                          )
                              : LinearGradient(
                            colors: [Colors.white, Colors.grey.shade50],
                          ),
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected
                                  ? Colors.green.withOpacity(0.3)
                                  : Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: Offset(0, 3),
                            ),
                          ],
                          border: Border.all(
                            color: isSelected ? Colors.green.shade700 : Colors.grey.shade300,
                            width: isSelected ? 2 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 30,
                              height: 30,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected ? Colors.white : Colors.grey.shade200,
                                border: Border.all(
                                  color: isSelected ? Colors.white : Colors.grey.shade400,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  String.fromCharCode(65 + index), // A, B, C, D
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? Colors.green : Colors.grey.shade700,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 15),
                            Expanded(
                              child: Text(
                                questions[currentQuestionIndex]['options'][index],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                  color: isSelected ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                            if (isSelected)
                              Icon(Icons.check_circle, color: Colors.white, size: 24),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Keyingi savol tugmasi
              Container(
                width: double.infinity,
                margin: EdgeInsets.only(top: 10),
                child: ElevatedButton(
                  onPressed: nextQuestion,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600,
                    minimumSize: Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3,
                  ),
                  child: Text(
                    currentQuestionIndex == questions.length - 1
                        ? "Testni yakunlash"
                        : "Keyingi savol",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- 5. RESULT SCREEN ---
class ResultScreen extends StatelessWidget {
  final int score;
  final int totalQuestions;

  ResultScreen({required this.score, required this.totalQuestions});

  double get percentage => score / totalQuestions;

  Color get resultColor {
    if (percentage >= 0.8) return Colors.green;
    if (percentage >= 0.6) return Colors.orange;
    return Colors.red;
  }

  String get resultMessage {
    if (percentage >= 0.8) return "Ajoyib!";
    if (percentage >= 0.6) return "Yaxshi!";
    if (percentage >= 0.4) return "Qoniqarli";
    return "Qayta urinib ko'ring";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [resultColor.withOpacity(0.1), Colors.white],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Natija ikonkasi
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: resultColor.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  percentage >= 0.6 ? Icons.emoji_events : Icons.replay,
                  size: 80,
                  color: resultColor,
                ),
              ),

              SizedBox(height: 30),

              // Xabar
              Text(
                resultMessage,
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: resultColor,
                  shadows: [
                    Shadow(
                      blurRadius: 10,
                      color: resultColor.withOpacity(0.3),
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),

              // Progress indikator
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 200,
                    height: 200,
                    child: CircularProgressIndicator(
                      value: percentage,
                      strokeWidth: 15,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(resultColor),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        "${(percentage * 100).toInt()}%",
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          color: resultColor,
                        ),
                      ),
                      Text(
                        "$score/$totalQuestions",
                        style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                      ),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 40),

              // Batafsil natija
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildResultItem(Icons.check_circle, "To'g'ri", score.toString(), Colors.green),
                    _buildResultItem(Icons.cancel, "Noto'g'ri", (totalQuestions - score).toString(), Colors.red),
                  ],
                ),
              ),

              SizedBox(height: 40),

              // Tugmalar
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        side: BorderSide(color: Colors.grey.shade300),
                        minimumSize: Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text("Qaytish"),
                    ),
                  ),
                  SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                              (route) => false,
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: resultColor,
                        minimumSize: Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Bosh menyu",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildResultItem(IconData icon, String label, String value, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 30),
        SizedBox(height: 5),
        Text(
          value,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color),
        ),
        Text(label, style: TextStyle(color: Colors.grey.shade600)),
      ],
    );
  }
}