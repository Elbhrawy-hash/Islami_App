import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_color.dart';

class SpeheTabe extends StatefulWidget {
  const SpeheTabe({super.key});

  @override
  State<SpeheTabe> createState() => _SpeheTabeState();
}

class _SpeheTabeState extends State<SpeheTabe> {
  int _counter = 0;
  double _turns = 0;
  int _tasbahIndex = 0;
  final List<String> tasabhe = ["سبحان الله", "الحمد لله", "الله أكبر"];

  void _onSaphClick() {
    setState(() {
      _turns += 1 / 30;
      if (_counter == 33) {
        _counter = 1;
        _tasbahIndex = (_tasbahIndex + 1) % tasabhe.length;
      } else {
        _counter++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    const textStyle = TextStyle(
      fontWeight: FontWeight.bold,
      fontSize: 36,
      color: AppColor.whiteColor,
    );

    return Container(
      width: width,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/BackgrounSephe.png"),
          fit: BoxFit.cover,
        ),
      ),
      child: Column(
        children: [
          const Text(
            "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
            textAlign: TextAlign.center,
            style: textStyle,
          ),
          const SizedBox(height: 16),
          Image.asset("assets/images/sapha head.png", width: width * 0.36),
          Transform.translate(
            offset: const Offset(0, -39),
            child: GestureDetector(
              onTap: _onSaphClick,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOutSine,
                    turns: _turns,
                    child: Image.asset(
                      "assets/images/SebhaBody 1.png",
                      width: width * 0.86,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        tasabhe[_tasbahIndex],
                        textAlign: TextAlign.center,
                        style: textStyle,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "$_counter",
                        textAlign: TextAlign.center,
                        style: textStyle,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}