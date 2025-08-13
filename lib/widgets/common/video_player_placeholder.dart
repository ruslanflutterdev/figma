import 'package:figma/widgets/common/placeholder_container.dart';
import 'package:flutter/material.dart';

class VideoPlayerPlaceholder extends StatelessWidget {
  const VideoPlayerPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return PlaceholderContainer(
      width: double.infinity,
      height: MediaQuery.sizeOf(context).width * 0.25,
      color: Color.fromRGBO(78, 78, 78, 1),
      child: Center(
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Color.fromRGBO(55, 55, 55, 1),
          ),
          width: MediaQuery.sizeOf(context).width * 0.2,
          padding: EdgeInsets.all(16),
          child: Icon(
            Icons.play_arrow_rounded,
            color: Color.fromRGBO(206, 206, 206, 1),
            size: 40,
          ),
        ),
      ),
    );
  }
}
