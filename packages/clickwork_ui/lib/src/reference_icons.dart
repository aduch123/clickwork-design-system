import 'package:flutter/material.dart';

/// Outline symbols ported from the locked V22 24-unit viewBox.
class ReferenceIcon extends StatelessWidget {
  const ReferenceIcon(this.name, {super.key, this.size = 22, required this.color, this.filled = false});
  final String name;
  final double size;
  final Color color;
  final bool filled;
  @override
  Widget build(BuildContext context) => SizedBox.square(dimension:size,child:CustomPaint(painter:_ReferenceIconPainter(name,color,filled)));
}
class _ReferenceIconPainter extends CustomPainter {
  const _ReferenceIconPainter(this.name,this.color,this.filled);
  final String name; final Color color; final bool filled;
  @override void paint(Canvas canvas,Size size) {
    canvas.save();canvas.scale(size.width/24,size.height/24);
    final p=Paint()..color=color..style=PaintingStyle.stroke..strokeWidth=1.8..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round;
    void path(Path x)=>canvas.drawPath(x,p);
    void rr(double x,double y,double w,double h,double r)=>canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x,y,w,h),Radius.circular(r)),p);
    switch(name) {
      case 'home': path(Path()..moveTo(3,10)..lineTo(12,3)..lineTo(21,10)..lineTo(21,20)..lineTo(15,20)..lineTo(15,14)..lineTo(9,14)..lineTo(9,20)..lineTo(3,20)..close()); break;
      case 'search': canvas.drawCircle(const Offset(10.5,10.5),6.5,p);path(Path()..moveTo(16,16)..lineTo(20,20));break;
      case 'work':rr(3,7,18,13,2);path(Path()..moveTo(8,7)..lineTo(8,4)..lineTo(16,4)..lineTo(16,7)..moveTo(3,12)..lineTo(21,12)..moveTo(10,12)..lineTo(10,15)..lineTo(14,15)..lineTo(14,12));break;
      case 'chat':path(Path()..moveTo(20,11)..arcToPoint(const Offset(12,19),radius:const Radius.circular(8))..lineTo(4,19)..lineTo(6,15)..arcToPoint(const Offset(20,11),radius:const Radius.circular(8),largeArc:true)..close());path(Path()..moveTo(9,10)..lineTo(15,10)..moveTo(9,13)..lineTo(13,13));break;
      case 'person':canvas.drawCircle(const Offset(12,7),4,p);path(Path()..moveTo(4,21)..lineTo(4,19)..arcToPoint(const Offset(20,19),radius:const Radius.circular(8))..lineTo(20,21));break;
      case 'bell':path(Path()..moveTo(18,8)..arcToPoint(const Offset(6,8),radius:const Radius.circular(6),clockwise:false)..cubicTo(6,15,3,15,3,17)..lineTo(21,17)..cubicTo(21,15,18,15,18,8)..moveTo(10,21)..lineTo(14,21));break;
      case 'pin':path(Path()..moveTo(20,10)..cubicTo(20,15,12,21,12,21)..cubicTo(12,21,4,15,4,10)..arcToPoint(const Offset(20,10),radius:const Radius.circular(8),clockwise:true)..close());canvas.drawCircle(const Offset(12,10),2.5,p);break;
      case 'filter':path(Path()..moveTo(3,6)..lineTo(21,6)..moveTo(3,12)..lineTo(21,12)..moveTo(3,18)..lineTo(21,18)..moveTo(8,3)..lineTo(8,9)..moveTo(16,9)..lineTo(16,15)..moveTo(10,15)..lineTo(10,21));break;
      case 'arrow':path(Path()..moveTo(5,19)..lineTo(19,5)..moveTo(8,5)..lineTo(19,5)..lineTo(19,16));break;
      case 'down':path(Path()..moveTo(6,9)..lineTo(12,15)..lineTo(18,9));break;
      case 'chevron':path(Path()..moveTo(9,5)..lineTo(16,12)..lineTo(9,19));break;
      case 'previous':path(Path()..moveTo(15,5)..lineTo(8,12)..lineTo(15,19));break;
      case 'bookmark':if(filled)p.style=PaintingStyle.fill;path(Path()..moveTo(6,4)..lineTo(18,4)..lineTo(18,20)..lineTo(12,16)..lineTo(6,20)..close());break;
      case 'calendar':rr(4,6,16,15,3);path(Path()..moveTo(8,3)..lineTo(8,9)..moveTo(16,3)..lineTo(16,9)..moveTo(4,11)..lineTo(20,11));break;
      case 'clock':canvas.drawCircle(const Offset(12,12),9,p);path(Path()..moveTo(12,6)..lineTo(12,12)..lineTo(16,14));break;
      case 'check':path(Path()..moveTo(5,12)..lineTo(9,16)..lineTo(19,6));break;
      default:canvas.drawCircle(const Offset(12,12),9,p);canvas.drawOval(const Rect.fromLTWH(8,3,8,18),p);path(Path()..moveTo(3,12)..lineTo(21,12));
    }
    canvas.restore();
  }
  @override bool shouldRepaint(covariant _ReferenceIconPainter oldDelegate)=>name!=oldDelegate.name||color!=oldDelegate.color||filled!=oldDelegate.filled;
}
