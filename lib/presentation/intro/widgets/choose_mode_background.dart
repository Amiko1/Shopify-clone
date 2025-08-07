import 'package:flutter/material.dart';
import 'package:musicapp/core/configs/assets/app_images.dart';

class ChooseModeBackground extends StatelessWidget {
  const ChooseModeBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      decoration: const BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.fill,
          image: AssetImage(AppImages.choseModeBg),
        ),
      ),
    );
  }
}
