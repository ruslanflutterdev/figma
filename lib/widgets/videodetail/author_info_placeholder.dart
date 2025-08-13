import 'package:flutter/material.dart';
import '../common/placeholder_container.dart';

class AuthorInfoPlaceholder extends StatelessWidget {
  const AuthorInfoPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        PlaceholderContainer(width: 53, height: 53, shape: BoxShape.circle),
        SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlaceholderContainer(
                width: 123,
                height: 14,
                color: Color.fromRGBO(121, 121, 121, 1),
                borderRadius: BorderRadius.circular(2),
              ),
              SizedBox(height: 11),
              PlaceholderContainer(
                width: 64,
                height: 14,
                color: Color.fromRGBO(90, 90, 90, 1),
                borderRadius: BorderRadius.circular(2),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
