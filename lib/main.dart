import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tasbhi_counter_app/second_page.dart';

void main() {
  runApp(NameBar());
}

class NameBar extends StatelessWidget {
  const NameBar({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tashbi Counter',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Timer? _timer;
  int _seconds = 3;

  @override
  void initState() {
    super.initState();
    splash();
  }

  void splash() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timer.tick >= _seconds) {
        timer.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SecondPage()),
        );
      } else {
        setState(() {
          _seconds--;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/counter-bg.jpg',
              fit: BoxFit.cover,
            ),
          ),

          Center(
            child: Image.asset(
              height: 180,
              width: 180,
              'assets/images/logo_tran.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
