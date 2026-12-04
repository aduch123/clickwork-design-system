import 'package:flutter/material.dart';

/// Timing and easing taken from V22 app.html (motion stylesheet and JS).
abstract final class ReferenceMotion {
  static const out = Cubic(.22, .8, .25, 1);
  static const exit = Cubic(.4, 0, 1, 1);
  static const handoff = Cubic(.64, .04, .19, 1);
  static const press = Duration(milliseconds:160);
  static const save = Duration(milliseconds:300);
  static const deck = Duration(milliseconds:310);
  static const deckHeight = Duration(milliseconds:270);
  static const navigation = Duration(milliseconds:300);
  static const pill = Duration(milliseconds:340);
  static const reader = Duration(milliseconds:280);
  static const sheet = Duration(milliseconds:300);
  static const veil = Duration(milliseconds:220);
  static const close = Duration(milliseconds:210);
  static const feed = Duration(milliseconds:180);
  static const discovery = Duration(milliseconds:320);
}

/// Press feedback without intercepting taps, long-press or scroll gestures.
class ReferencePress extends StatefulWidget {
  const ReferencePress({super.key,required this.child});
  final Widget child;
  @override State<ReferencePress> createState()=>_ReferencePressState();
}
class _ReferencePressState extends State<ReferencePress> {
  bool down=false;
  Offset? origin;
  void release(){if(down)setState(()=>down=false);origin=null;}
  @override Widget build(BuildContext context)=>Listener(
    onPointerDown:(e){origin=e.position;setState(()=>down=true);},
    onPointerMove:(e){if(origin!=null&&(e.position-origin!).distance>10)release();},
    onPointerUp:(_)=>release(),onPointerCancel:(_)=>release(),
    child:AnimatedScale(scale:down? .97 : 1,duration:MediaQuery.disableAnimationsOf(context)?Duration.zero:ReferenceMotion.press,
      curve:ReferenceMotion.out,child:widget.child));
}

/// V22 save-pop: 0.82 -> 1.17 at 55% -> 1.0.
class ReferenceSavePop extends StatefulWidget {
  const ReferenceSavePop({super.key,required this.saved,required this.child});
  final bool saved;
  final Widget child;
  @override State<ReferenceSavePop> createState()=>_ReferenceSavePopState();
}
class _ReferenceSavePopState extends State<ReferenceSavePop> with SingleTickerProviderStateMixin {
  late final AnimationController _controller=AnimationController(vsync:this,duration:ReferenceMotion.save,value:1);
  @override void didUpdateWidget(covariant ReferenceSavePop oldWidget){
    super.didUpdateWidget(oldWidget);
    if(widget.saved&&!oldWidget.saved&&!MediaQuery.disableAnimationsOf(context))_controller.forward(from:0);
    else if(!widget.saved)_controller.value=1;
  }
  @override void dispose(){_controller.dispose();super.dispose();}
  @override Widget build(BuildContext context)=>ScaleTransition(scale:TweenSequence<double>([
    TweenSequenceItem(tween:Tween(begin:.82,end:1.17),weight:55),
    TweenSequenceItem(tween:Tween(begin:1.17,end:1.0),weight:45),
  ]).animate(CurvedAnimation(parent:_controller,curve:ReferenceMotion.out)),child:widget.child);
}

abstract final class ReferenceSwipe {
  static const axisThreshold=12.0,axisRatio=1.4,commitThreshold=45.0,resistance=.24,maxTravel=34.0;
  static bool? axis(Offset delta)=>delta.distance<=axisThreshold?null:delta.dx.abs()>delta.dy.abs()*axisRatio;
  static double travel(Offset delta)=>(delta.dx*resistance).clamp(-maxTravel,maxTravel).toDouble();
  static int step(Offset delta,{required bool horizontal,required bool cancelled}){
    if(cancelled||!horizontal||delta.dx.abs()<=commitThreshold||delta.dx.abs()<=delta.dy.abs()*axisRatio)return 0;
    return delta.dx<0?1:-1;
  }
}
/// V22 non-button swipe surface, with resisted motion and fixed logical thresholds.
class ReferenceDeckSwipe extends StatefulWidget {
  const ReferenceDeckSwipe({super.key,required this.child,required this.onStep,this.enabled=true,this.reducedMotion=false});
  final Widget child;
  final ValueChanged<int> onStep;
  final bool enabled,reducedMotion;
  @override State<ReferenceDeckSwipe> createState()=>_ReferenceDeckSwipeState();
}
class _ReferenceDeckSwipeState extends State<ReferenceDeckSwipe> {
  int? pointer,blocked;
  Offset origin=Offset.zero;
  bool? horizontal;
  double offset=0;
  void down(PointerDownEvent event){
    if(!widget.enabled||pointer!=null||blocked==event.pointer||event.buttons!=1)return;
    pointer=event.pointer;origin=event.localPosition;horizontal=null;
  }
  void update(PointerMoveEvent event){
    if(event.pointer!=pointer)return;
    final delta=event.localPosition-origin;
    horizontal??=ReferenceSwipe.axis(delta);
    if(horizontal==true&&!widget.reducedMotion)setState(()=>offset=ReferenceSwipe.travel(delta));
  }
  void finish(PointerEvent event,{bool cancelled=false}){
    if(event.pointer==blocked)blocked=null;
    if(event.pointer!=pointer)return;
    final step=ReferenceSwipe.step(event.localPosition-origin,horizontal:horizontal==true,cancelled:cancelled);
    pointer=null;horizontal=null;
    if(offset!=0)setState(()=>offset=0);
    if(step!=0&&widget.enabled)widget.onStep(step);
  }
  @override Widget build(BuildContext context)=>Listener(behavior:HitTestBehavior.translucent,
    onPointerDown:down,onPointerMove:update,onPointerUp:finish,onPointerCancel:(e)=>finish(e,cancelled:true),
    child:_DeckSwipeScope(block:(id){blocked=id;},child:Transform.translate(offset:Offset(offset,0),child:widget.child)));
}
class _DeckSwipeScope extends InheritedWidget {
  const _DeckSwipeScope({required this.block,required super.child});
  final ValueChanged<int> block;
  @override bool updateShouldNotify(_DeckSwipeScope oldWidget)=>true;
}
class ReferenceSwipeBlock extends StatelessWidget {
  const ReferenceSwipeBlock({super.key,required this.child});
  final Widget child;
  @override Widget build(BuildContext context){
    final scope=context.dependOnInheritedWidgetOfExactType<_DeckSwipeScope>();
    return scope==null?child:Listener(onPointerDown:(event)=>scope.block(event.pointer),child:child);
  }
}
