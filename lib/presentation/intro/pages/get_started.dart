import 'package:flutter/material.dart';
import 'package:musicapp/presentation/intro/widgets/get_started_background.dart';
import 'package:musicapp/presentation/intro/widgets/get_started_content.dart';

class GetStartedPage extends StatelessWidget {
  const GetStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const GetStartedBackground(),
          Container(color: Colors.black.withAlpha(38)),
          GetStartedContent(),
        ],
      ),
    );
  }
}
