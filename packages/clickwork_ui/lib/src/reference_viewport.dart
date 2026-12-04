import 'dart:math' as math;
import 'package:flutter/material.dart';

/// V17/V18 CSS viewport rules in logical pixels.
abstract final class ReferenceViewport {
  static bool tablet(double width)=>width>=720;
  static bool expanded(double width)=>width>=431&&width<720;
  static bool landscapeShort(Size size)=>size.height<=500&&size.width>size.height;
  static double horizontal(double width){
    if(width<360)return 12;
    if(width<431)return 17;
    if(width<720)return math.max(0.0,(width-600)/2)+(width*.04).clamp(20.0,28.0).toDouble();
    return math.max(0.0,(width-1240)/2)+(width*.04).clamp(24.0,54.0).toDouble();
  }
  static double top(Size size)=>landscapeShort(size)?12:tablet(size.width)?26:19;
  static double bottom(Size size)=>landscapeShort(size)?72:106;
  static double dockWidth(Size size)=>landscapeShort(size)?560:tablet(size.width)?640:expanded(size.width)?530:size.width;
  static double dockBottom(Size size)=>landscapeShort(size)?6:tablet(size.width)?14:12;
  static int columns(double width)=>width>=1050?3:width>=720?2:1;
  static double columnGap(double width)=>width>=1050?18:width>=720?16:12;
  static double featureGap(double width)=>width>=1050?34:22;
  static double featureFraction(double width)=>width>=1050?1.15/2.15:1.12/2.12;
  static int feedColumns(double width,double available,{required bool largeText}){
    if(!largeText)return columns(width);
    return math.max(1,((available+columnGap(width))/(340+columnGap(width))).floor());
  }
}
