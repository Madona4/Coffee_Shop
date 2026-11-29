import 'package:flutter/cupertino.dart';

class BackgroundImage extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset('lib/assets/images/Coffe.png',fit: BoxFit.cover,errorBuilder: ((context, error, stackTrace) {
      return Container(color: const Color(0xff302017),);
    }),);
  }
}
