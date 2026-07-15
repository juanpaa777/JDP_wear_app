import 'package:flutter/material.dart';

class SafeScroll extends StatelessWidget {
  final Widget child;
  final double topSpacing;
  final double bottomSpacing;
  final double horizontalSpacing;
  final ScrollController? scrollController;

  const SafeScroll({
    super.key,
    required this.child,
    this.topSpacing = 0.2,
    this.bottomSpacing = 0.12,
    this.horizontalSpacing = 0.09,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      controller: scrollController,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        bottom: size.height * topSpacing,
        top: size.height * bottomSpacing,
        left: size.width * horizontalSpacing,
        right: size.width * horizontalSpacing,
      ),
      child: child,
    );
  }
}
