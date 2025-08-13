import 'package:figma/widgets/video_detail_layout_sm_md.dart';
import 'package:flutter/material.dart';

import '../widgets/video_detail_layout_lg.dart';

class VideoDetailScreen extends StatelessWidget {
  const VideoDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final breakpoint = Breakpoint.fromWidth(width);
    return Scaffold(
      backgroundColor: Color.fromRGBO(53, 53, 53, 1),
      body: switch (breakpoint) {
        Breakpoint.sm || Breakpoint.md => VideoDetailLayout$SmMd(),
        Breakpoint.lg => VideoDetailLayout$Lg(),
      },
    );
  }
}

enum Breakpoint {
  sm(width: 0),
  md(width: 500),
  lg(width: 900);

  final double width;

  const Breakpoint({required this.width});

  static Breakpoint fromWidth(double width) {
    return values.reversed.firstWhere((breakpoint) {
      return breakpoint.width <= width;
    }, orElse: () => sm);
  }
}
