import 'package:flutter/material.dart';
import '../utils/breakpoint.dart';
import '../widgets/layouts/video_detail_layout_lg.dart';
import '../widgets/layouts/video_detail_layout_sm_md.dart';


class VideoDetailScreen extends StatelessWidget {
  const VideoDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final breakpoint = Breakpoint.fromWidth(width);

    return Scaffold(
      backgroundColor: const Color.fromRGBO(53, 53, 53, 1),
      body: switch (breakpoint) {
        Breakpoint.sm || Breakpoint.md => const VideoDetailLayoutSmMd(),
        Breakpoint.lg => const VideoDetailLayoutLg(),
      },
    );
  }
}
