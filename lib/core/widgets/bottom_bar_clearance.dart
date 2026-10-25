import 'package:flutter/widgets.dart';

class BottomBarClearance extends StatelessWidget {
  const BottomBarClearance({super.key});

  static const double _base = 72 + 28 + 12 + 16;

  @override
  Widget build(BuildContext context) {
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    return SizedBox(height: _base + inset);
  }
}
