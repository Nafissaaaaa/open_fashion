import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({super.key, 
  required this.text, 
   this.size =16,
    this.weight= FontWeight.normal,
     this.color= Colors.white, 
     this.max =1,
      this.height = 1
      , this.spacing = 1,
    });

  final String text;
  final double size;
  final FontWeight weight;
  final Color color;
  final int max;
  final double height ;
    final double spacing;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: max,
      style: TextStyle(
        color: color,
        fontSize: size,
        fontWeight: weight,
       height:height ,
       letterSpacing: spacing,
       overflow: TextOverflow.ellipsis,
    
        fontFamily: "TenorSans",
      ),
    );
  }
}
