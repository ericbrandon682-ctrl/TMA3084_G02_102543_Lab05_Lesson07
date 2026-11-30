import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screen1.dart';
import 'screen2.dart';
import 'screen3.dart';
import 'screen4.dart';

void main() => runApp(
  ChangeNotifierProvider(create: (_) => TabModel(), child: const MyApp()),
);

class TabModel extends ChangeNotifier {
  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;

  void selectTab(int index) {
    if (index == _selectedIndex) return;
    _selectedIndex = index;
    notifyListeners();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab A - Bottom Navigation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  static const List<Widget> _screens = [
    Screen1(),
    Screen2(),
    Screen3(),
    Screen4(),
  ];

  static const List<String> _titles = ['Home', 'Alarm', 'Business', 'School'];

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.watch<TabModel>().selectedIndex;

    return Scaffold(
      appBar: AppBar(title: Text(_titles[selectedIndex])),
      body: _screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        // "fixed" keeps all four labels visible; the default "shifting"
        // type kicks in at 4+ items and hides labels/colours.
        type: BottomNavigationBarType.fixed,
        currentIndex: selectedIndex,
        onTap: (index) => context.read<TabModel>().selectTab(index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.alarm), label: 'Alarm'),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'School'),
        ],
      ),
    );
  }
}
