import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProfileImage extends StatelessWidget {
  final File? imageFile;
  final Uint8List? imageBytes;
  final double radius;
  final String placeholderSvgPath;

  const ProfileImage({
    super.key,
    this.imageFile,
    this.imageBytes,
    required this.radius,
    required this.placeholderSvgPath,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;

    if (imageFile != null) {
      imageWidget = ClipOval(
        child: Image.file(
          imageFile!,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
        ),
      );
    } else if (imageBytes != null) {
      imageWidget = ClipOval(
        child: Image.memory(
          imageBytes!,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
        ),
      );
    } else {
      imageWidget = ClipOval(
        child: SvgPicture.asset(
          placeholderSvgPath,
          width: radius * 2,
          height: radius * 2,
          fit: BoxFit.cover,
        ),
      );
    }

    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: imageWidget,
    );
  }
}
