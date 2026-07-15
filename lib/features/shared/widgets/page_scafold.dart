import 'package:flutter/material.dart';

class PageScafold extends StatelessWidget {
  final String? title;
  final IconData? titleIcon;
  final Color? titleColor;
  final Widget body;

  const PageScafold({
    super.key,
    this.title,
    this.titleIcon,
    this.titleColor,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            if (title != null)
              Padding(
                padding: const EdgeInsets.only(top: 10, bottom: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (titleIcon != null) ...[
                      Icon(titleIcon, size: 16, color: titleColor),

                      const SizedBox(width: 5),
                    ],
                    Text(title!, textAlign: TextAlign.center),
                  ],
                ),
              ),
            Expanded(child: body),
          ],
        ),
      ),
    );
  }
}
