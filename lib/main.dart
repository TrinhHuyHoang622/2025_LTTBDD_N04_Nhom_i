import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

void main() {
  runApp(const HealthApp());
}

class HealthApp extends StatelessWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Healthy App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Roboto',
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const FitnessLevelPage(),
    );
  }
}

// ===================== TRANG 1: MỨC ĐỘ THỂ LỰC =====================
class FitnessLevelPage extends StatefulWidget {
  const FitnessLevelPage({super.key});

  @override
  State<FitnessLevelPage> createState() => _FitnessLevelPageState();
}

class _FitnessLevelPageState extends State<FitnessLevelPage> {
  int selectedLevel = 0;
  final levels = [
    "Mới bắt đầu tập luyện",
    "Tập luyện khoảng 1 năm",
    "Đã tập luyện lâu năm"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Container(),
        title: const Text("01  MỨC ĐỘ TẬP LUYỆN", style: TextStyle(fontSize: 16)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            const Text(
              "Hãy chọn mức độ tập luyện hiện tại của bạn",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ...List.generate(levels.length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        selectedLevel == i + 1 ? Colors.green : Colors.grey.shade200,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () => setState(() => selectedLevel = i + 1),
                  child: Text(
                    levels[i],
                    style: TextStyle(
                      fontSize: 16,
                      color: selectedLevel == i + 1 ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: selectedLevel == 0
                  ? null
                  : () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HeightPage()),
                      );
                    },
              child: const Text("TIẾP THEO",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== TRANG 2: CHIỀU CAO =====================
class HeightPage extends StatefulWidget {
  const HeightPage({super.key});

  @override
  State<HeightPage> createState() => _HeightPageState();
}

class _HeightPageState extends State<HeightPage> {
  double height = 170;
  bool isCm = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("02  CHIỀU CAO CỦA BẠN"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Chiều cao của bạn là bao nhiêu?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Container(
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _unitButton("cm", isCm),
                  _unitButton("ft", !isCm),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text("${height.toStringAsFixed(1)} ${isCm ? "cm" : "ft"}",
                style:
                    const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            Slider(
              value: height,
              min: isCm ? 120 : 4.0,
              max: isCm ? 220 : 7.2,
              divisions: 100,
              activeColor: Colors.green,
              label: "${height.toStringAsFixed(1)} ${isCm ? "cm" : "ft"}",
              onChanged: (v) => setState(() => height = v),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            WeightPage(height: height, isCm: isCm)));
              },
              child: const Text("TIẾP THEO",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unitButton(String label, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (label == "cm" && !isCm) {
            height = height * 30.48;
          } else if (label == "ft" && isCm) {
            height = height / 30.48;
          }
          isCm = (label == "cm");
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        decoration: BoxDecoration(
          color: active ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(label,
            style: TextStyle(
                color: active ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// ===================== TRANG 3: CÂN NẶNG =====================
class WeightPage extends StatefulWidget {
  final double height;
  final bool isCm;
  const WeightPage({super.key, required this.height, required this.isCm});

  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  double weight = 65;
  bool isKg = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("03  CÂN NẶNG CỦA BẠN")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Cân nặng hiện tại của bạn là bao nhiêu?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Container(
              decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(30)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _unitButton("kg", isKg),
                  _unitButton("lb", !isKg),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Text("${weight.round()} ${isKg ? "kg" : "lb"}",
                style:
                    const TextStyle(fontSize: 48, fontWeight: FontWeight.bold)),
            Slider(
              value: weight,
              min: isKg ? 30 : 70,
              max: isKg ? 150 : 330,
              divisions: 120,
              activeColor: Colors.green,
              label: "${weight.round()} ${isKg ? "kg" : "lb"}",
              onChanged: (v) => setState(() => weight = v),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WeightGoalPage(
                      height: widget.height,
                      isCm: widget.isCm,
                      currentWeight: weight,
                      isKg: isKg,
                    ),
                  ),
                );
              },
              child: const Text("TIẾP THEO",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _unitButton(String label, bool active) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (label == "kg" && !isKg) {
            weight = weight / 2.205;
          } else if (label == "lb" && isKg) {
            weight = weight * 2.205;
          }
          isKg = (label == "kg");
        });
      },
      child: Container(
        padding:
            const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
        decoration: BoxDecoration(
          color: active ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(label,
            style: TextStyle(
                color: active ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}

// ===================== TRANG MỤC TIÊU CÂN NẶNG =====================
class WeightGoalPage extends StatefulWidget {
  final double height;
  final bool isCm;
  final double currentWeight;
  final bool isKg;
  const WeightGoalPage({super.key, required this.height, required this.isCm, required this.currentWeight, required this.isKg});

  @override
  State<WeightGoalPage> createState() => _WeightGoalPageState();
}

class _WeightGoalPageState extends State<WeightGoalPage> {
  late double goalWeight;

  @override
  void initState() {
    super.initState();
    goalWeight = widget.currentWeight;
  }

  String _getWeightNote(double goal, double height, bool isCm, bool isKg) {
    final double weightKg = isKg ? goal : goal / 2.205;
    final double heightM = isCm ? height / 100 : height * 0.3048;
    final double bmi = weightKg / (heightM * heightM);

    if (bmi < 18.5) return "⚠️ Mục tiêu này khiến bạn thiếu cân. Hãy cẩn trọng!";
    if (bmi >= 18.5 && bmi <= 24.9) return "✅ Mục tiêu lý tưởng cho sức khỏe.";
    if (bmi <= 29.9) return "⚠️ Hơi thừa cân. Nên kết hợp tập luyện đều.";
    return "❌ Không an toàn! Bạn đang đặt mục tiêu quá cao.";
  }

  @override
  Widget build(BuildContext context) {
    final double min = widget.isKg ? 30 : 70;
    final double max = widget.isKg ? 150 : 330;

    return Scaffold(
      appBar: AppBar(title: const Text("04  MỤC TIÊU CÂN NẶNG")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Bạn muốn đạt cân nặng bao nhiêu?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              "${goalWeight.round()} ${widget.isKg ? "kg" : "lb"}",
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Slider(
              value: goalWeight,
              min: min,
              max: max,
              divisions: 120,
              activeColor: Colors.green,
              label: "${goalWeight.round()} ${widget.isKg ? "kg" : "lb"}",
              onChanged: (v) => setState(() => goalWeight = v),
            ),
            const SizedBox(height: 20),
            Text(
              _getWeightNote(goalWeight, widget.height, widget.isCm, widget.isKg),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CalorieGoalPage(
                      height: widget.height,
                      isCm: widget.isCm,
                      currentWeight: widget.currentWeight,
                      goalWeight: goalWeight,
                      isKg: widget.isKg,
                      fitnessLevel: 1,
                    ),
                  ),
                );
              },
              child: const Text(
                "TIẾP THEO",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== TRANG TÍNH TOÁN LƯỢNG CALO =====================
class CalorieGoalPage extends StatelessWidget {
  final double height;
  final bool isCm;
  final double currentWeight;
  final double goalWeight;
  final bool isKg;
  final int fitnessLevel;

  const CalorieGoalPage({
    super.key,
    required this.height,
    required this.isCm,
    required this.currentWeight,
    required this.goalWeight,
    required this.isKg,
    required this.fitnessLevel,
  });

  double _toKg(double weight) => isKg ? weight : weight / 2.205;
  double _toCm(double h) => isCm ? h : h * 30.48;

  @override
  Widget build(BuildContext context) {
    final double h = _toCm(height);
    final double wCurrent = _toKg(currentWeight);
    final double wGoal = _toKg(goalWeight);
    final double diff = (wGoal - wCurrent);

    final double bmr = 10 * wCurrent + 6.25 * h - 5 * 25;
    double activityMultiplier;
    switch (fitnessLevel) {
      case 1:
        activityMultiplier = 1.3;
        break;
      case 2:
        activityMultiplier = 1.5;
        break;
      default:
        activityMultiplier = 1.7;
    }

    final double tdee = bmr * activityMultiplier;
    final double calChange = diff > 0 ? 3500 : -3500;
    final double dailyChange = calChange / (diff.abs() * 7);
    final double targetCal = tdee + dailyChange;
    final int days = (diff.abs() * 7).round();

    return Scaffold(
      appBar: AppBar(title: const Text("05  MỤC TIÊU CALO")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            Text(
              diff > 0
                  ? "🎯 Mục tiêu: Tăng cân lên ${goalWeight.round()} ${isKg ? "kg" : "lb"}"
                  : diff < 0
                      ? "🎯 Mục tiêu: Giảm cân xuống ${goalWeight.round()} ${isKg ? "kg" : "lb"}"
                      : "Bạn đang duy trì cân nặng hiện tại!",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Text(
              "Lượng calo khuyến nghị mỗi ngày:",
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            const SizedBox(height: 10),
            Text(
              "${targetCal.round()} kcal",
              style: const TextStyle(fontSize: 44, fontWeight: FontWeight.bold, color: Colors.green),
            ),
            const SizedBox(height: 20),
            Text(
              diff == 0
                  ? "Bạn đang ở mức cân lý tưởng, hãy duy trì chế độ ăn và tập luyện đều đặn!"
                  : diff > 0
                      ? "Bạn cần hấp thụ thêm khoảng ${dailyChange.abs().round()} kcal/ngày để đạt mục tiêu."
                      : "Bạn cần cắt giảm khoảng ${dailyChange.abs().round()} kcal/ngày để đạt mục tiêu.",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Text(
              "Thời gian dự kiến: ${days} ngày (~${(days / 30).toStringAsFixed(1)} tháng)",
              style: const TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MainPage(targetDailyCalories: targetCal.round()),
                  ),
                );
              },
              child: const Text(
                "HOÀN TẤT",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== TRANG CHÍNH VỚI BOTTOM NAV =====================
class MainPage extends StatefulWidget {
  final int targetDailyCalories;
  const MainPage({super.key, required this.targetDailyCalories});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _currentIndex == 0
          ? const TodayPage()
          : PersonalPage(targetDailyCalories: widget.targetDailyCalories),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Cá nhân'),
        ],
      ),
    );
  }
}

// ===================== TRANG HÔM NAY =====================
class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context) {
    const double pad = 20;
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Container(
              height: 280,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFFFE6D6), Color(0xFFFECBEB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
              ),
            ),
            Positioned(
              right: -40,
              top: 0,
              child: Image.asset(
                'imgs/hero_left.png',
                height: 280,
                width: 280,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(pad, pad, pad, 8),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Chào buổi sáng 🌞',
                                style: TextStyle(
                                    fontSize: 18, color: Colors.black54)),
                            SizedBox(height: 6),
                            Text('Người dùng',
                                style: TextStyle(
                                    fontSize: 26, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.menu, color: Colors.black87),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: pad),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.05,
                      children: const [
                        CategoryCard(
                            title: 'Chế độ ăn uống',
                            asset: 'imgs/icon_diet.png',
                            color: Color(0xFFFFF2E0)),
                        CategoryCard(
                            title: 'Bài tập Gym',
                            asset: 'imgs/icon_gym.png',
                            color: Color(0xFFFCE7E9)),
                        CategoryCard(
                            title: 'Thiền định',
                            asset: 'imgs/icon_meditation.png',
                            color: Color(0xFFEDE7F6)),
                        CategoryCard(
                            title: 'Yoga',
                            asset: 'imgs/icon_yoga.png',
                            color: Color(0xFFE0F2F1)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== TRANG CÁ NHÂN (MỞ RỘNG) =====================
class PersonalPage extends StatefulWidget {
  final int targetDailyCalories;
  const PersonalPage({super.key, required this.targetDailyCalories});

  @override
  State<PersonalPage> createState() => _PersonalPageState();
}

class _PersonalPageState extends State<PersonalPage> {
  final TextEditingController _searchController = TextEditingController();
  final List<Map<String, dynamic>> _allMeals = [
    {'name': 'Trứng ốp la', 'calo': 155},
    {'name': 'Bánh mì bơ đậu phộng', 'calo': 270},
    {'name': 'Cơm gà luộc', 'calo': 450},
    {'name': 'Salad rau củ', 'calo': 120},
    {'name': 'Cá hồi hấp', 'calo': 320},
    {'name': 'Canh rau củ', 'calo': 90},
    {'name': 'Sinh tố chuối', 'calo': 180},
    {'name': 'Trà xanh mật ong', 'calo': 60},
  ];

  late Map<String, int> _dailyHistory;
  List<Map<String, dynamic>> _filteredMeals = [];
  List<Map<String, dynamic>> _selectedMeals = [];
  DateTime _selectedDate = DateTime.now();

  String _formatDateForKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  void _initializeDailyHistory() {
    DateTime now = DateTime.now();
    _dailyHistory = {
      _formatDateForKey(now.subtract(const Duration(days: 6))): 1850,
      _formatDateForKey(now.subtract(const Duration(days: 5))): 1920,
      _formatDateForKey(now.subtract(const Duration(days: 4))): 1780,
      _formatDateForKey(now.subtract(const Duration(days: 3))): 2050,
      _formatDateForKey(now.subtract(const Duration(days: 2))): 1650,
      _formatDateForKey(now.subtract(const Duration(days: 1))): 1950,
      _formatDateForKey(now): 2100,
    };
  }

  @override
  void initState() {
    super.initState();
    _initializeDailyHistory();
    _filteredMeals = _allMeals;
  }

  void _filterMeals(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredMeals = _allMeals;
      } else {
        _filteredMeals = _allMeals
            .where((meal) =>
                meal['name'].toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _addMeal(Map<String, dynamic> meal) {
    setState(() {
      _selectedMeals.add(meal);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${meal['name']} đã được thêm')),
    );
  }

  int _getSelectedDateCalories() {
    return _selectedMeals.fold(0, (sum, meal) => sum + meal['calo'] as int);
  }

  void _saveCaloriesForSelectedDate() {
    String dateKey = _formatDateForKey(_selectedDate);
    int total = _getSelectedDateCalories();

    setState(() {
      _dailyHistory[dateKey] = total;
      // Nếu lưu cho ngày hiện tại thì cập nhật today's data hiển thị
      if (_formatDateForKey(DateTime.now()) == dateKey) {
        // nothing special; UI đọc trực tiếp từ _dailyHistory
      }
      // Sau lưu, xóa các món đã chọn để người dùng có thể bắt đầu nhập mới
      _selectedMeals.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Đã lưu $total kcal cho ngày ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _changeDate(DateTime newDate) {
    setState(() {
      _selectedDate = newDate;
      // Khi đổi ngày, reset danh sách món đã chọn (người dùng sẽ chọn lại cho ngày đó)
      _selectedMeals.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    String dateKey = _formatDateForKey(_selectedDate);
    int totalCalories = _dailyHistory[dateKey] ?? 0;
    (totalCalories / widget.targetDailyCalories).clamp(0.0, 1.5);

    // prepare 7-day list for chart area (from 6 days ago -> today)
    List<DateTime> sevenDays = List.generate(7, (i) => DateTime.now().subtract(Duration(days: 6 - i)));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cá nhân'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              // Grid thống kê (trên cùng: chọn ngày)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Thống kê Calo',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    GestureDetector(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(2024),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          _changeDate(picked);
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Thống kê 7 ngày (trái)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.purple.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Thống kê 7 ngày gần đây',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: sevenDays.length,
                        itemBuilder: (_, i) {
                          DateTime dayDate = sevenDays[i];
                          String dayKey = _formatDateForKey(dayDate);
                          int caloValue = _dailyHistory[dayKey] ?? 0;
                          double percentage = caloValue / widget.targetDailyCalories;
                          List<String> days = ['CN', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7'];
                          String dayName = days[dayDate.weekday % 7];

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 6),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width: 35,
                                  height: 120 * percentage.clamp(0.0, 1.5),
                                  decoration: BoxDecoration(
                                    color: percentage > 1.0
                                        ? Colors.red
                                        : Colors.green,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  dayName,
                                  style: const TextStyle(
                                      fontSize: 12, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '$caloValue',
                                  style: const TextStyle(fontSize: 10),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Ô thống kê ngày đang chọn (giữa)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Ngày ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0} kcal',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) > widget.targetDailyCalories
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Mục tiêu: ${widget.targetDailyCalories} kcal',
                      style: const TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: ((_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) / widget.targetDailyCalories).clamp(0.0, 1.5),
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                        valueColor: AlwaysStoppedAnimation(
                          (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) > widget.targetDailyCalories
                              ? Colors.red
                              : Colors.green,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Ô thêm món ăn + lưu (phải)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Calo Hôm Nay (hoặc ngày đã chọn)',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4)
                        ],
                      ),
                      child: TextField(
                        controller: _searchController,
                        onChanged: _filterMeals,
                        decoration: const InputDecoration(
                          hintText: 'Tìm kiếm đồ ăn...',
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Danh sách các món ăn tìm kiếm
                    if (_filteredMeals.isNotEmpty)
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: _filteredMeals.length,
                          itemBuilder: (_, i) {
                            final meal = _filteredMeals[i];
                            return GestureDetector(
                              onTap: () => _addMeal(meal),
                              child: Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: Colors.green.shade300, width: 2),
                                ),
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      meal['name'] as String,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${meal['calo']} kcal',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    else
                      const Padding(
                        padding: EdgeInsets.all(16.0),
                        child: Text('Không tìm thấy'),
                      ),
                    const SizedBox(height: 16),
                    // Thống kê ngày hôm nay (dựa trên _dailyHistory và _selectedMeals)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Tổng calo (ngày chọn):',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0} kcal',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Mục tiêu calo:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                '${widget.targetDailyCalories} kcal',
                                style: const TextStyle(fontSize: 14),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: ( (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) - widget.targetDailyCalories ).sign > 0
                                  ? Colors.red.withOpacity(0.1)
                                  : Colors.blue.withOpacity(0.05),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: ( (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) - widget.targetDailyCalories ).sign > 0
                                    ? Colors.red
                                    : Colors.blue,
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Chênh lệch:',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0 - widget.targetDailyCalories) > 0
                                      ? '+${(_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) - widget.targetDailyCalories} kcal'
                                      : '${(_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) - widget.targetDailyCalories} kcal',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: ( (_dailyHistory[_formatDateForKey(_selectedDate)] ?? 0) - widget.targetDailyCalories ).sign > 0 ? Colors.red : Colors.blue,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Danh sách các món ăn đã chọn cho ngày đang thao tác (chưa lưu)
                    if (_selectedMeals.isNotEmpty)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Các món đang thêm (chưa lưu):',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _selectedMeals.length,
                            itemBuilder: (_, i) {
                              final meal = _selectedMeals[i];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(meal['name'] as String),
                                    Row(
                                      children: [
                                        Text(
                                          '${meal['calo']} kcal',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              _selectedMeals.removeAt(i);
                                            });
                                          },
                                          child: const Icon(Icons.close,
                                              size: 18, color: Colors.red),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        minimumSize: const Size(double.infinity, 48),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _saveCaloriesForSelectedDate,
                      child: const Text(
                        'Lưu dữ liệu hôm nay',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}

// ===================== DANH MỤC CHÍNH =====================
class CategoryCard extends StatelessWidget {
  final String title;
  final String asset;
  final Color color;
  const CategoryCard(
      {super.key,
      required this.title,
      required this.asset,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Widget nextPage;
        switch (title) {
          case 'Chế độ ăn uống':
            nextPage = const DietPage();
            break;
          case 'Bài tập Gym':
            nextPage = const GymPage();
            break;
          case 'Thiền định':
            nextPage = const MeditationPage();
            break;
          case 'Yoga':
            nextPage = const YogaPage();
            break;
          default:
            nextPage = const TodayPage();
        }
        Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => nextPage));
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 6)
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Container(
                height: 46,
                width: 46,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Colors.white),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.asset(asset,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const Icon(Icons.image)),
                ),
              ),
            ),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

// ===================== TRANG CHẾ ĐỘ ĂN UỐNG =====================
class DietPage extends StatelessWidget {
  const DietPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'title': 'Bữa sáng', 'icon': Icons.breakfast_dining, 'color': Colors.orange.shade100},
      {'title': 'Bữa trưa', 'icon': Icons.lunch_dining, 'color': Colors.yellow.shade100},
      {'title': 'Bữa tối', 'icon': Icons.dinner_dining, 'color': Colors.blue.shade100},
      {'title': 'Đồ uống', 'icon': Icons.local_drink, 'color': Colors.green.shade100},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Chế độ ăn uống')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: categories.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemBuilder: (_, i) {
            final cat = categories[i];
            return InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MealListPage(category: cat['title'] as String)),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: cat['color'] as Color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(cat['icon'] as IconData, size: 48, color: Colors.deepOrange),
                    const SizedBox(height: 8),
                    Text(cat['title'] as String, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ===================== DANH SÁCH MÓN ĂN =====================
class MealListPage extends StatelessWidget {
  final String category;
  const MealListPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final Map<String, List<Map<String, dynamic>>> meals = {
      'Bữa sáng': [
        {'name': 'Trứng ốp la', 'img': 'imgs/meal_eggs.png', 'calo': 155, 'protein': 13, 'carb': 1.1, 'fat': 11, 'sugar': 0.4},
        {'name': 'Bánh mì bơ đậu phộng', 'img': 'imgs/meal_bread.png', 'calo': 270, 'protein': 9, 'carb': 30, 'fat': 14, 'sugar': 5},
      ],
      'Bữa trưa': [
        {'name': 'Cơm gà luộc', 'img': 'imgs/meal_chicken_rice.png', 'calo': 450, 'protein': 32, 'carb': 55, 'fat': 8, 'sugar': 2},
        {'name': 'Salad rau củ', 'img': 'imgs/meal_salad.png', 'calo': 120, 'protein': 3, 'carb': 10, 'fat': 8, 'sugar': 3},
      ],
      'Bữa tối': [
        {'name': 'Cá hồi hấp', 'img': 'imgs/meal_salmon.png', 'calo': 320, 'protein': 34, 'carb': 0, 'fat': 18, 'sugar': 0},
        {'name': 'Canh rau củ', 'img': 'imgs/meal_soup.png', 'calo': 90, 'protein': 4, 'carb': 12, 'fat': 2, 'sugar': 4},
      ],
      'Đồ uống': [
        {'name': 'Sinh tố chuối', 'img': 'imgs/drink_banana.png', 'calo': 180, 'protein': 5, 'carb': 35, 'fat': 2, 'sugar': 20},
        {'name': 'Trà xanh mật ong', 'img': 'imgs/drink_tea.png', 'calo': 60, 'protein': 0, 'carb': 16, 'fat': 0, 'sugar': 15},
      ],
    };

    final list = meals[category] ?? [];

    return Scaffold(
      appBar: AppBar(title: Text(category)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: list.length,
        itemBuilder: (_, i) {
          final meal = list[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: Image.asset(meal['img'] as String, width: 60, height: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.fastfood)),
              title: Text(meal['name'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('~ ${meal['calo']} kcal'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => showDialog(context: context, builder: (_) => MealDetailDialog(meal: meal)),
            ),
          );
        },
      ),
    );
  }
}

// ===================== POPUP CHI TIẾT MÓN ĂN =====================
class MealDetailDialog extends StatelessWidget {
  final Map<String, dynamic> meal;
  const MealDetailDialog({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(meal['name'] as String),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(meal['img'] as String, height: 120, errorBuilder: (_, __, ___) => const Icon(Icons.image, size: 80)),
          const SizedBox(height: 12),
          _buildRow('Calo', '${meal['calo']} kcal'),
          _buildRow('Protein', '${meal['protein']} g'),
          _buildRow('Carb', '${meal['carb']} g'),
          _buildRow('Chất béo', '${meal['fat']} g'),
          _buildRow('Đường', '${meal['sugar']} g'),
          const SizedBox(height: 10),
          const Text('👉 Gợi ý: Kết hợp món này với trái cây hoặc nước lọc để hấp thu tốt hơn.',
              style: TextStyle(fontSize: 13, color: Colors.black54)),
        ],
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Đóng'))],
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
      Text(value),
    ]);
  }
}

// ===================== TRANG BÀI TẬP GYM =====================
class GymPage extends StatelessWidget {
  const GymPage({super.key});

  @override
  Widget build(BuildContext context) {
    final gymExercises = [
      {
        'title': 'Chống đẩy',
        'desc': 'Giúp rèn luyện cơ ngực và cơ vai.',
        'image': 'imgs/gym_running.png',
        'video': 'videos/gym_push_up.mp4',
        'time': 30
      },
      {
        'title': 'Nâng tạ',
        'desc': 'Tăng cường sức mạnh cho cơ bắp.',
        'image': 'imgs/gym_lifting.png',
        'video': 'videos/gym_lifting.mp4',
        'time': 45
      },
      {
        'title': 'Hít xà đơn',
        'desc': 'Rèn luyện cơ tay và lưng.',
        'image': 'imgs/gym_pullup.png',
        'video': 'videos/gym_pullup.mp4',
        'time': 20
      },
      {
        'title': 'Plank',
        'desc': 'Tăng cường cơ core và cân bằng cơ thể.',
        'image': 'imgs/gym_plank.png',
        'video': 'videos/gym_plank.mp4',
        'time': 15
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài tập Gym'),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: gymExercises.length,
        itemBuilder: (context, index) {
          final exercise = gymExercises[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(12),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  exercise['image'] as String,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.fitness_center),
                ),
              ),
              title: Text(exercise['title'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(exercise['desc'] as String),
              trailing: const Icon(Icons.play_circle_fill, size: 36, color: Colors.redAccent),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseVideoPage(
                      title: exercise['title'] as String,
                      videoPath: exercise['video'] as String,
                      duration: exercise['time'] as int,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ===================== TRANG PHÁT VIDEO BÀI TẬP =====================
class ExerciseVideoPage extends StatefulWidget {
  final String title;
  final String videoPath;
  final int duration;

  const ExerciseVideoPage({
    super.key,
    required this.title,
    required this.videoPath,
    this.duration = 30,
  });

  @override
  State<ExerciseVideoPage> createState() => _ExerciseVideoPageState();
}

class _ExerciseVideoPageState extends State<ExerciseVideoPage> {
  late VideoPlayerController _controller;
  Timer? _timer;
  int _remaining = 0;
  bool _isPlaying = true;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset(widget.videoPath)
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);
        _controller.play();
      });

    _remaining = widget.duration;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_isPlaying && _remaining > 0) {
        setState(() => _remaining--);
      } else if (_remaining == 0) {
        timer.cancel();
        _controller.pause();
        setState(() => _isPlaying = false);
      }
    });
  }

  void _togglePlay() {
    setState(() {
      _isPlaying = !_isPlaying;
      if (_isPlaying) {
        if (!_controller.value.isPlaying) _controller.play();
      } else {
        if (_controller.value.isPlaying) _controller.pause();
      }
    });
  }

  void _restart() {
    setState(() {
      _remaining = widget.duration;
      _isPlaying = true;
      _controller.seekTo(Duration.zero);
      _controller.play();
      _startTimer();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  String _formatTime(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return m == '00' ? '${s}s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Column(
        children: [
          if (_controller.value.isInitialized)
            SizedBox(
              height: 500,
              width: double.infinity,
              child: AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: VideoPlayer(_controller),
              ),
            )
          else
            const SizedBox(
              height: 500,
              child: Padding(
                padding: EdgeInsets.all(30.0),
                child: CircularProgressIndicator(),
              ),
            ),
          const SizedBox(height: 20),
          Text(
            _formatTime(_remaining),
            style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          Slider(
            value: (widget.duration - _remaining).toDouble().clamp(0.0, widget.duration.toDouble()),
            max: widget.duration.toDouble(),
            onChanged: (_) {},
            activeColor: Colors.pinkAccent,
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                iconSize: 56,
                color: Colors.pinkAccent,
                onPressed: _togglePlay,
                icon: Icon(_isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill),
              ),
              const SizedBox(width: 12),
              IconButton(
                iconSize: 48,
                color: Colors.grey,
                onPressed: _restart,
                icon: const Icon(Icons.replay),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            _remaining == 0 ? 'Hoàn thành bài tập 🎉' : 'Đang tập...',
            style: const TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ===================== TRANG THIỀN ĐỊNH =====================
class MeditationPage extends StatelessWidget {
  const MeditationPage({super.key});

  @override
  Widget build(BuildContext context) {
    final sessions = [
      {
        'title': 'Thiền hơi thở',
        'desc': 'Tập trung vào hơi thở sâu và đều đặn.',
        'video': 'videos/meditation_breath.mp4',
        'image': 'imgs/med_breath.png',
        'time': 60
      },
      {
        'title': 'Thiền tập trung',
        'desc': 'Giữ tâm trí vào một điểm duy nhất.',
        'video': 'videos/meditation_focus.mp4',
        'image': 'imgs/med_breath.png',
        'time': 90
      },
      {
        'title': 'Thiền buông bỏ',
        'desc': 'Thả lỏng toàn thân, gạt bỏ lo âu.',
        'video': 'videos/meditation_gratitude.mp4',
        'image': 'imgs/med_breath.png',
        'time': 120
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Thiền định')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sessions.length,
        itemBuilder: (context, i) {
          final s = sessions[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Image.asset(s['image'] as String, width: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image)),
              title: Text(s['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(s['desc'] as String),
              trailing: const Icon(Icons.play_circle_fill, color: Colors.deepPurple, size: 36),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseVideoPage(
                    title: s['title'] as String,
                    videoPath: s['video'] as String,
                    duration: s['time'] as int,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ===================== TRANG YOGA =====================
class YogaPage extends StatelessWidget {
  const YogaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final poses = [
      {
        'title': 'Tư thế Cây',
        'desc': 'Giúp cân bằng cơ thể và tập trung tâm trí.',
        'video': 'videos/yoga_tree.mp4',
        'image': 'imgs/yoga_tree.png',
        'time': 45
      },
      {
        'title': 'Tư thế Chiến binh',
        'desc': 'Tăng sức mạnh cho chân và vai.',
        'video': 'videos/yoga_warrior.mp4',
        'image': 'imgs/yoga_tree.png',
        'time': 60
      },
      {
        'title': 'Tư thế Cầu',
        'desc': 'Kéo giãn cơ lưng và mở ngực.',
        'video': 'videos/yoga_bridge.mp4',
        'image': 'imgs/yoga_tree.png',
        'time': 40
      },
      {
        'title': 'Tư thế Em bé',
        'desc': 'Giúp thư giãn cơ lưng, giảm stress.',
        'video': 'videos/yoga_child.mp4',
        'image': 'imgs/yoga_tree.png',
        'time': 50
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Yoga')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: poses.length,
        itemBuilder: (context, i) {
          final y = poses[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: Image.asset(y['image'] as String, width: 60, fit: BoxFit.cover, errorBuilder: (_, __, ___) => const Icon(Icons.image)),
              title: Text(y['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(y['desc'] as String),
              trailing: const Icon(Icons.play_circle_fill, color: Colors.teal, size: 36),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExerciseVideoPage(
                    title: y['title'] as String,
                    videoPath: y['video'] as String,
                    duration: y['time'] as int,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
