import 'package:flutter/material.dart';


class VideoDetailLayout$Lg extends StatelessWidget {
  const VideoDetailLayout$Lg({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: SizedBox(height: 16)),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Color.fromRGBO(78, 78, 78, 1),
                    ),
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).width * 0.25,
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
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 33)),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(121, 121, 121, 1),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        width: MediaQuery.of(context).size.width * 0.6,
                        height: 25,
                      ),
                      SizedBox(height: 23),
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(90, 90, 90, 1),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        width: double.infinity,
                        height: 14,
                      ),
                      SizedBox(height: 17),
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(90, 90, 90, 1),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        width: double.infinity,
                        height: 14,
                      ),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: 36)),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverToBoxAdapter(
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Color.fromRGBO(78, 78, 78, 1),
                          shape: BoxShape.circle,
                        ),
                        width: 53,
                        height: 53,
                      ),
                      SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(121, 121, 121, 1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                              width: 123,
                              height: 14,
                            ),
                            SizedBox(height: 11),
                            Container(
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(90, 90, 90, 1),
                                borderRadius: BorderRadius.circular(2),
                              ),
                              width: 64,
                              height: 14,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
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
                padding: EdgeInsets.all(40).copyWith(top: 16),
                sliver: SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    mainAxisExtent: 200,
                    crossAxisSpacing: 40,
                    mainAxisSpacing: 28,
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Color.fromRGBO(78, 78, 78, 1),
                      ),
                      width: double.infinity,
                      height: double.infinity,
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
