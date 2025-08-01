import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:musicapp/common/widgets/button/basic_app_button.dart';
import 'package:musicapp/core/configs/assets/app_vectors.dart';
import 'package:musicapp/presentation/chose_mode/widgets/mode_button.dart';

class ModeOptions extends StatefulWidget {
  const ModeOptions({super.key});

  @override
  State<ModeOptions> createState() => _ModeOptionsState();
}

class _ModeOptionsState extends State<ModeOptions> {
  int selectedIndex = 0; // or use ThemeMode enum if preferred

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 40),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: SvgPicture.asset(AppVectors.logo),
          ),
          const Spacer(),
          const Text(
            'Choose Mode',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ModeButton(
                assetIcon: AppVectors.moon,
                title: 'Dark Mode',
                selected: selectedIndex == 0,
                onTap: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              const SizedBox(width: 50),
              ModeButton(
                assetIcon: AppVectors.sun,
                title: 'Light Mode',
                selected: selectedIndex == 1,
                onTap: () {
                  setState(() {
                    selectedIndex = 1;
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 50),
          BasicAppButton(
            onPressed: () {
              //   Navigator.push(
              //     context,
              //     MaterialPageRoute(
              //       builder: (BuildContext context) => const SignupOrSigninPage()
              //     )
              //  );
            },
            title: 'Continue',
          ),
        ],
      ),
    );
  }
}
