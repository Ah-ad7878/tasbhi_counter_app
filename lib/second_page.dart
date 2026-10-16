import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasbhi_counter_app/painter_page.dart';

class SecondPage extends StatefulWidget {
  const SecondPage({super.key});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  int _counter = 0;
  final int _target = 500;

  void _counterfunc() {
    if (_counter < _target) {
      setState(() {
        _counter++;
      });
    }
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  @override
  Widget build(BuildContext context) {
    double progress = _counter / _target;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          // 1. Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/counter-bg.jpg',
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.settings,
                            color: Color(0xFF8C6527),
                          ),
                        ),
                        Image.asset(
                          'assets/images/logo_tran.png',
                          height: 40,
                          width: 40,
                          fit: BoxFit.contain,
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.bar_chart_outlined,
                            color: Color(0xFF8C6527),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    Text(
                      '$_counter',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 64,
                        color: const Color(0xFF8C6527),
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      'All Praise to Allah',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 20,
                        color: const Color(0xFF8C6527),
                        fontStyle: FontStyle.italic,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 1,
                          width: 60,
                          color: const Color(0xFF8C6527),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Container(
                            height: 6,
                            width: 6,
                            decoration: const BoxDecoration(
                              color: Color(0xFF8C6527),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          width: 60,
                          color: const Color(0xFF8C6527),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    GestureDetector(
                      onTap: _counterfunc,
                      child: SizedBox(
                        width: 250,
                        height: 250,
                        child: PainterPage(progress: progress),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Tap to count',
                      style: TextStyle(fontSize: 18, color: Color(0xFF7A6A55)),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      '$_counter / $_target',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF8C6527),
                      ),
                    ),

                    SizedBox(height: 17),
                    Icon(
                      Icons.spa_outlined,
                      size: 30,
                      color: const Color(0xFF8C6527),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Completed',
                      style: GoogleFonts.cormorantGaramond(
                        fontSize: 20,
                        color: const Color(0xFF8C6527),
                      ),
                    ),

                    const SizedBox(height: 12),

                    ElevatedButton.icon(
                      onPressed: _reset,
                      icon: const Icon(
                        Icons.refresh,
                        color: Color(0xFF8C6527),
                        size: 18,
                      ),
                      label: const Text(
                        'Reset',
                        style: TextStyle(
                          color: Color(0xFF8C6527),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEADBCA)
                            .withValues(alpha: 0.8),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 28,
                          vertical: 10,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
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
    );
  }
}
