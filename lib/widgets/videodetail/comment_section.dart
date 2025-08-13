import 'package:flutter/material.dart';
import '../common/placeholder_container.dart';

class CommentSection extends StatelessWidget {
  const CommentSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PlaceholderContainer(
          width: MediaQuery.of(context).size.width * 0.6,
          height: 25,
          color: Color.fromRGBO(121, 121, 121, 1),
          borderRadius: BorderRadius.circular(2),
        ),
        SizedBox(height: 23),
        PlaceholderContainer(
          width: double.infinity,
          height: 14,
          color: Color.fromRGBO(90, 90, 90, 1),
          borderRadius: BorderRadius.circular(2),
        ),
        SizedBox(height: 17),
        PlaceholderContainer(
          width: double.infinity,
          height: 14,
          color: Color.fromRGBO(90, 90, 90, 1),
          borderRadius: BorderRadius.circular(2),
        ),
      ],
    );
  }
}
