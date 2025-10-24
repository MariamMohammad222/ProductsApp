import 'package:flutter/material.dart';

class CustomImage extends StatelessWidget {

   CustomImage({super.key, required this.image, required this.text});
  final String image;
  final String text;

  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('$image'),
              fit: BoxFit.fill
              ,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        Positioned(
          bottom: 10,
          left: 10,
          child: 
             Text(
              '$text',
              style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
            ),
          
        ),
      ],
    );
  }
}