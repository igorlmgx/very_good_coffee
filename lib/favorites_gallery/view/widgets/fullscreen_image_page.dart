import 'dart:io';

import 'package:flutter/material.dart';

class FullscreenImagePage extends StatelessWidget {
  const FullscreenImagePage({required this.imagePath, super.key});

  final String imagePath;

  static Route<void> route(String imagePath) {
    return MaterialPageRoute<void>(
      builder: (_) => FullscreenImagePage(imagePath: imagePath),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: InteractiveViewer(
          clipBehavior: Clip.none,
          child: Image.file(
            File(imagePath),
          ),
        ),
      ),
    );
  }
}
