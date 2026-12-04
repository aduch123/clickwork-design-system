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
