import 'package:flutter/material.dart';
import '../../../../core/widgets/loader_widget.dart';

class DashboardLoading extends StatelessWidget {
  const DashboardLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            loaderWidget(msgLoading: 'Loading dashboard...'),
          ],
        ),
      ),
    );
  }
}
