import 'package:flutter/material.dart';
import 'package:musicapp/core/configs/theme/app_colors.dart';
import 'package:musicapp/presentation/chose_mode/widgets/choose_mode_background.dart';
import 'package:musicapp/presentation/chose_mode/widgets/mode_options.dart';

class ChooseModePage extends StatefulWidget {
  const ChooseModePage({super.key});

  @override
  State<ChooseModePage> createState() => _ChooseModePageState();
}

class _ChooseModePageState extends State<ChooseModePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: Stack(
        children: [
          ChooseModeBackground(),
          Container(color: Colors.black.withValues(alpha: 0.15)),
          ModeOptions(),
        ],
      ),
    );
  }
}
