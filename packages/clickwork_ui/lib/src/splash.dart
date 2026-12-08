import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'foundations.dart';
import 'reference_locale.dart';
import 'reference_motion.dart';

/// V22 connection sequence. The supplied keys refer to the actual Home header.
class ConnectionSplash extends StatefulWidget {
  const ConnectionSplash({super.key,required this.onComplete,this.reducedMotion=false,
    this.logoTarget,this.wordTarget,this.handoff=true});
  final VoidCallback onComplete;
  final bool reducedMotion,handoff;
  final GlobalKey? logoTarget,wordTarget;
  @override State<ConnectionSplash> createState()=>_ConnectionSplashState();
}

double _phase(double time,double begin,double duration,[Curve curve=Curves.ease])=>
    curve.transform(((time-begin)/duration).clamp(0.0,1.0).toDouble());

class _ConnectionSplashState extends State<ConnectionSplash> with SingleTickerProviderStateMixin {
  final _surface=GlobalKey();
  late final AnimationController controller;
  @override void initState(){
    super.initState();
    controller=AnimationController(vsync:this,duration:Duration(milliseconds:widget.reducedMotion?180:3200))
      ..addStatusListener((s){if(s==AnimationStatus.completed&&mounted)widget.onComplete();})..forward();
  }
  @override void dispose(){controller.dispose();super.dispose();}
  Rect? _target(GlobalKey? key) {
    final object=key?.currentContext?.findRenderObject(), surface=_surface.currentContext?.findRenderObject();
    if(object is! RenderBox||surface is! RenderBox||!object.hasSize||!surface.hasSize)return null;
    final origin=surface.globalToLocal(object.localToGlobal(Offset.zero));
    final end=surface.globalToLocal(object.localToGlobal(object.size.bottomRight(Offset.zero)));
    return Rect.fromPoints(origin,end);
  }
  Size _measure(String text,TextStyle style,TextScaler scaler,double maxWidth) {
    final p=TextPainter(text:TextSpan(text:text,style:style),textDirection:TextDirection.ltr,textScaler:scaler)..layout(maxWidth:maxWidth);
    final size=p.size;p.dispose();return size;
  }
  Widget _asset(String name)=>Image.asset('assets/$name.png',package:'clickwork_ui',fit:BoxFit.contain);
  Widget _copy(double t,double delay,double duration,Widget child,{Curve curve=Curves.ease}) {
    final a=_phase(t,delay,duration,curve);
    return Opacity(opacity:a,child:Transform.translate(offset:Offset(0,9*(1-a)),child:child));
  }
  @override Widget build(BuildContext context)=>LayoutBuilder(builder:(context,bounds){
    final w=bounds.maxWidth,h=bounds.maxHeight,short=h<=540,landscape=h<=500&&w>h,tablet=w>=720;
    final scaler=MediaQuery.textScalerOf(context);
    final stage=landscape?math.min(w*.27,h*.26):short?math.min(w*.43,h*.28):
      tablet?math.min(250.0,math.min(w*.29,h*.30)):math.min(230.0,math.min(w*.57,h*.30));
    final nameSize=(w*.11).clamp(35.0,48.0).toDouble();
    final nameStyle=CW.text(nameSize,displayFace:true,color:CW.ivory,weight:FontWeight.w700,height:1.1,tracking:-.055*nameSize);
    final tagStyle=CW.text(13,color:const Color(0xffbbd9cf),height:1.45,tracking:.13);
    final nameMeasure=_measure('ClickWork',nameStyle,scaler,w-16);
    final tagWidth=math.min(260.0,w*.85);
    final tag=CwLocale.tr(context,'Where people and opportunity meet.');
    final tagMeasure=_measure(tag,CwLocale.localizedStyle(context,tag,tagStyle),scaler,tagWidth);
    final stageGap=landscape?9.0:short?12.0:22.0,tagGap=short?4.0:10.0;
    final coreHeight=stage+stageGap+nameMeasure.height+tagGap+tagMeasure.height;
    final stageTop=(h-coreHeight)/2-(short?0:h*.03);
    final mark=stage*.78,logoRect=Rect.fromLTWH((w-mark)/2,stageTop+(stage-mark)/2,mark,mark);
    final nameRect=Rect.fromLTWH((w-nameMeasure.width)/2,stageTop+stage+stageGap,nameMeasure.width,nameMeasure.height);
    final topInset=landscape?12.0:short?18.0:(h*.06).clamp(24.0,54.0).toDouble();
    final side=tablet?(w*.05).clamp(28.0,72.0).toDouble():28.0;
    final footer=landscape?22.0:short?42.0:(h*.11).clamp(50.0,96.0).toDouble();
    return SizedBox.expand(key:_surface,child:AnimatedBuilder(animation:controller,builder:(context,child){
      final t=widget.reducedMotion?2.5:controller.value*3.2;
      final leaving=widget.handoff&&!widget.reducedMotion&&t>=2.5;
      final raw=leaving?((t-2.5)/.7).clamp(0.0,1.0).toDouble():0.0;
      final eased=ReferenceMotion.handoff.transform(raw);
      final progress=eased<.35?eased/.35*.18:.18+(eased-.35)/.65*.82;
      final decorations=1-_phase(t,2.5,.2,Curves.easeOut)*(leaving?1:0);
      final scene=leaving?1-_phase(raw,.14,.68,Curves.easeInOut):1.0;
      final fallback=Rect.fromLTWH(w<360?12:17,19+(44-(w<360?25:30))/2,w<360?25:30,w<360?25:30);
      final destination=leaving?(_target(widget.logoTarget)??fallback):fallback;
      final wordDestination=leaving?(_target(widget.wordTarget)??Rect.fromLTWH(destination.right+5,27,nameRect.width*.5,nameRect.height*.5)):
        Rect.fromLTWH(destination.right+5,27,nameRect.width*.5,nameRect.height*.5);
      final flyLogo=Rect.lerp(logoRect,destination,progress)!;
      final wordOrigin=Offset.lerp(nameRect.topLeft,wordDestination.topLeft,progress)!;
      final wordScale=1+(wordDestination.height/nameRect.height-1)*progress;
      final color=eased<.35?Color.lerp(CW.ivory,CW.jade,eased/.35)!:Color.lerp(CW.jade,CW.petrol,(eased-.35)/.65)!;
      final discPhase=_phase(t,.10,.9,const Cubic(.16,1,.3,1));
      final orbitPhase=_phase(t,.2,1.2);
      Widget figure(String asset,double delay,double sign) {
        final p=_phase(t,delay,1.05,const Cubic(.2,.82,.19,1));
        return Opacity(opacity:_phase(t,delay,1.05*.36),child:Transform.translate(offset:Offset(sign*mark*.27*(1-p),0),
          child:Transform.rotate(angle:sign*math.pi/20*(1-p),child:Transform.scale(scale:.9+.1*p,child:_asset(asset)))));
      }
      final bridge=_phase(t,1.22,.65,const Cubic(.23,.76,.23,1));
      final word=_copy(t,1.31,.57,CwText('ClickWork',style:nameStyle,maxLines:1),curve:const Cubic(.2,.75,.22,1));
      return Semantics(label:'ClickWork is preparing your workspace',liveRegion:true,child:ExcludeSemantics(child:Stack(fit:StackFit.expand,children:[
        Opacity(opacity:scene,child:ColoredBox(color:CW.petrol,child:Stack(fit:StackFit.expand,children:[
          Opacity(opacity:decorations,child:CustomPaint(painter:SplashArt(time:t))),
          Positioned(top:topInset,left:side,right:side,child:Opacity(opacity:decorations,child:_copy(t,.15,.65,
            Row(children:[Expanded(child:CwText('WORK & OPPORTUNITY',style:CW.text(10,weight:FontWeight.w600,color:CW.mint,height:1.2,tracking:1.7))),
              const SizedBox(width:10),Container(width:6,height:6,decoration:const BoxDecoration(color:CW.amber,shape:BoxShape.circle)),const SizedBox(width:5),
              CwText('ETHIOPIA',style:CW.text(10,weight:FontWeight.w600,color:CW.mint,height:1.2,tracking:1.2))])))),
          Positioned(left:(w-stage)/2-10,top:stageTop-10,width:stage+20,height:stage+20,child:Opacity(opacity:orbitPhase*decorations,
            child:Transform.rotate(angle:(-50+32*orbitPhase)*math.pi/180,child:Transform.scale(scale:.8+.2*orbitPhase,
              child:const CustomPaint(painter:_StageArt(orbit:true)))))),
          Positioned(left:(w-stage)/2,top:stageTop,width:stage,height:stage,child:Opacity(opacity:discPhase*decorations,
            child:Transform.rotate(angle:-math.pi/18*(1-discPhase),child:Transform.scale(scale:.76+.24*discPhase,
              child:const CustomPaint(painter:_StageArt()))))),
          if(!leaving) Positioned.fromRect(rect:logoRect,child:t>=1.88?_asset('clickwork-symbol'):Stack(fit:StackFit.expand,children:[
            figure('splash-left',.36,-1),figure('splash-right',.46,1),
            Opacity(opacity:t<1.22?0:.4+.6*bridge,child:ClipRect(clipper:_BridgeClip(bridge),child:_asset('splash-bridge'))),
          ])),
          if(!leaving) Positioned.fromRect(rect:nameRect,child:word),
          Positioned(top:nameRect.bottom+tagGap,left:(w-tagWidth)/2,width:tagWidth,child:Opacity(opacity:decorations,
            child:_copy(t,1.48,.45,CwText('Where people and opportunity meet.',textAlign:TextAlign.center,style:tagStyle)))),
          Positioned(bottom:footer,left:12,right:12,child:Opacity(opacity:decorations,child:_copy(t,.6,.5,
            Column(mainAxisSize:MainAxisSize.min,children:[
              Row(mainAxisAlignment:MainAxisAlignment.center,children:[for(var i=0;i<3;i++)...[
                if(i>0)const SizedBox(width:5),
                Opacity(opacity:.18+.82*_phase(t,[.45,1.1,1.8][i],.45),child:Transform.scale(scaleX:.5+.5*_phase(t,[.45,1.1,1.8][i],.45),scaleY:1,
                  child:Container(width:17,height:3,decoration:BoxDecoration(color:i==2?CW.amber:CW.mint,borderRadius:BorderRadius.circular(4))))),
              ]]),
              const SizedBox(height:11),CwText('Preparing your workspace',textAlign:TextAlign.center,style:CW.text(10,color:const Color(0xffd6e8df),weight:FontWeight.w500,height:1.3,tracking:.65)),
            ])))),
        ]))),
        if(leaving) Positioned.fromRect(rect:flyLogo,child:_asset('clickwork-symbol')),
        if(leaving) Positioned(left:wordOrigin.dx,top:wordOrigin.dy,width:nameRect.width,height:nameRect.height,
          child:Transform.scale(alignment:Alignment.topLeft,scale:wordScale,child:CwText('ClickWork',maxLines:1,style:nameStyle.copyWith(color:color)))),
      ])));
    }));
  });
}

class _BridgeClip extends CustomClipper<Rect> {
  const _BridgeClip(this.progress);
  final double progress;
  @override Rect getClip(Size size)=>Rect.fromLTWH(0,0,size.width*progress,size.height);
  @override bool shouldReclip(covariant _BridgeClip oldClipper)=>oldClipper.progress!=progress;
}
class _StageArt extends CustomPainter {
  const _StageArt({this.orbit=false});
  final bool orbit;
  Path shape(Size s,double inset) {
    final w=s.width-2*inset,h=s.height-2*inset;
    final left=orbit ? .48 : .46,top=orbit ? .48 : .52;
    final right=1-left,bottom=1-top;
    final br=orbit ? .52 : .51,bl=1-br;
    return Path()..moveTo(inset+w*left,inset)
      ..arcToPoint(Offset(inset+w,inset+h*bottom),radius:Radius.elliptical(w*right,h*bottom))
      ..lineTo(inset+w,inset+h*bottom)
      ..arcToPoint(Offset(inset+w*(1-br),inset+h),radius:Radius.elliptical(w*br,h*top))
      ..arcToPoint(Offset(inset,inset+h*top),radius:Radius.elliptical(w*bl,h*bottom))
      ..arcToPoint(Offset(inset+w*left,inset),radius:Radius.elliptical(w*left,h*top))..close();
  }
  @override void paint(Canvas c,Size s){
    final p=shape(s,0);
    if(orbit){c.drawPath(p,Paint()..color=const Color(0x42a6e8c8)..style=PaintingStyle.stroke..strokeWidth=1);return;}
    c.drawPath(p.shift(const Offset(0,14)),Paint()..color=const Color(0x45001c1e)..maskFilter=const MaskFilter.blur(BlurStyle.normal,21));
    c.drawPath(p,Paint()..color=CW.ivory);
    if(s.shortestSide>16)c.drawPath(shape(s,8),Paint()..color=const Color(0x25105653)..style=PaintingStyle.stroke..strokeWidth=1);
  }
  @override bool shouldRepaint(covariant _StageArt oldDelegate)=>oldDelegate.orbit!=orbit;
}

/// Native paths from connectionSplash() in V22, with xMidYMid slice.
class SplashArt extends CustomPainter {
  const SplashArt({this.time=3.2});
  final double time;
  @override void paint(Canvas c,Size s){
    c.save();c.clipRect(Offset.zero&s);final scale=math.max(s.width/390,s.height/844);
    c.translate((s.width-390*scale)/2,(s.height-844*scale)/2);c.scale(scale);
    final arc=_phase(time,0,1.35,const Cubic(.22,.75,.15,1));
    final sweep=_phase(time,0,1.65,const Cubic(.18,.8,.22,1));
    final thread=_phase(time,.08,1.7,Curves.easeOut);
    Color alpha(Color color,double a)=>color.withValues(alpha:color.a*a);
    void fill(Path p,Color color)=>c.drawPath(p,Paint()..color=color);
    final upper=Path()..moveTo(177,-100)..lineTo(488,-100)..lineTo(488,343)..cubicTo(430,298,374,269,316,222)..cubicTo(220,145,172,46,177,-100)..close();
    c.save();c.translate(24*(1-arc),-24*(1-arc));c.translate(332.5,121.5);c.scale(1.06-.06*arc);c.translate(-332.5,-121.5);
    c.drawPath(upper,Paint()..shader=LinearGradient(begin:Alignment.topLeft,end:Alignment.bottomRight,
      colors:[alpha(CW.jade,arc),alpha(const Color(0xff0b4141),arc)]).createShader(upper.getBounds()));
    final contours=Path()..moveTo(222,-32)..cubicTo(205,93,288,197,443,280)
      ..moveTo(248,-35)..cubicTo(237,87,313,181,452,251)..moveTo(276,-37)..cubicTo(265,71,332,160,459,220);
    c.drawPath(contours,Paint()..color=alpha(CW.mint,.15*arc)..style=PaintingStyle.stroke..strokeWidth=1);c.restore();
    c.save();c.translate(-85*(1-sweep),80*(1-sweep));
    fill(Path()..moveTo(-95,703)..cubicTo(32,650,81,688,164,751)..cubicTo(244,810,294,837,430,799)..lineTo(430,913)..lineTo(-95,913)..close(),alpha(CW.jade,sweep));
    fill(Path()..moveTo(-66,769)..cubicTo(28,699,84,723,149,772)..cubicTo(221,827,286,866,437,817)..lineTo(450,859)..cubicTo(302,920,227,884,119,813)..cubicTo(55,771,13,785,-66,846)..close(),alpha(CW.mint,.82*sweep));
    fill(Path()..moveTo(-36,824)..cubicTo(29,793,70,806,123,844)..lineTo(104,873)..cubicTo(50,841,11,842,-36,863)..close(),alpha(CW.amber,sweep));c.restore();
    final path=Path()..moveTo(-22,587)..cubicTo(44,608,50,656,107,679)..cubicTo(184,710,242,659,327,682)..cubicTo(367,693,395,719,421,738);
    final metric=path.computeMetrics().first;
    c.drawPath(metric.extractPath(0,(1100*thread).clamp(0.0,metric.length).toDouble()),Paint()..style=PaintingStyle.stroke..strokeWidth=1..color=alpha(CW.mint,.22));
    c.restore();
  }
  @override bool shouldRepaint(covariant SplashArt oldDelegate)=>time!=oldDelegate.time;
}
