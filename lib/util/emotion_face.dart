 import 'package:flutter/material.dart';

class Emoticonface extends StatelessWidget {
   final String emoticonFace;
   const Emoticonface({
     Key?key,
     required this.emoticonFace,

   }): super(key: key);

   @override
   Widget build(BuildContext context) {
     return  Container(
       decoration: BoxDecoration(
         borderRadius: BorderRadius.circular(12),
         color: Colors.blue[600],
       ),
       padding: EdgeInsets.all(16),
       child: Center(
         child: Text(emoticonFace,
            style: TextStyle(color: Colors.white,fontSize: 25),
       ),
     ));
   }
 }
 // Container(
 // padding: EdgeInsets.all(16),
 // decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
 // color: Colors.white),
 // child: Row(
 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
 // children: [
 // Row(
 // children: [
 // Icon(Icons.favorite),
 // SizedBox(width: 15,),
 // Column(
 // crossAxisAlignment: CrossAxisAlignment.start,
 // children: [
 // Text('Double Exercise', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),),
 // SizedBox(height: 5,),
 // Text('15 Exercises'),
 // ],
 // ),
 // ],
 // ),
 // Icon(Icons.more_horiz),
 // ],
 // ),
 // ),
 // SizedBox(height: 20,),
 // Container(
 // padding: EdgeInsets.all(16),
 // decoration: BoxDecoration(
 // borderRadius: BorderRadius.circular(12),
 // color: Colors.white,
 // ),
 // child: Row(
 // mainAxisAlignment: MainAxisAlignment.spaceBetween,
 // children: [
 // Row(
 // children: [
 // Icon(Icons.favorite),
 // SizedBox(width: 15,),
 // Column(
 // crossAxisAlignment: CrossAxisAlignment.start,
 // children: [
 // Text('Final Exercise',style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),),
 // Text('12 Exercises'),
 // ],
 // ),
 // ],
 // ),
 // Icon(Icons.more_horiz),
 // ],
 // ),
 // )