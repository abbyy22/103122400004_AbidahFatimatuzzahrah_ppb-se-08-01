import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text('My Flutter App')),
        body: Center(
          child: buildIconFontAwesome(),
        ),
      ),
    );
  }

  Widget buildIconFontAwesome() {
    return Icon(
      FontAwesomeIcons.github,
      color: Colors.black,
      size: 50,
    );
  }

  Widget buildImage() {
    return Image.network(
      'https://upload.wikimedia.org/wikipedia/commons/9/93/BrianVickersAugust2006_%28cropped%29.jpg?utm_source=en.wikipedia.org&utm_campaign=imageinfo&utm_content=original',
      width: 200,
      height: 200,
      fit: BoxFit.cover,
    );
  }

  Widget buildBentukGambar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: buildImage(),
    );
  }

  Widget buildIcon() {
    return Icon(
      Icons.favorite,
      color: Colors.red,
      size: 50,
    );
  }
}