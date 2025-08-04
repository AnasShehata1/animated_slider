import 'package:flutter/material.dart';

import '../models/item_model.dart';
import '../widget/slider_container.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        physics: NeverScrollableScrollPhysics(),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return SliderContainer(item: items[index]);
        },
      ),
    );
  }
}
