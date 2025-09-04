import 'package:flutter/material.dart';

import 'Characters.dart';
import 'Episodes.dart';
import 'Locations.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  bool _isDarkMode = true;

  final List<Widget> _screens = const [
    CharactersScreen(),
    LocationsScreen(),
    EpisodesScreen(),
  ];

  // Light and Dark Themes
  ThemeData _lightTheme() => ThemeData(
    brightness: Brightness.light,
    primaryColor: Colors.cyan,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.cyan,
      foregroundColor: Colors.black,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Playfair Display',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Colors.black,
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontFamily: 'Playfair Display', color: Colors.black87),
    ),
  );

  ThemeData _darkTheme() => ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.cyanAccent,
    scaffoldBackgroundColor: const Color(0xFF0A0A0A),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A1A1A),
      // foregroundColor Tax: Colors.white,
      elevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Playfair Display',
        fontSize: 24,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(fontFamily: 'Playfair Display', color: Colors.white70),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: _isDarkMode ? _darkTheme() : _lightTheme(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Carton Character',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          centerTitle: true,
          leading: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.construction),
            tooltip: 'الأدوات',
            color: _isDarkMode ? Colors.white : Colors.black,
          ),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode;
                });
              },
              icon: Icon(
                _isDarkMode ? Icons.light_mode : Icons.dark_mode,
                color: _isDarkMode ? Colors.yellow : Colors.cyan,
              ),
              tooltip: 'تبديل الثيم',
            ),
          ],
        ),
        body: Stack(
          children: [
            // Background gradient
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: _isDarkMode
                      ? [const Color(0xFF1A1A1A), const Color(0xFF0A0A0A)]
                      : [Colors.cyan[50]!, Colors.white],
                ),
              ),
            ),
            // Main content
            Column(
              children: [
                // Navigation Buttons
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 20.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildNavButton(
                        icon: Icons.people,
                        label: 'الشخصيات',
                        index: 0,
                        context: context,
                      ),
                      _buildNavButton(
                        icon: Icons.public,
                        label: 'المواقع',
                        index: 1,
                        context: context,
                      ),
                      _buildNavButton(
                        icon: Icons.movie,
                        label: 'الحلقات',
                        index: 2,
                        context: context,
                      ),
                    ],
                  ),
                ),
                // Screen content
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) => ScaleTransition(
                      scale: animation,
                      child: child,
                    ),
                    child: _screens[_currentIndex],
                  ),
                ),
              ],
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: _isDarkMode ? Colors.cyanAccent : Colors.cyan,
          onPressed: () {},
          tooltip: 'مشاهدة الآن',
          child: const Icon(Icons.video_collection_rounded, color: Colors.black),
        ),
      ),
    );
  }

  Widget _buildNavButton({
    required IconData icon,
    required String label,
    required int index,
    required BuildContext context,
  }) {
    bool isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: isSelected
              ? (_isDarkMode ? Colors.cyanAccent.withOpacity(0.3) : Colors.cyan.withOpacity(0.3))
              : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isSelected
              ? [
            BoxShadow(
              color: (_isDarkMode ? Colors.cyanAccent : Colors.cyan).withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ]
              : [],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: isSelected ? 28 : 24,
              color: isSelected
                  ? (_isDarkMode ? Colors.cyanAccent : Colors.cyan)
                  : (_isDarkMode ? Colors.white70 : Colors.black54),
            ),
            if (isSelected)
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Playfair Display',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: _isDarkMode ? Colors.white : Colors.black,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}