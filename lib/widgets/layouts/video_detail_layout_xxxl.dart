import 'package:flutter/material.dart';
import '../common/placeholder_container.dart';
import '../common/video_player_placeholder.dart';
import '../videodetail/author_info_placeholder.dart';
import '../videodetail/card_list.dart';
import '../videodetail/comment_section.dart';

class VideoDetailLayoutXxxl extends StatelessWidget {
  const VideoDetailLayoutXxxl({super.key});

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
          width: 500,
          child: CustomScrollView(
            slivers: [
              SliverPadding(
                padding:  EdgeInsets.all(40).copyWith(top: 16),
                sliver: CardList(
                  gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: 200,
                    crossAxisSpacing: 40,
                    mainAxisSpacing: 28,
                  ),
                  itemBuilder: (context, index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         PlaceholderContainer(
                          width: 150,
                          height: double.infinity,
                          color: Color.fromRGBO(78, 78, 78, 1),
                        ),
                         SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              PlaceholderContainer(
                                width: double.infinity,
                                height: 14,
                                color:  Color.fromRGBO(121, 121, 121, 1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                               SizedBox(height: 8),
                              PlaceholderContainer(
                                width: double.infinity,
                                height: 14,
                                color:  Color.fromRGBO(90, 90, 90, 1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                               SizedBox(height: 8),
                              PlaceholderContainer(
                                width: double.infinity,
                                height: 14,
                                color:  Color.fromRGBO(90, 90, 90, 1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
