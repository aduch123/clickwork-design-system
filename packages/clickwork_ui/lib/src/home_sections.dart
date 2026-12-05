import 'package:flutter/material.dart';
import 'foundations.dart';
import 'reference_locale.dart';
import 'reference_viewport.dart';
import 'reference_icons.dart';
import 'reference_motion.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onWorkspace, required this.onNotifications,
    required this.onLocation, required this.onSearch, required this.onFilter,
    required this.onReplay, this.hideBrand = false, this.hasUnread = false, this.location = 'Addis Ababa',this.logoKey,this.wordKey,this.searchController,this.onSubmitted});
  final VoidCallback onWorkspace, onNotifications, onLocation, onSearch, onFilter, onReplay;
  final bool hideBrand,hasUnread;
  final GlobalKey? logoKey,wordKey;
  final String location;
  final TextEditingController? searchController;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final w = MediaQuery.sizeOf(context).width;
    final compact = w < 360,wide=w>=720;
    final headline = CwText('Find your next job.', style: CW.role(CwTypeRole.hero, viewportWidth: w, color: CW.petrol));
    final search = ReferenceSearch(controller:searchController,onSubmitted:onSubmitted,onFilter:onFilter,onTap:onSearch);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ConstrainedBox(constraints:const BoxConstraints(minHeight:44), child: Row(children: [
        Expanded(child: Opacity(opacity: hideBrand ? 0 : 1, child: Row(children: [
          Image.asset('assets/clickwork-symbol.png', key:logoKey,package: 'clickwork_ui', width:wide?36:compact?25:30,height:wide?36:compact?25:30),
          const SizedBox(width: 5),
          Expanded(child: CwText('ClickWork', key:wordKey,maxLines: 1, overflow: TextOverflow.ellipsis,
            style: CW.text(wide?28:compact?20:23, displayFace: true, weight: FontWeight.w700, color: CW.petrol, tracking: -1.5))),
        ]))),
        OutlinedButton(onPressed: onWorkspace, style: OutlinedButton.styleFrom(foregroundColor: CW.petrol,
          side: const BorderSide(color: Color(0xffcbd9ce)), visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,minimumSize: Size(0,wide?46:44), padding: EdgeInsets.symmetric(horizontal:wide?16:compact?8:10)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [CwText('Worker', style: CW.text(wide?14:12, weight: FontWeight.w600,variableWeight:650,tracking:0)),
            const SizedBox(width: 5), const ReferenceIcon('down', size: 14, color: CW.petrol)])),
        SizedBox(width:wide?10:7), Stack(children:[IconButton(tooltip: CwLocale.tr(context,'Notifications'), onPressed: onNotifications,style:IconButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,fixedSize:Size.square(wide?46:44)),icon:const ReferenceIcon('bell', color: CW.petrol)),if(hasUnread)Positioned(top:9,right:8,child:IgnorePointer(child:Container(width:9,height:9,decoration:BoxDecoration(color:CW.amber,shape:BoxShape.circle,border:Border.all(color:CW.petrol)))))]),
      ])),
      SizedBox(height:wide?17:7),
      Row(children: [
        Expanded(child: CwText('Good afternoon, Selam', style: CW.text(wide?15:compact?12:13, color: CW.muted,tracking:0,height:1.5))),
        ConstrainedBox(constraints:BoxConstraints(maxWidth:constraints.maxWidth*.46),child:TextButton(onPressed: onLocation, style: TextButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,minimumSize:Size(0,wide?44:38),padding:EdgeInsets.zero),
          child: Row(mainAxisSize: MainAxisSize.min, children: [const ReferenceIcon('pin', size: 14, color: CW.jade),
            const SizedBox(width: 4), Flexible(child:CwText(location, style: CW.text(wide?13:11, color: CW.jade, weight: FontWeight.w600,variableWeight:650,tracking:0))),
            const SizedBox(width:4),const ReferenceIcon('down', size: 14, color: CW.jade)]))),
      ]),
      if (w >= 960) Row(children: [Expanded(child: headline), const SizedBox(width: 24), Expanded(child: search)])
      else ...[headline, SizedBox(height:wide?15:11), search],
    ]);
  });
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onAction});
  final String title;
  final String? action;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: CwText(title, style: CW.role(CwTypeRole.section))),
    if (action != null) TextButton(onPressed: onAction,style:TextButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,minimumSize:const Size(0,44),padding:EdgeInsets.zero), child: Row(mainAxisSize: MainAxisSize.min, children: [
      CwText(action!, style: CW.text(12, color: CW.jade, weight: FontWeight.w600, variableWeight: 650)),
      const SizedBox(width: 6), const ReferenceIcon('arrow', size: 15, color: CW.jade)])),
  ]);
}

class OpenDiscovery extends StatelessWidget {
  const OpenDiscovery({super.key, required this.onSelect, required this.onExplore});
  final ValueChanged<String> onSelect;
  final VoidCallback onExplore;
  static const types = ['Daily work', 'Regular jobs', 'Projects', 'Recurring'];
  static const filters = ['Nearby', 'New this week', 'Remote', 'Work today'];
  static const filterIcons = ['pin', 'clock', 'globe', 'calendar'];
  @override
  Widget build(BuildContext context) {
    final w=MediaQuery.sizeOf(context).width,large=MediaQuery.textScalerOf(context).scale(16)>20;
    final wide=w>=720,expanded=w>=431&&w<720;
    final typeCols=large?1:2,filterCols=large&&w<=520?1:2;
    final artSize=wide?32.0:29.0,typeHeight=w>=1050?60.0:wide?57.0:expanded?56.0:44.0;
    final typeSize=w>=1050||expanded?14.0:w<=340?11.0:13.0,filterSize=w>=1050||expanded?13.0:w<=340?10.5:12.0;
    return Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      SectionHeading('Explore by work type',action:'Explore',onAction:onExplore),
      SizedBox(height:wide?9:10),
      for(var i=0;i<4;i+=typeCols)...[
        Row(children:[for(var j=i;j<i+typeCols;j++)...[
          if(j>i)SizedBox(width:wide?12:8),
          Expanded(child:ReferencePress(child:InkWell(onTap:()=>onSelect(types[j]),borderRadius:BorderRadius.circular(12),
            child:ConstrainedBox(constraints:BoxConstraints(minHeight:typeHeight),child:Padding(padding:EdgeInsets.fromLTRB(wide||j.isOdd?4:0,wide?8:4,wide?4:5,wide?8:4),child:Row(children:[
              SizedBox.square(dimension:artSize,child:CustomPaint(painter:DiscoveryGlyph(j))),SizedBox(width:w<360?5:wide?8:9),
              Expanded(child:CwText(types[j],style:CW.text(typeSize,weight:FontWeight.w600,variableWeight:650,tracking:0,height:1.5))),
              const ReferenceIcon('arrow',color:CW.jade,size:15),
            ])))))),
        ]]),if(i+typeCols<4)SizedBox(height:wide?0:5),
      ],
      SizedBox(height:wide?13:9),
      for(var i=0;i<4;i+=filterCols)...[
        Row(children:[for(var j=i;j<i+filterCols;j++)...[
          if(j>i)SizedBox(width:wide?8:7),
          Expanded(child:ReferencePress(child:OutlinedButton(onPressed:()=>onSelect(filters[j]),
            style:OutlinedButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,minimumSize:const Size(0,44),foregroundColor:CW.petrol,padding:EdgeInsets.symmetric(horizontal:wide?12:10,vertical:wide?9:8),side:const BorderSide(color:Color(0xffcbd9ce))),
            child:Row(children:[ReferenceIcon(filterIcons[j],size:15,color:CW.petrol),const SizedBox(width:7),
              Expanded(child:CwText(filters[j],style:CW.text(filterSize,color:CW.petrol,weight:FontWeight.w600,variableWeight:650,tracking:0,height:1.5)))])))),
        ]]),const SizedBox(height:6),
      ],
    ]);
  }
}

/// Small custom glyphs echo the approved open, layered discovery artwork.
class DiscoveryGlyph extends CustomPainter {
  const DiscoveryGlyph(this.kind);
  final int kind;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save(); canvas.scale(size.width/44,size.height/44);
    void fill(Path path,Color color)=>canvas.drawPath(path,Paint()..color=color);
    void rr(double x,double y,double w,double h,double r,Color color)=>canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(x,y,w,h),Radius.circular(r)),Paint()..color=color);
    final stroke=Paint()..color=CW.petrol..style=PaintingStyle.stroke..strokeWidth=3..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round;
    switch(kind) {
      case 0:
        rr(5,9,34,30,8,const Color(0xffc6e9d5));rr(5,9,34,10,5,CW.jade);
        canvas.drawLine(const Offset(13,5),const Offset(13,14),stroke);
        canvas.drawLine(const Offset(31,5),const Offset(31,14),stroke);
        final bolt=Path()..moveTo(23.5,21)..lineTo(15.8,29.8)..lineTo(22,29.8)..lineTo(20.5,36)..lineTo(28.8,26.5)..lineTo(22.4,26.5)..close();
        fill(bolt,CW.amber);canvas.drawPath(bolt,Paint()..color=CW.jade..style=PaintingStyle.stroke..strokeWidth=.55..strokeJoin=StrokeJoin.round);break;
      case 1:
        canvas.drawPath(Path()..moveTo(14,12)..lineTo(14,8)..quadraticBezierTo(14,5,17,5)..lineTo(27,5)..quadraticBezierTo(30,5,30,8)..lineTo(30,12),stroke);
        rr(4,12,36,27,8,CW.jade);
        fill(Path()..moveTo(4,21)..quadraticBezierTo(22,31,40,21)..lineTo(40,18)..quadraticBezierTo(40,12,33,12)..lineTo(11,12)..quadraticBezierTo(4,12,4,18)..close(),const Color(0xff94d4b6));
        rr(18,23,8,6,2,CW.ivory);break;
      case 2:
        fill(Path()..moveTo(22,18)..lineTo(40,27)..lineTo(40,31)..lineTo(22,41)..lineTo(4,31)..lineTo(4,27)..close(),CW.jade);
        fill(Path()..moveTo(22,11)..lineTo(40,20)..lineTo(40,24)..lineTo(22,34)..lineTo(4,24)..lineTo(4,20)..close(),const Color(0xff8dc9ad));
        fill(Path()..moveTo(22,4)..lineTo(40,13)..lineTo(40,17)..lineTo(22,27)..lineTo(4,17)..lineTo(4,13)..close(),CW.amber);
        canvas.drawPath(Path()..moveTo(4,13)..lineTo(22,22)..lineTo(40,13),Paint()..color=CW.ivory..style=PaintingStyle.stroke..strokeWidth=1.5);break;
      default:
        final p=Paint()..color=CW.jade..style=PaintingStyle.stroke..strokeWidth=7..strokeCap=StrokeCap.round;
        canvas.drawPath(Path()..moveTo(33,14)..arcToPoint(const Offset(9,20),radius:const Radius.circular(14),clockwise:false),p);
        fill(Path()..moveTo(26,5)..lineTo(38,16)..lineTo(24,19)..close(),CW.jade);
        p.color=const Color(0xff9ad3b5);
        canvas.drawPath(Path()..moveTo(11,30)..arcToPoint(const Offset(35,24),radius:const Radius.circular(14),clockwise:false),p);
        fill(Path()..moveTo(18,39)..lineTo(6,28)..lineTo(20,25)..close(),const Color(0xff9ad3b5));
        canvas.drawCircle(const Offset(22,22),4,Paint()..color=CW.amber);
    }
    canvas.restore();
  }
  @override
  bool shouldRepaint(covariant DiscoveryGlyph oldDelegate) => kind != oldDelegate.kind;
}

class AgendaEntry {
  const AgendaEntry({required this.id, required this.title, required this.subtitle, required this.icon, this.unread = true});
  final String id, title, subtitle;
  final IconData icon;
  final bool unread;
}

class Agenda extends StatelessWidget {
  const Agenda({super.key, required this.entries, required this.onOpen, required this.onAll,this.fullAppointment=false,this.limit,this.moreCount,this.adaptive=false});
  final List<AgendaEntry> entries;
  final ValueChanged<AgendaEntry> onOpen;
  final VoidCallback onAll;
  final bool fullAppointment,adaptive;
  final int? limit,moreCount;
  @override
  Widget build(BuildContext context) => entries.isEmpty?const SizedBox.shrink():Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SectionHeading('Your activity', action: 'View all', onAction: onAll),
    const SizedBox(height: 8),
    LayoutBuilder(builder:(context,c){final cols=adaptive?ReferenceViewport.columns(MediaQuery.sizeOf(context).width):1;final gap=cols>1?8.0:7.0;final width=(c.maxWidth-(cols-1)*gap)/cols;
      return Wrap(spacing:gap,runSpacing:gap,children:[for(final entry in entries.take(limit??entries.length))SizedBox(width:width,child:ConstrainedBox(constraints:BoxConstraints(minHeight:cols>1?64:0),child:fullAppointment&&entry.id=='interview'?AgendaAppointment(entry:entry,onTap:()=>onOpen(entry)):AgendaRow(entry:entry,onTap:()=>onOpen(entry))))]);}),
    if(moreCount!=null) InkWell(onTap:onAll,child:Padding(padding:const EdgeInsets.symmetric(vertical:10),child:Row(children:[
      const ReferenceIcon('clock',size:20,color:CW.jade),const SizedBox(width:10),
      Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        CwText('View all recruitment activity',style:CW.text(14,weight:FontWeight.w700)),CwText('$moreCount updates',style:CW.text(12,color:CW.muted)),
      ])),const ReferenceIcon('chevron',size:16,color:CW.jade),
    ]))),

  ]);
}

class AgendaRow extends StatelessWidget {
  const AgendaRow({super.key, required this.entry, required this.onTap});
  final AgendaEntry entry;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ReferencePress(child:InkWell(onTap: onTap, child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
    child: Row(children: [
      Container(width: 33, height: 33, decoration: BoxDecoration(color: const Color(0xffdce8dc), borderRadius: BorderRadius.circular(11)),
        child: Center(child: ReferenceIcon(entry.icon == Icons.calendar_today_outlined ? 'calendar' : entry.icon == Icons.schedule ? 'clock' : 'check', size: 16, color: CW.jade))),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Flexible(child: CwText(entry.title, style: CW.text(14, weight: FontWeight.w600, variableWeight: 650, height: 1.3, tracking: -.14))),
          if (entry.unread) ...[const SizedBox(width: 6), const DecoratedBox(decoration: BoxDecoration(color: CW.jade, shape: BoxShape.circle), child: SizedBox(width: 6, height: 6))]]),
        const SizedBox(height: 4), CwText(entry.subtitle, style: CW.text(12, color: const Color(0xff49665c), height:1.4)),
      ])),
      const SizedBox(width: 4), const ReferenceIcon('chevron', size: 16, color: CW.jade),
    ]))));
}

class FloatingPill extends StatefulWidget {
  const FloatingPill({super.key,required this.selected,required this.onSelect,this.reducedMotion=false,this.focusNodes});
  final List<FocusNode>? focusNodes;
  final int selected;
  final ValueChanged<int> onSelect;
  final bool reducedMotion;
  static const labels=['Home','Explore','My Work','Messages','Profile'];
  static const icons=['home','search','work','chat','person'];
  @override State<FloatingPill> createState()=>_FloatingPillState();
}
class _FloatingPillState extends State<FloatingPill> with SingleTickerProviderStateMixin {
  late final AnimationController flight=AnimationController(vsync:this,duration:ReferenceMotion.pill,value:1);
  late int previous=widget.selected;
  @override void didUpdateWidget(covariant FloatingPill oldWidget){
    super.didUpdateWidget(oldWidget);
    if(oldWidget.selected!=widget.selected){
      previous=oldWidget.selected;
      if(widget.reducedMotion){flight.value=1;}else{flight.forward(from:0);}
    }else if(widget.reducedMotion){flight.value=1;}
  }
  @override void dispose(){flight.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>LayoutBuilder(builder:(context,constraints){
    final device=MediaQuery.sizeOf(context),scale=MediaQuery.textScalerOf(context);
    final compact=device.width<=340,wide=device.width>=720,large=scale.scale(12)>15&&device.width<=520;
    final stacked=compact||large;
    final short=device.height<=500&&device.width>device.height;
    final height=short?44.0:wide?50.0:large?mathMax(48,scale.scale(10)+30):48.0;
    final padding=short?4.0:6.0;
    final width=constraints.maxWidth-2*(padding+1);
    final equal=stacked||wide;
    final radius=BorderRadius.circular(stacked?20:28);
    bool labelVisible(int i,int selected)=>wide||compact&&!large||i==selected;
    TextStyle labelStyle(int i,int selected)=>CW.text(large?10:compact?9:wide?12:11,
      color:i==selected?CW.white:const Color(0xff41655d),height:1.1,weight:FontWeight.w600);
    List<Rect> rects(int selected){
      // CSS flex-basis is zero; the active control has 16px horizontal
      // padding and the other four each have 4px. Allocate padding before grow.
      final unit=equal?(width-12)/5:(width-12-32)/6.5;
      double x=0;
      return List.generate(5,(i){
        final w=equal?unit:i==selected?unit*2.5+16:unit+4;
        final r=Rect.fromLTWH(x,0,w,height);x+=w+3;return r;
      });
    }
    Offset iconCenter(Rect r,int i,int selected){
      if(stacked){
        final labelHeight=labelVisible(i,selected)?scale.scale(large?10:9)*1.1+3:0.0;
        return Offset(r.center.dx,r.center.dy-labelHeight/2);
      }
      if(!labelVisible(i,selected))return r.center;
      final label=CwLocale.tr(context,FloatingPill.labels[i]);
      final p=TextPainter(text:TextSpan(text:label,style:CwLocale.localizedStyle(context,label,labelStyle(i,selected))),textDirection:TextDirection.ltr,textScaler:scale,maxLines:1)
        ..layout(maxWidth:mathMax(0,r.width-38));
      final labelWidth=p.width;p.dispose();
      return Offset(r.center.dx-(labelWidth+6)/2,r.center.dy);
    }
    final target=rects(widget.selected),origin=rects(previous);
    return DecoratedBox(decoration:BoxDecoration(color:CW.white,borderRadius:BorderRadius.circular(36),
      border:Border.all(color:const Color(0xffcbd9ce)),boxShadow:const [BoxShadow(color:Color(0x10052f31),blurRadius:9,offset:Offset(0,3)),BoxShadow(color:Color(0x14052f31),blurRadius:24,offset:Offset(0,10))]),
      child:Padding(padding:EdgeInsets.all(padding+1),child:SizedBox(height:height,child:AnimatedBuilder(animation:flight,builder:(context,child){
        final progress=widget.reducedMotion?1.0:ReferenceMotion.out.transform(flight.value);
        return Stack(clipBehavior:Clip.none,children:[
          Positioned.fromRect(rect:Rect.lerp(origin[previous],target[widget.selected],progress)!,child:DecoratedBox(decoration:BoxDecoration(color:CW.petrol,borderRadius:radius))),
          for(var i=0;i<5;i++) Positioned.fromRect(rect:target[i],child:Semantics(selected:i==widget.selected,button:true,label:CwLocale.tr(context,FloatingPill.labels[i]),
            child:Tooltip(message:CwLocale.tr(context,FloatingPill.labels[i]),child:InkWell(focusNode:widget.focusNodes?[i],borderRadius:radius,onTap:()=>widget.onSelect(i),
              child:Stack(clipBehavior:Clip.none,children:[
                if(labelVisible(i,widget.selected)) Positioned.fill(child:Padding(padding:const EdgeInsets.symmetric(horizontal:4),
                  child:stacked?Column(mainAxisAlignment:MainAxisAlignment.center,children:[const SizedBox(height:22),const SizedBox(height:3),
                    Flexible(child:CwText(FloatingPill.labels[i],maxLines:2,overflow:TextOverflow.ellipsis,textAlign:TextAlign.center,style:labelStyle(i,widget.selected)))])
                    :Row(mainAxisAlignment:MainAxisAlignment.center,children:[const SizedBox(width:22),const SizedBox(width:6),
                      Flexible(child:CwText(FloatingPill.labels[i],maxLines:1,overflow:TextOverflow.ellipsis,style:labelStyle(i,widget.selected)))]))),
                Builder(builder:(context){
                  final pos=Offset.lerp(iconCenter(origin[i],i,previous),iconCenter(target[i],i,widget.selected),progress)!-target[i].topLeft;
                  final color=Color.lerp(i==previous?CW.mint:const Color(0xff41655d),i==widget.selected?CW.mint:const Color(0xff41655d),progress)!;
                  return Positioned(left:pos.dx-11,top:pos.dy-11,child:IgnorePointer(child:ReferenceIcon(FloatingPill.icons[i],size:22,color:color)));
                }),
              ]))))),
        ]);
      }))));
  });
  double mathMax(double a,double b)=>a>b?a:b;
}

/// The V22 searchline: editable draft, submit-to-Explore, independent filter action.
class ReferenceSearch extends StatelessWidget {
  const ReferenceSearch({super.key,this.controller,this.onSubmitted,required this.onFilter,this.onTap});
  final TextEditingController? controller;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback onFilter;
  final VoidCallback? onTap;
  @override Widget build(BuildContext context)=>Material(color:CW.white,
    shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(15),side:const BorderSide(color:Color(0xffcbd9ce))),
    child:Padding(padding:const EdgeInsets.fromLTRB(13,6,6,6),child:Row(children:[
      const ReferenceIcon('search',size:20,color:CW.jade),const SizedBox(width:9),
      Expanded(child:TextField(controller:controller,readOnly:controller==null,onTap:controller==null?onTap:null,onSubmitted:onSubmitted,
        textInputAction:TextInputAction.search,style:CW.text(14,tracking:0),decoration:InputDecoration(
          hintText:CwLocale.tr(context,'Job title or occupation'),hintStyle:CW.text(14,color:const Color(0xff526e65),tracking:0),
          border:InputBorder.none,isDense:true,contentPadding:const EdgeInsets.symmetric(vertical:12)))),
      const SizedBox(width:9),
      ReferencePress(child:IconButton(tooltip:CwLocale.tr(context,'Search filters'),onPressed:onFilter,
        style:IconButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,fixedSize:const Size(44,44),minimumSize:const Size(44,44),backgroundColor:const Color(0xffe7efe6),foregroundColor:CW.jade,
          shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(11))),icon:const ReferenceIcon('filter',size:20,color:CW.jade))),
    ])));
}

/// V22 Agenda's full date-first appointment (My work, not duplicated on Home).
class AgendaAppointment extends StatelessWidget {
  const AgendaAppointment({super.key,required this.entry,required this.onTap});
  final AgendaEntry entry;
  final VoidCallback onTap;
  @override Widget build(BuildContext context){
    final compact=MediaQuery.sizeOf(context).width<=340;
    final shape=BorderRadius.only(topLeft:const Radius.circular(16),topRight:const Radius.circular(36),bottomLeft:const Radius.circular(16),bottomRight:const Radius.circular(16));
    return ReferencePress(child:DecoratedBox(decoration:BoxDecoration(borderRadius:shape,boxShadow:const [BoxShadow(color:Color(0x16052f31),blurRadius:12,offset:Offset(0,5))]),
      child:ClipRRect(borderRadius:shape,child:Material(color:CW.petrol,child:InkWell(onTap:onTap,child:Stack(children:[
        Positioned(right:-24,top:-36,child:Transform.rotate(angle:.6283185307,child:Container(width:115,height:180,decoration:BoxDecoration(color:CW.jade,borderRadius:BorderRadius.circular(90))))),
        Padding(padding:EdgeInsets.all(compact?10:12),child:Row(children:[
          Container(width:compact?44:53,height:66,decoration:const BoxDecoration(color:CW.mint,borderRadius:BorderRadius.only(topLeft:Radius.circular(10),topRight:Radius.circular(19),bottomLeft:Radius.circular(10),bottomRight:Radius.circular(10))),
            child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[CwText('DEC',style:CW.text(10,color:CW.petrol,weight:FontWeight.w700,tracking:.9)),CwText('16',style:CW.text(31,displayFace:true,color:CW.petrol,weight:FontWeight.w700,height:1.1,tracking:-.62,numbers:true))])),
          const SizedBox(width:11),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
            CwText('UPCOMING INTERVIEW',style:CW.text(10,color:CW.mint,weight:FontWeight.w700,tracking:.6)),
            const SizedBox(height:3),CwText('Customer Support',style:CW.text(16,color:CW.white,weight:FontWeight.w700)),
            const SizedBox(height:3),CwText('Wed, 16 Dec, 10:00 am',style:CW.text(12,color:const Color(0xffd4e5dc))),
          ])),const SizedBox(width:5),Container(width:compact?30:34,height:compact?30:34,decoration:const BoxDecoration(color:CW.mint,shape:BoxShape.circle),child:const Center(child:ReferenceIcon('arrow',size:17,color:CW.petrol))),
        ])),
      ]))))));
  }
}
