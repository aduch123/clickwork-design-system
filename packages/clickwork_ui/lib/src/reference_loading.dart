import 'package:flutter/material.dart';
import 'foundations.dart';
import 'reference_locale.dart';
import 'reference_icons.dart';

/// Preview loading schedule transcribed from V22 beginLoad/runConnectionSplash.
abstract final class ReferenceLoad {
  static const connected=Duration(milliseconds:2100);
  static const slow=Duration(milliseconds:4400);
  static const normalSplash=Duration(milliseconds:3200);
  static const reducedSplash=Duration(milliseconds:180);
  static const holdRefresh=Duration(milliseconds:1500);
  static const shimmer=Duration(milliseconds:1800);
  static const pullThreshold=84.0;
  static int revealAt(int duration,int kind)=>(duration*[.28,.68,.92][kind]).round();
}

class ReferenceSkeleton extends StatefulWidget {
  const ReferenceSkeleton({super.key,required this.masked,required this.kind,required this.child});
  final bool masked;
  final String kind;
  final Widget child;
  @override State<ReferenceSkeleton> createState()=>_ReferenceSkeletonState();
}
class _ReferenceSkeletonState extends State<ReferenceSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController wave=AnimationController(vsync:this,duration:ReferenceLoad.shimmer);
  @override void didChangeDependencies(){super.didChangeDependencies();sync();}
  @override void didUpdateWidget(covariant ReferenceSkeleton oldWidget){super.didUpdateWidget(oldWidget);sync();}
  void sync(){if(widget.masked&&!MediaQuery.disableAnimationsOf(context)){if(!wave.isAnimating)wave.repeat();}else{wave.stop();}}
  @override void dispose(){wave.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>Stack(children:[
    ExcludeSemantics(excluding:widget.masked,child:IgnorePointer(ignoring:widget.masked,child:Opacity(opacity:widget.masked?0:1,child:widget.child))),
    if(widget.masked)Positioned.fill(child:Semantics(label:'Loading ${widget.kind}',liveRegion:true,child:AnimatedBuilder(animation:wave,builder:(context,child)=>CustomPaint(painter:_SkeletonPainter(widget.kind,wave.value))))),
  ]);
}
class _SkeletonPainter extends CustomPainter {
  const _SkeletonPainter(this.kind,this.progress);
  final String kind;final double progress;
  @override void paint(Canvas c,Size s){
    final dark=kind=='spot',card=kind=='card';
    final shape=RRect.fromRectAndCorners(Offset.zero&s,topLeft:const Radius.circular(16),topRight:Radius.circular(dark?56:card?38:16),bottomLeft:Radius.circular(dark?26:16),bottomRight:const Radius.circular(16));
    c.save();c.clipRRect(shape);
    c.drawPaint(Paint()..color=dark?CW.petrol:card?CW.white:CW.ivory);
    if(card)c.drawRRect(RRect.fromRectAndCorners(Rect.fromLTWH(0,s.height*.73,s.width,s.height*.27),topRight:const Radius.circular(26)),Paint()..color=const Color(0xffe7efe6));
    if(dark)c.drawPath(Path()..moveTo(s.width,0)..lineTo(s.width,s.height*.78)..lineTo(s.width*.61,s.height*.78)..close(),Paint()..color=const Color(0xa6174d4b));
    final a=dark?const Color(0xff28605b):const Color(0xffdce5d9),b=dark?const Color(0xff3d766c):const Color(0xffedf1e9);
    final p=Paint()..shader=LinearGradient(begin:Alignment(-2.4+4.8*progress,-.3),end:Alignment(-.8+4.8*progress,.3),colors:[a,b,a],stops:const [.12,.48,.82]).createShader(Offset.zero&s);
    void block(double x,double y,double w,double h,[double r=6]){if(w>2&&h>2)c.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x,y,w,h),Radius.circular(r)),p);}
    if(dark){block(17,22,s.width*.34,8);block(17,45,s.width*.58,23);block(17,75,s.width*.42,10);block(17,s.height*.58,s.width*.37,21);block(17,s.height-36,s.width*.48,10);block(s.width-59,s.height-59,42,42,30);}
    else if(kind=='spot-controls'){block(0,(s.height-40)/2,40,40,25);block(s.width*.38,s.height*.44,s.width*.24,8,5);block(s.width-40,(s.height-40)/2,40,40,25);}
    else if(card){block(15,14,39,39,13);block(64,18,s.width*.40,10);block(64,34,s.width*.45,8);block(s.width-44,17,30,30,20);block(15,65,s.width*.62,15);block(15,88,s.width*.51,10);block(15,s.height*.65,s.width*.43,22);block(15,s.height-36,s.width*.49,9);block(s.width-59,s.height-54,42,42,30);}
    else {block(2,8,s.width*.41,16);block(s.width-77,10,72,9);for(var y=45.0;y<s.height-20;y+=53){block(2,y,33,33,11);block(46,y+4,s.width*.48,11);block(46,y+22,s.width*.61,9);}}
    c.restore();
  }
  @override bool shouldRepaint(covariant _SkeletonPainter old)=>old.kind!=kind||old.progress!=progress;
}

class ReferenceLoadError extends StatelessWidget {
  const ReferenceLoadError({super.key,required this.offline,required this.onRetry,required this.onExit});
  final bool offline;
  final VoidCallback onRetry,onExit;
  @override Widget build(BuildContext context)=>Material(color:CW.ivory,child:Semantics(label:'Connection problem',container:true,child:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(32),child:Column(mainAxisSize:MainAxisSize.min,children:[
    Container(width:80,height:80,decoration:const BoxDecoration(color:CW.soft,borderRadius:BorderRadius.only(topLeft:Radius.circular(24),topRight:Radius.circular(42),bottomLeft:Radius.circular(24),bottomRight:Radius.circular(24))),child:const Center(child:Icon(Icons.repeat,size:35,color:CW.jade))),
    const SizedBox(height:18),CwText(offline?'You’re offline.':'Couldn’t load Home.',textAlign:TextAlign.center,style:CW.text(27,displayFace:true,weight:FontWeight.w700,tracking:-1.215,height:1.1)),
    const SizedBox(height:10),ConstrainedBox(constraints:const BoxConstraints(maxWidth:270),child:CwText(offline?'Check your connection and try again. No cached Home is shown in this initial-load simulation.':'Something interrupted the request. Try again to get back to your opportunities.',textAlign:TextAlign.center,style:CW.text(13,color:CW.muted,height:1.5))),
    const SizedBox(height:22),FilledButton(autofocus:true,onPressed:onRetry,style:FilledButton.styleFrom(backgroundColor:CW.petrol,foregroundColor:CW.ivory,minimumSize:const Size(0,46),padding:const EdgeInsets.symmetric(horizontal:25)),child:const CwText('Try again')),
    const SizedBox(height:4),TextButton(onPressed:onExit,child:const CwText('Exit simulation')),
  ])))));
}
class ReferenceLoadBanner extends StatelessWidget {
  const ReferenceLoadBanner({super.key,required this.title,this.subtitle='',this.onRetry,this.onDismiss});
  final String title,subtitle;
  final VoidCallback? onRetry,onDismiss;
  @override Widget build(BuildContext context)=>Semantics(liveRegion:true,child:Material(color:CW.white,shape:const RoundedRectangleBorder(borderRadius:BorderRadius.only(topLeft:Radius.circular(16),topRight:Radius.circular(25),bottomLeft:Radius.circular(16),bottomRight:Radius.circular(16)),side:BorderSide(color:Color(0xffccdacf))),elevation:3,shadowColor:const Color(0x1f052f31),child:Padding(padding:const EdgeInsets.fromLTRB(12,7,9,7),child:Row(children:[
    Image.asset('assets/clickwork-symbol.png',package:'clickwork_ui',width:27,height:27),const SizedBox(width:10),
    Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[CwText(title,style:CW.text(11,weight:FontWeight.w700,color:CW.petrol)),if(subtitle.isNotEmpty)CwText(subtitle,style:CW.text(10,color:CW.muted,height:1.3))])),
    if(onRetry!=null)TextButton(onPressed:onRetry,child:const CwText('Retry')),
    if(onDismiss!=null)IconButton(tooltip:'Dismiss',onPressed:onDismiss,icon:const ReferenceIcon('close',size:18,color:CW.jade)),
  ]))));
}
