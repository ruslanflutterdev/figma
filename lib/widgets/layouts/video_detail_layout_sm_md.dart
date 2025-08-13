import 'package:flutter/material.dart';
import '../../utils/breakpoint.dart';
import '../common/video_player_placeholder.dart';
import '../videodetail/author_info_placeholder.dart';
import '../videodetail/card_list.dart';
import '../videodetail/comment_section.dart';

class VideoDetailLayoutSmMd extends StatelessWidget {
  const VideoDetailLayoutSmMd({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final breakpoint = Breakpoint.fromWidth(width);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: SizedBox(height: 16)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(child: VideoPlayerPlaceholder()),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 33)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(child: CommentSection()),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 36)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverToBoxAdapter(child: AuthorInfoPlaceholder()),
        ),
        SliverToBoxAdapter(child: SizedBox(height: 36)),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          sliver: CardList(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: switch (breakpoint) {
                Breakpoint.sm => 1,
                Breakpoint.md => 2,
                Breakpoint.lg => 3,
                Breakpoint.xl => 4,
                Breakpoint.xxl => 5,
                Breakpoint.xxxl => 6,
              },
              mainAxisExtent: MediaQuery.of(context).size.height * 0.2,
              crossAxisSpacing: 40,
              mainAxisSpacing: 28,
            ),
          ),
        ),
      ],
    );
  }
}
