import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'features/home/presentation/view/coffe_screen.dart';

class StreamWidget extends StatelessWidget {
  const StreamWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: CoffeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
