import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:musicapp/common/widgets/button/basic_app_button.dart';
import 'package:musicapp/core/bloc/theme/theme_cubit.dart';
import 'package:musicapp/core/configs/assets/app_vectors.dart';
import 'package:musicapp/presentation/auth/pages/signup_or_signin.dart';
import 'package:musicapp/presentation/intro/widgets/chose_mode_options.dart';

class ChoseModeContent extends StatefulWidget {
  const ChoseModeContent({super.key});

  @override
  State<ChoseModeContent> createState() => _ChoseModeContentState();
}

class _ChoseModeContentState extends State<ChoseModeContent> {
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
              ChoseModeOptions(
                assetIcon: AppVectors.moon,
                title: 'Dark Mode',
                selected: selectedIndex == 0,
                onTap: () {
                  context.read<ThemeCubit>().updateTheme(ThemeMode.dark);

                  setState(() {
                    selectedIndex = 0;
                  });
                },
              ),
              const SizedBox(width: 50),
              ChoseModeOptions(
                assetIcon: AppVectors.sun,
                title: 'Light Mode',
                selected: selectedIndex == 1,
                onTap: () {
                  context.read<ThemeCubit>().updateTheme(ThemeMode.light);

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
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) => const SignupOrSignin(),
                ),
              );
            },
            title: 'Continue',
          ),
        ],
      ),
    );
  }
}
