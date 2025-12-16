import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePage extends ConsumerWidget {
  static const String path = '/home';
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: .all(8.r),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  Expanded(
                    flex: 8,
                    child: ListTile(
                      leading: CircleAvatar(
                        radius: 24.r,
                        backgroundImage: Image.asset(
                          'assets/images/profile.png',
                        ).image,
                      ),

                      title: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Good morning",
                            style: theme.textTheme.bodySmall,
                          ),
                          Text(
                            "Mohammad Rafi",
                            style: theme.textTheme.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton.outlined(
                    onPressed: () {},
                    icon: Icon(Icons.notifications_on_outlined),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
