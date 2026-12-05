import 'package:flutter/material.dart';
import 'foundations.dart';
import 'reference_locale.dart';
import 'reference_icons.dart';
import 'reference_motion.dart';
import 'dart:math' as math;

class Opportunity {
  const Opportunity(this.title, this.employer, this.type, this.meta, this.pay,
    this.unit, this.schedule, this.reason, {this.company = false,this.photo=false,this.identityHidden=false,this.expired=false});
  final String title, employer, type, meta, pay, unit, schedule, reason;
  final bool company,photo,identityHidden,expired;
}

class OrganicFold extends StatelessWidget {
  const OrganicFold({super.key, required this.job, required this.saved,
    required this.onSave, required this.onOpen, required this.onHold});
  final Opportunity job;
  final bool saved;
  final VoidCallback onSave, onOpen, onHold;
  @override Widget build(BuildContext context) {
    const shape = BorderRadius.only(topLeft: Radius.circular(16), topRight: Radius.circular(38), bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16));
    return Semantics(container: true, child: DecoratedBox(
      decoration: BoxDecoration(borderRadius: shape, color: CW.white, border: Border.all(color: const Color(0xffd4dfd4)), boxShadow: const [BoxShadow(color: Color(0x08052f31), blurRadius: 5, offset: Offset(0,2)), BoxShadow(color: Color(0x09052f31), blurRadius: 20, offset: Offset(0,8))]),
      child: ClipRRect(borderRadius: shape, child: Material(color: CW.white, child: InkWell(onTap: onOpen, onLongPress: onHold, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Padding(padding: const EdgeInsets.fromLTRB(15,13,15,12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          EmployerIdentity(job:job,saved:saved,onSave:onSave),
          const SizedBox(height:10),CwText(job.title,style:CW.role(CwTypeRole.jobTitle,viewportWidth:MediaQuery.sizeOf(context).width)), const SizedBox(height:4), Row(crossAxisAlignment: CrossAxisAlignment.start,children:[const ReferenceIcon('pin',size:15,color:CW.muted),const SizedBox(width:4),Expanded(child:CwText(job.meta,style:CW.text(12,color:CW.muted)))]),
        ])),
        ClipRRect(borderRadius: const BorderRadius.only(topRight: Radius.circular(27)), child: ColoredBox(color: const Color(0xffe4eee3), child: Stack(children:[const Positioned.fill(child:CustomPaint(painter:_FoldArt())), Padding(padding:const EdgeInsets.fromLTRB(15,11,15,10),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Wrap(crossAxisAlignment:WrapCrossAlignment.center,spacing:5,children:[CwText(job.pay,style:job.unit.isEmpty?CW.text(16,weight:FontWeight.w600,variableWeight:650,height:1.35):CW.role(CwTypeRole.jobPay,viewportWidth:MediaQuery.sizeOf(context).width)),if(job.unit.isNotEmpty)CwText(job.unit,style:CW.text(11,color:CW.muted))]),CwText(job.schedule,style:CW.text(12,color:CW.muted))])),_RoundArrow(onTap:onOpen,dark:true)]),const SizedBox(height:7),Row(children:[ReferenceIcon(job.expired?'clock':'check',size:15,color:job.expired?const Color(0xff71531e):CW.jade),const SizedBox(width:6),Expanded(child:CwText(job.expired?'Applications closed':job.reason,style:CW.text(12,color:job.expired?const Color(0xff71531e):CW.jade,weight:FontWeight.w500)))])]))]))),
      ]))))));
  }
}
/// The original V22 identity modes, with the sample portrait supplied by its host.
class EmployerIdentity extends StatelessWidget {
  const EmployerIdentity({super.key,required this.job,required this.saved,required this.onSave,this.dark=false});
  final Opportunity job;
  final bool saved,dark;
  final VoidCallback onSave;
  @override Widget build(BuildContext context) {
    final size=dark?42.0:39.0;
    final shape=job.photo?BorderRadius.circular(size/2):job.company||job.identityHidden?BorderRadius.circular(12):const BorderRadius.only(topLeft:Radius.circular(12),topRight:Radius.circular(20),bottomLeft:Radius.circular(12),bottomRight:Radius.circular(12));
    final foreground=dark?CW.mint:CW.jade;
    return Row(children:[
      ClipRRect(borderRadius:shape,child:Container(width:size,height:size,
        color:job.identityHidden?const Color(0xffe7ebe5):job.company?CW.jade:job.photo?const Color(0xffddd9ce):const Color(0xffe2ece2),
        child:job.identityHidden?const Icon(Icons.lock_outline,size:22,color:Color(0xff687b73)):
          job.photo?Image.asset('assets/reference-employer.png',package:'clickwork_ui',fit:BoxFit.cover):
          job.company?Center(child:SizedBox.square(dimension:dark?29:27,child:const CustomPaint(painter:_EmployerMark()))):
          Center(child:CwText(job.employer.isEmpty?'?':job.employer[0],style:CW.text(23,displayFace:true,weight:FontWeight.w700,color:CW.jade,height:1))))),
      const SizedBox(width:10),
      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        CwText(job.employer,style:CW.text(13,weight:FontWeight.w700,color:dark?CW.ivory:CW.ink,height:1.3)),
        CwText(job.type,style:CW.text(11,color:dark?const Color(0xffc6ddd1):CW.muted,height:1.3)),
      ])),
      IconButton(tooltip:CwLocale.tr(context,saved?'Remove saved job':'Save job'),onPressed:onSave,
        icon:ReferenceSavePop(saved:saved,child:ReferenceIcon('bookmark',color:foreground,size:18,filled:saved))),
    ]);
  }
}
class _EmployerMark extends CustomPainter {
  const _EmployerMark();
  @override void paint(Canvas canvas,Size size){
    canvas.save();canvas.scale(size.width/32,size.height/32);
    canvas.drawPath(Path()..moveTo(5,26)..lineTo(5,14)..lineTo(16,3)..lineTo(16,14)..lineTo(27,3)..lineTo(27,15)..lineTo(16,26)..lineTo(16,15)..close(),Paint()..color=CW.mint);
    canvas.restore();
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class _FoldArt extends CustomPainter {
  const _FoldArt();
  @override void paint(Canvas c,Size s){final d=s.height*.5*math.tan(35*math.pi/180);c.drawPath(Path()..moveTo(s.width-77+d,0)..lineTo(s.width-49+d,0)..lineTo(s.width-49-d,s.height)..lineTo(s.width-77-d,s.height)..close(),Paint()..color=const Color(0x61c7e4d3));c.drawLine(Offset.zero,Offset(s.width,0),Paint()..color=const Color(0x80cbded0)..strokeWidth=1);}
  @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
class _RoundArrow extends StatelessWidget {
  const _RoundArrow({required this.onTap,this.dark=false});
  final VoidCallback onTap; final bool dark;
  @override Widget build(BuildContext context)=>SizedBox(width:44,height:44,child:ReferencePress(child:IconButton.filled(onPressed:onTap,tooltip:CwLocale.tr(context,'View details'),style:IconButton.styleFrom(backgroundColor:dark?CW.petrol:CW.mint,foregroundColor:dark?CW.mint:CW.petrol),icon:ReferenceIcon('arrow',size:20,color:dark?CW.mint:CW.petrol))));
}
class SpotlightItem {
  const SpotlightItem(this.label,this.title,this.meta,this.pay,this.unit,this.action);
  final String label,title,meta,pay,unit,action;
}
class SculpturalSpotlight extends StatelessWidget {
  const SculpturalSpotlight({super.key,required this.item,required this.onOpen,this.saved=false,this.onSave});
  final SpotlightItem item; final VoidCallback onOpen; final bool saved; final VoidCallback? onSave;
  @override Widget build(BuildContext context){
    const shape=BorderRadius.only(topLeft:Radius.circular(16),topRight:Radius.circular(56),bottomLeft:Radius.circular(26),bottomRight:Radius.circular(16));
    return DecoratedBox(decoration:BoxDecoration(borderRadius:shape,boxShadow:const [BoxShadow(color:Color(0x19052f31),blurRadius:18,offset:Offset(0,7))]),child:ClipRRect(borderRadius:shape,child:CustomPaint(painter:const _SpotlightBackground(),child:Stack(children:[Positioned.fill(child:Align(alignment:Alignment.topRight,child:FractionallySizedBox(widthFactor:.47,heightFactor:.75,child:Opacity(opacity:MediaQuery.textScalerOf(context).scale(12) > 18 ? 0.14 : CwLocale.isAmharic(context)?0.5:0.9,child:const CustomPaint(painter:RibbonArt()))))),Padding(padding:const EdgeInsets.fromLTRB(17,20,17,15),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[Row(children:[const DecoratedBox(decoration:BoxDecoration(color:CW.mint,shape:BoxShape.circle),child:SizedBox(width:7,height:7)),const SizedBox(width:6),Expanded(child:CwText(item.label.toUpperCase(),style:CW.text(10,weight:FontWeight.w700,variableWeight:750,color:CW.mint,tracking:1.2,height:1.5)))]),const SizedBox(height:10),FractionallySizedBox(widthFactor:CwLocale.isAmharic(context) ? .9 :.80,alignment:Alignment.centerLeft,child:CwText(item.title,style:CW.role(CwTypeRole.spotlight,viewportWidth:MediaQuery.sizeOf(context).width,color:CW.ivory),maxLines:3,overflow:TextOverflow.ellipsis)),const SizedBox(height:6),CwText(item.meta,style:CW.text(12,color:const Color(0xffc7e5d9),height:1.45,tracking:0)),const SizedBox(height:14),Wrap(crossAxisAlignment:WrapCrossAlignment.center,spacing:5,children:[CwText(item.pay,style:CW.role(CwTypeRole.pay,viewportWidth:MediaQuery.sizeOf(context).width,color:CW.ivory)),if(item.unit.isNotEmpty)CwText(item.unit,style:CW.text(11,color:CW.ivory,weight:FontWeight.w500,tracking:0))]),const SizedBox(height:5),const Divider(height:1,color:Color(0x2ba6e8c8)),const SizedBox(height:5),Row(children:[Expanded(child:CwText(item.action,style:CW.text(12,color:CW.mint,tracking:0,height:1.5))),ReferenceSwipeBlock(child:_RoundArrow(onTap:onOpen))])])),if(onSave!=null)Positioned(top:12,right:12,child:ReferenceSwipeBlock(child:IconButton(tooltip:saved?'Remove saved spotlight job':'Save spotlight job',onPressed:onSave,style:IconButton.styleFrom(backgroundColor:const Color(0x40052f31),minimumSize:const Size(44,44)),icon:ReferenceSavePop(saved:saved,child:ReferenceIcon('bookmark',color:CW.mint,size:20,filled:saved))))) ]))));
  }
}
/// CSS radial-gradient(ellipse at 92% 15%, #1c645b, transparent 60%)
/// on petrol. The default farthest-corner ellipse scales each axis separately.
class _SpotlightBackground extends CustomPainter {
  const _SpotlightBackground();
  @override void paint(Canvas canvas,Size size){
    if(size.isEmpty)return;
    final cx=size.width*.92,cy=size.height*.15;
    final rx=cx*math.sqrt2,ry=(size.height-cy)*math.sqrt2;
    final shader=const RadialGradient(center:Alignment.center,radius:.5,
      colors:[Color(0xff1c645b),CW.petrol],stops:[0,.6])
      .createShader(const Rect.fromLTRB(-1,-1,1,1));
    canvas.save();canvas.translate(cx,cy);canvas.scale(rx,ry);
    canvas.drawRect(Rect.fromLTRB(-cx/rx,-cy/ry,(size.width-cx)/rx,(size.height-cy)/ry),Paint()..shader=shader);
    canvas.restore();
  }
  @override bool shouldRepaint(covariant _SpotlightBackground oldDelegate)=>false;
}
class RibbonArt extends CustomPainter {
 const RibbonArt();
 @override void paint(Canvas c,Size size){c.save();c.clipRect(Offset.zero & size);final scale=math.max(size.width/170,size.height/180);c.translate(size.width-170*scale,0);c.scale(scale);void fill(Path p,Color col)=>c.drawPath(p,Paint()..color=col);
 fill(Path()..moveTo(55,180)..lineTo(55,95)..quadraticBezierTo(55,38,114,38)..lineTo(170,38)..lineTo(170,180)..close(),const Color(0xff1a7469));
 fill(Path()..moveTo(11,180)..lineTo(112,79)..quadraticBezierTo(130,61,156,61)..lineTo(170,61)..lineTo(51,180)..close(),const Color(0xff83cdb0));
 fill(Path()..moveTo(112,79)..lineTo(145,46)..lineTo(170,46)..lineTo(170,61)..lineTo(156,61)..quadraticBezierTo(130,61,112,79)..close(),const Color(0xffd3f6e5));
 fill(Path()..moveTo(103,180)..lineTo(170,113)..lineTo(170,139)..lineTo(129,180)..close(),CW.amber);
 final p=Paint()..style=PaintingStyle.stroke..strokeWidth=1..color=const Color(0x40a6e8c8);c.drawCircle(const Offset(162,31),62,p);c.drawCircle(const Offset(162,31),78,p);c.restore();}
 @override bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}
