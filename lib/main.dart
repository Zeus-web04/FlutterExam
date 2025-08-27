import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PrelimApp(),
    );
  }
}

class PrelimApp extends StatefulWidget {
  @override
  _PrelimAppState createState() => _PrelimAppState();
}

class _PrelimAppState extends State<PrelimApp> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();

    // Dart Fundamentals — moved out of build()
    int age = 20;
    double pi = 3.14;
    String name = "Zeus";
    bool isStudent = true;

    List<String> brands = ["Suzuki", "Honda", "Yamaha"];
    Map<String, String> names = {
      "Gixxer": "CBR",
      "XRM": "YZF"
    };

    for (int i = 1; i <= 5; i++) {
      print("For loop: $i");
    }

    int j = 1;
    while (j <= 5) {
      print("While loop: $j");
      j++;
    }

    final String brandName = "CBR";
    const double topSpeed = 144.7;

    print("Name: $name, Age: $age, Brand: $brandName, Top Speed: $topSpeed");
    print("Brands: $brands");
    print("Names: $names");
    print("Is Student: $isStudent");
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Prelim App"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Steps to setup Flutter/Dart environment:\n"
              "1. Install Flutter SDK\n"
              "2. Install IDE (VS Code/Android Studio)\n"
              "3. Install Flutter & Dart plugins\n"
              "4. Run 'flutter doctor' to check setup\n"
              "5. Create a new project with flutter create",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            Text(
              "Difference between Flutter and Dart:\n"
              "- Flutter: Framework for building apps\n"
              "- Dart: Programming language used in Flutter",
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blueGrey,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings")
        ],
      ),
    );
  }
}
