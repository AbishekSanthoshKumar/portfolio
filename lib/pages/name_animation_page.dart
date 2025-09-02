import 'package:flutter/material.dart';
import 'dart:ui'; // ← add this for lerpDouble

void main() {
  runApp(const NameAnimationApp());
}

class NameAnimationApp extends StatelessWidget {
  const NameAnimationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NameAnimationPage(),
    );
  }
}

class NameAnimationPage extends StatefulWidget {
  const NameAnimationPage({super.key});

  @override
  State<NameAnimationPage> createState() => _NameAnimationPageState();
}

class _NameAnimationPageState extends State<NameAnimationPage> {
  final ScrollController _scrollController = ScrollController();

  double get progress {
    double maxScroll = 200; // how much scroll is needed for full animation
    double current = _scrollController.hasClients ? _scrollController.offset : 0;
    return (current / maxScroll).clamp(0.0, 1.0);
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(fontSize: 36, fontWeight: FontWeight.bold);

    // Get widths of each word
    double wordWidth(String word) {
      final painter = TextPainter(
        text: TextSpan(text: word, style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      return painter.width;
    }

    double abishekW = wordWidth("Abishek");
    double santhoshW = wordWidth("Santhosh");

    return Scaffold(
      body: ListView(
        controller: _scrollController,
        children: [
          Center(
            child: SizedBox(
              height: 1000, // enough space to scroll
              child: Center(
                child: SizedBox(
                  height: 200, // area where animation happens
                  child: Stack(
                    alignment: Alignment.topLeft,
                    children: [
                      // Abishek stays fixed
                      const Positioned(
                        top: 0,
                        left: 0,
                        child: Text("Abishek", style: textStyle),
                      ),

                      // Santhosh: starts below Abishek, moves right & up
                      Positioned(
                        top: lerpDouble(50, 0, progress)!, // move upward
                        left: lerpDouble(0, abishekW + 10, progress)!, // move right
                        child: const Text("Santhosh", style: textStyle),
                      ),

                      // Kumar: starts further below, moves right & up
                      Positioned(
                        top: lerpDouble(100, 0, progress)!, // move upward
                        left: lerpDouble(0, abishekW + 10 + santhoshW + 10, progress)!, // move right
                        child: const Text("Kumar", style: textStyle),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Image.asset("assets/ChatGPT_Image_Aug_27__2025__10_45_32_PM-removebg-preview (1).png",),
        ],
      ),
    );
  }
}
