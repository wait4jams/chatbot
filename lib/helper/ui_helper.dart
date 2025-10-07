import 'dart:ui';

import 'package:flutter/material.dart';

class AppColor{
  static Color mainBlack=Color(0xff101010);
  static Color greyBlack=Color(0xff424040);
  static Color secondaryBlack=Color(0xff1f2023);
}
TextStyle mTextStyle16({Color mColor=Colors.black,mFontWeight=FontWeight.normal}){
  return TextStyle(
    fontSize: 16,
    color: mColor,
    fontWeight: mFontWeight,
    fontFamily: "mainFont"
  );
}
TextStyle mTextStyle12({Color mColor=Colors.black,mFontWeight=FontWeight.normal}){
  return TextStyle(
      fontSize: 12,
      color: mColor,
      fontWeight: mFontWeight,
      fontFamily: "mainFont"
  );
}
TextStyle mTextStyle10({Color mColor=Colors.black,mFontWeight=FontWeight.normal}){
  return TextStyle(
      fontSize: 10,
      color: mColor,
      fontWeight: mFontWeight,
      fontFamily: "mainFont"
  );
}
TextStyle mTextStyle22({Color mColor=Colors.black,mFontWeight=FontWeight.normal}){
  return TextStyle(
      fontSize: 22,
      color: mColor,
      fontWeight: mFontWeight,
      fontFamily: "mainFont"
  );
}