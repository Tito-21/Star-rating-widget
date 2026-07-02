import 'package:flutter/material.dart';

class DayNightPage extends StatefulWidget {
  const DayNightPage({super.key});
  @override
  State<DayNightPage> createState() => _DayNightPageState();
}

class _DayNightPageState extends State<DayNightPage> {
  bool _isNight = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: _isNight
              ? [const Color(0xFF0D1B2A), const Color(0xFF1B2A4A)]
              : [const Color(0xFF87CEEB), const Color(0xFFFFF9C4)],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            _isNight ? '🌙 Night Mode' : '☀️ Day Mode',
            style: TextStyle(
              color: _isNight ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          centerTitle: true,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Sun or Moon icon
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: child,
                ),
                child: Text(
                  _isNight ? '🌕' : '☀️',
                  key: ValueKey(_isNight),
                  style: const TextStyle(fontSize: 100),
                ),
              ),

              const SizedBox(height: 20),

              // Label
              Text(
                _isNight ? 'Good Night! 😴' : 'Good Morning! 🌤️',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: _isNight ? Colors.white70 : Colors.black87,
                ),
              ),

              const SizedBox(height: 50),

              // Toggle switch
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '☀️',
                    style: TextStyle(
                      fontSize: 22,
                      color: _isNight ? Colors.white54 : Colors.orange,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Switch(
                    value: _isNight,
                    onChanged: (val) => setState(() => _isNight = val),
                    activeColor: Colors.indigo,
                    inactiveThumbColor: Colors.orange,
                    inactiveTrackColor: Colors.orange[200],
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '🌙',
                    style: TextStyle(
                      fontSize: 22,
                      color: _isNight ? Colors.white : Colors.grey,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Text(
                'Toggle to switch modes',
                style: TextStyle(
                  color: _isNight ? Colors.white38 : Colors.black38,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}