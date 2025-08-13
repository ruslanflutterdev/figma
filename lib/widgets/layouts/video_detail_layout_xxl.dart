import 'package:flutter/material.dart';
import '../common/video_player_placeholder.dart';
import '../videodetail/author_info_placeholder.dart';
import '../videodetail/card_list.dart';
import '../videodetail/comment_section.dart';

class VideoDetailLayoutXxl extends StatelessWidget {
  const VideoDetailLayoutXxl({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
               SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverPadding(
                padding:  EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    child:  VideoPlayerPlaceholder(),
                  ),
                ),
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
            ],
          ),
        ),
        SizedBox(
          width: 370,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding:  EdgeInsets.all(40).copyWith(top: 16),
                sliver:  CardList(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: 200,
                    crossAxisSpacing: 40,
                    mainAxisSpacing: 28,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
