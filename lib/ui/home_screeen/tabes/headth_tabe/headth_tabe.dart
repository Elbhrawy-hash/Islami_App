
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:islami_app/ui/home_screeen/tabes/headth_tabe/headth_item.dart';

class HeadthTabe extends StatelessWidget {
  const HeadthTabe ({super.key});

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      options: CarouselOptions(height: 400.0),
        items: List.generate(50, (index) {
          return HeadthItem(index: index + 1);
        })


        .toList(),
    );
  }
}
