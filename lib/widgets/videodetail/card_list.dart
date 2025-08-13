import 'package:flutter/material.dart';
import '../common/placeholder_container.dart';

class CardList extends StatelessWidget {
  const CardList({super.key, required this.gridDelegate, this.itemCount = 10});

  final SliverGridDelegate gridDelegate;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: gridDelegate,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return PlaceholderContainer(
          width: double.infinity,
          height: double.infinity,
        );
      },
    );
  }
}
