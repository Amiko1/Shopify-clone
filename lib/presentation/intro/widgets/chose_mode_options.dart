import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:musicapp/core/configs/theme/app_colors.dart';

class ChoseModeOptions extends StatelessWidget {
  final String assetIcon;
  final String title;
  final VoidCallback onTap;
  final bool selected;

  const ChoseModeOptions({
    required this.assetIcon,
    required this.title,
    required this.onTap,
    this.selected = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: ClipOval(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 80,
                  width: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        selected
                            ? const Color(0xff4CAF50).withValues(alpha: 0.5)
                            : const Color(0xff30393C).withValues(alpha: 0.5),
                    border:
                        selected
                            ? Border.all(color: Colors.white, width: 3)
                            : null,
                  ),
                ),
                SvgPicture.asset(assetIcon, fit: BoxFit.none),
                if (selected)
                  const Positioned(
                    bottom: 6,
                    right: 6,
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 15),
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 17,
            color: selected ? Colors.white : AppColors.grey,
          ),
        ),
      ],
    );
  }
}
