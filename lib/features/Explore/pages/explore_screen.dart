import 'package:flutter/material.dart';
import 'package:nectar_application/features/Explore/widgets/explore_builder.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Find Products'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: Column(
          children: [
            SizedBox(height: 10),
            Expanded(
              child: SingleChildScrollView(
                child: Column(children: [ExploreBuilder()]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
