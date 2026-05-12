import 'package:flutter/material.dart';
import '../theme.dart';

enum TagType { primary, accent, success, error, teal }

class TagWidget extends StatelessWidget {
  final String text;
  final TagType type;

  const TagWidget({
    super.key,
    required this.text,
    this.type = TagType.primary,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (type) {
      case TagType.primary:
        bgColor = AfrisphereTheme.pl;
        textColor = AfrisphereTheme.p1;
        break;
      case TagType.accent:
        bgColor = AfrisphereTheme.al;
        textColor = AfrisphereTheme.ad;
        break;
      case TagType.success:
        bgColor = AfrisphereTheme.gl;
        textColor = AfrisphereTheme.g1;
        break;
      case TagType.error:
        bgColor = AfrisphereTheme.rl;
        textColor = AfrisphereTheme.r1;
        break;
      case TagType.teal:
        bgColor = AfrisphereTheme.tl;
        textColor = AfrisphereTheme.t1;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
