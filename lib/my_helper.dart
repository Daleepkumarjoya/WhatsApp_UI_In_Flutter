import 'package:flutter/material.dart';

class MyHelper {
  static CustomButton(
      {required VoidCallback callback, required String buttonname}) {
    return SizedBox(
      height: 45,
      width: 350,
      child: ElevatedButton(
          onPressed: () {
            callback();
          },style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(40)
      )),
          child: Text(
            buttonname,
            style: TextStyle(fontSize: 14, color: Colors.white),
          ),),
    );
  }

  static CustomText(
      {required String text,
        required double height,
        Color? color,
        FontWeight? fontweight}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: height,
          color: color ?? Color(0xFF5E5E5E),
          fontWeight: fontweight),
    );
  }

  static CustomContainer({required TextEditingController cont}){
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xffd9d9d9)
      ),
      child: Padding(padding: EdgeInsets.all(8),child: TextField(
        controller: cont,
        decoration: InputDecoration(
          border: InputBorder.none,
        ),
      ),)
    );
  }
}


