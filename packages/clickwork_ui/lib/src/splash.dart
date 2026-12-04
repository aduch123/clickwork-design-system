import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'foundations.dart';

class ConnectionSplash extends StatefulWidget {
  const ConnectionSplash({super.key, required this.onComplete, this.reducedMotion=false});
  final VoidCallback onComplete;
  final bool reducedMotion;
  @override State<ConnectionSplash> createState()=>_ConnectionSplashState();
}
class _ConnectionSplashState extends State<ConnectionSplash> with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  @override void initState(){super.initState();controller=AnimationController(vsync:this,duration:Duration(milliseconds:widget.reducedMotion?180:3200));controller.addStatusListener((s){if(s==AnimationStatus.completed&&mounted)widget.onComplete();});controller.forward();}
  @override void dispose(){controller.dispose();super.dispose();}
  double phase(double seconds,double start,double end)=>Curves.easeInOutCubic.transform(((seconds-start)/(end-start)).clamp(0.0,1.0).toDouble());
  @override Widget build(BuildContext context)=>LayoutBuilder(builder:(context,bounds){
    final w=bounds.maxWidth,h=bounds.maxHeight;
    final disc=math.min(230.0,math.min(w*.57,h*.30));
    final center=Offset(w/2,h*.414);
    final mark=disc*.78;
    final titleSize=math.min(48.0,math.min(w*.11,h*.085));
    final titleY=center.dy+disc/2+(h<450?10:22);
    return AnimatedBuilder(animation:controller,builder:(context,child){
      final t=widget.reducedMotion?3.2:controller.value*3.2;
      final intro=phase(t,0,.4),join=phase(t,.4,1.3),bridge=phase(t,1.1,1.8),word=phase(t,1.3,1.9),depart=phase(t,2.5,3.2);
      final backdrop=1-phase(t,2.5,3.08),decoration=1-phase(t,2.5,2.72);
      final logoCenter=Offset.lerp(center,const Offset(31,40),depart)!;
      final logoSize=mark+(28-mark)*depart;
      final startStyle=CW.text(titleSize,displayFace:true,color:CW.ivory,weight:FontWeight.w700,tracking:-2);
      final endStyle=CW.text(23,displayFace:true,color:CW.petrol,weight:FontWeight.w700,tracking:-1);
      final painter=TextPainter(text:TextSpan(text:'ClickWork',style:startStyle),textDirection:TextDirection.ltr)..layout();
      final nameOrigin=Offset.lerp(Offset((w-painter.width)/2,titleY),const Offset(52,26),depart)!;
      painter.dispose();
      // Header brand coordinates are shared with the playground's header.
      return Semantics(label:'Preparing your ClickWork workspace',liveRegion:true,child:ExcludeSemantics(child:Stack(fit:StackFit.expand,children:[
        Opacity(opacity:backdrop,child:const ColoredBox(color:CW.petrol)),
        Opacity(opacity:intro*decoration,child:const CustomPaint(painter:SplashArt())),
        Positioned(top:math.min(54.0,h*.06),left:28,right:28,child:Opacity(opacity:intro*decoration,child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Expanded(child:Text('WORK & OPPORTUNITY',maxLines:2,overflow:TextOverflow.ellipsis,style:CW.text(10,weight:FontWeight.w600,color:CW.mint,tracking:1.5))),const SizedBox(width:12),Flexible(child:Text('• ETHIOPIA',textAlign:TextAlign.end,maxLines:2,overflow:TextOverflow.ellipsis,style:CW.text(10,weight:FontWeight.w600,color:CW.mint,tracking:1.5)))]))),
        Positioned(left:center.dx-disc/2,top:center.dy-disc/2,width:disc,height:disc,child:Opacity(opacity:phase(t,.1,1)*decoration,child:DecoratedBox(decoration:BoxDecoration(shape:BoxShape.circle,color:CW.ivory,border:Border.all(color: CW.line,width:2),boxShadow:const [BoxShadow(color:Color(0x55001c1e),blurRadius:32)])))),
        Positioned(left:logoCenter.dx-logoSize/2,top:logoCenter.dy-logoSize/2,width:logoSize,height:logoSize,child:t>=1.88?Image.asset('assets/clickwork-symbol.png',package:'clickwork_ui'):Stack(fit:StackFit.expand,children:[Transform.translate(offset:Offset(-32*(1-join),0),child:Opacity(opacity:phase(t,.2,.7),child:Image.asset('assets/splash-left.png',package:'clickwork_ui'))),Transform.translate(offset:Offset(32*(1-join),0),child:Opacity(opacity:phase(t,.2,.7),child:Image.asset('assets/splash-right.png',package:'clickwork_ui'))),Opacity(opacity:bridge,child:Image.asset('assets/splash-bridge.png',package:'clickwork_ui'))])),
        Positioned(left:nameOrigin.dx,top:nameOrigin.dy,child:Opacity(opacity:word,child:Text('ClickWork',style:TextStyle.lerp(startStyle,endStyle,depart)))),
        Positioned(left:12,right:12,top:titleY+titleSize+8,child:Opacity(opacity:word*decoration,child:Text('Where people and opportunity meet.',textAlign:TextAlign.center,style:CW.text(13,color:const Color(0xffc2ded4))))),
        Positioned(left:0,right:0,bottom:math.min(96.0,h*.11),child:Opacity(opacity:phase(t,.6,1.1)*decoration,child:Column(mainAxisSize:MainAxisSize.min,children:[Row(mainAxisAlignment:MainAxisAlignment.center,children:[for(final col in [CW.mint,CW.mint,CW.amber])Container(width:17,height:3,margin:const EdgeInsets.symmetric(horizontal:3),decoration:BoxDecoration(color:col,borderRadius:BorderRadius.circular(3)))]),const SizedBox(height:11),Text('Preparing your workspace',style:CW.text(10,color:const Color(0xffd6e8df),tracking:.6))])))
      ])));
    });
  });
}
class SplashArt extends CustomPainter {
  const SplashArt();
  @override void paint(Canvas c,Size s){
    c.save();c.scale(s.width/390,s.height/844);
    void fill(Path p,Color color)=>c.drawPath(p,Paint()..color=color);
    fill(Path()..moveTo(177,-100)..lineTo(488,-100)..lineTo(488,343)..cubicTo(430,298,374,269,316,222)..cubicTo(220,145,172,46,177,-100)..close(),CW.jade);
    final line=Paint()..style=PaintingStyle.stroke..strokeWidth=1..color=const Color(0x26a6e8c8);
    for(final x in [222.0,248.0,276.0]){c.drawPath(Path()..moveTo(x,-32)..cubicTo(x-17,93,x+66,197,443+(x-222)*.3,280-(x-222)),line);}
    fill(Path()..moveTo(-95,703)..cubicTo(32,650,81,688,164,751)..cubicTo(244,810,294,837,430,799)..lineTo(430,913)..lineTo(-95,913)..close(),CW.jade);
    fill(Path()..moveTo(-66,769)..cubicTo(28,699,84,723,149,772)..cubicTo(221,827,286,866,437,817)..lineTo(450,859)..cubicTo(302,920,227,884,119,813)..cubicTo(55,771,13,785,-66,846)..close(),CW.mint);
    fill(Path()..moveTo(-36,824)..cubicTo(29,793,70,806,123,844)..lineTo(104,873)..cubicTo(50,841,11,842,-36,863)..close(),CW.amber);
    c.drawPath(Path()..moveTo(-22,587)..cubicTo(44,608,50,656,107,679)..cubicTo(184,710,242,659,327,682)..cubicTo(367,693,395,719,421,738),line);c.restore();
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
