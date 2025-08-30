import 'package:flutter/material.dart';

class Imagewidget extends StatelessWidget {
  const Imagewidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Image(
      image: NetworkImage(
        'https://media.evo.co.uk/image/private/s--zI-QG1m1--/f_auto,t_content-image-wide@1/v1556260678/evo/images/dir_680/car_photo_340075.jpg',
      ),
    );
  }
}
