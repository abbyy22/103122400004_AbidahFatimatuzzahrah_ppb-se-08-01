import 'package:flutter/material.dart';

void main() {
    runApp(const MyApp());
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override Widget build(BuildContext context) {
        return MaterialApp(
                            debugShowCheckedModeBanner : false,
                            home : Scaffold(appBar : AppBar(
                        toolbarHeight : 70,
                        title : Row(mainAxisAlignment : MainAxisAlignment.spaceBetween, children : [
                    const CircleAvatar(radius : 20, backgroundColor : Colors.blue,),
                        Column(
                                crossAxisAlignment : CrossAxisAlignment.end,
                                mainAxisSize : MainAxisSize.min,
                                children : const [Text(
                                        'Welcome,',
                                        style : TextStyle(fontSize : 16, fontWeight : FontWeight.bold, color : Colors.purple,),
                                    ), Text('103122400004 - Abidah Fatimatuzzahrah',
                                            style : TextStyle(fontSize : 12, color : Colors.grey,),)],
                            )
                        ],),
                    ), body : Align(alignment : Alignment.bottomCenter, child : Padding(
                                padding : const EdgeInsets.only(bottom : 20.0),
                                child : Container(width : 120, height : 120, decoration : BoxDecoration(
                                    borderRadius : BorderRadius.circular(16),
                                    gradient : const LinearGradient(colors : [
                                        Colors.blue, Colors.purpleAccent
                                    ], begin : Alignment.bottomLeft, end : Alignment.topRight,),
                                ),),
                            ),),),
                        );
                    }
                }