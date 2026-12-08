import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_ui/clickwork_ui.dart';
void main(){
  test('V22 thresholds, resistance, direction and cancellation',(){
    expect(ReferenceSwipe.axis(const Offset(12,0)),isNull);
    expect(ReferenceSwipe.axis(const Offset(14,11)),false);
    expect(ReferenceSwipe.axis(const Offset(15,10)),true);
    expect(ReferenceSwipe.travel(const Offset(100,0)),24);
    expect(ReferenceSwipe.travel(const Offset(-200,0)),-34);
    expect(ReferenceSwipe.step(const Offset(-45,0),horizontal:true,cancelled:false),0);
    expect(ReferenceSwipe.step(const Offset(-46,0),horizontal:true,cancelled:false),1);
    expect(ReferenceSwipe.step(const Offset(60,0),horizontal:true,cancelled:false),-1);
    expect(ReferenceSwipe.step(const Offset(60,0),horizontal:true,cancelled:true),0);
    expect(ReferenceSwipe.step(const Offset(60,50),horizontal:true,cancelled:false),0);
  });
  testWidgets('short drag, diagonal, cancel and button-origin do not browse',(tester)async{
    final steps=<int>[];
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:Center(child:SizedBox(width:300,height:200,child:ReferenceDeckSwipe(onStep:steps.add,child:ColoredBox(color:Colors.white,child:Stack(children:[
      const Positioned(left:100,top:80,child:Text('Card surface')),
      Positioned(right:10,bottom:10,child:ReferenceSwipeBlock(child:TextButton(onPressed:(){},child:const Text('Action')))),
    ]))))))));
    final start=tester.getCenter(find.text('Card surface'));
    await tester.dragFrom(start,const Offset(-40,0));await tester.pump();
    await tester.dragFrom(start,const Offset(-60,60));await tester.pump();
    final cancelled=await tester.startGesture(start);await cancelled.moveBy(const Offset(-80,0));await cancelled.cancel();await tester.pump();
    await tester.dragFrom(tester.getCenter(find.text('Action')),const Offset(-80,0));await tester.pump();
    expect(steps,isEmpty);
    await tester.dragFrom(start,const Offset(-80,0));await tester.pump();
    expect(steps,[1]);expect(tester.takeException(),isNull);
  });
}
