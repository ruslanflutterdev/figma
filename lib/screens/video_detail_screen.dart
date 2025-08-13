import 'package:flutter/material.dart';
import '../utils/breakpoint.dart';
import '../widgets/layouts/video_detail_layout_lg.dart';
import '../widgets/layouts/video_detail_layout_sm_md.dart';
import '../widgets/layouts/video_detail_layout_xl.dart';
import '../widgets/layouts/video_detail_layout_xxl.dart';
import '../widgets/layouts/video_detail_layout_xxxl.dart';

class VideoDetailScreen extends StatelessWidget {
  const VideoDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final breakpoint = Breakpoint.fromWidth(width);

    return Scaffold(
      backgroundColor: Color.fromRGBO(53, 53, 53, 1),
      body: switch (breakpoint) {
        Breakpoint.sm || Breakpoint.md => VideoDetailLayoutSmMd(),
        Breakpoint.lg => VideoDetailLayoutLg(),
        Breakpoint.xl => VideoDetailLayoutXl(),
        Breakpoint.xxl => VideoDetailLayoutXxl(),
        Breakpoint.xxxl => VideoDetailLayoutXxxl(),
      },
    );
  }
}
