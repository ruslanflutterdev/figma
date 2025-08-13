import 'package:flutter/material.dart';
import '../common/placeholder_container.dart';

class CardList extends StatelessWidget {
  const CardList({
    super.key,
    required this.gridDelegate,
    this.itemCount = 10,
    this.itemBuilder,
  });

  final SliverGridDelegate gridDelegate;
  final int itemCount;
  final Widget? Function(BuildContext, int)? itemBuilder;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: gridDelegate,
      itemCount: itemCount,
      itemBuilder: (context, index) {
        return itemBuilder?.call(context, index) ??
            PlaceholderContainer(
              width: double.infinity,
              height: double.infinity,
            );
      },
    );
  }
}
