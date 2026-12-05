import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_ui/clickwork_ui.dart';
import 'package:clickwork_playground/main.dart';

void main(){
  test('V22 motion timings are preserved', () {
    expect(ReferenceMotion.deck.inMilliseconds,310);
    expect(ReferenceMotion.deckHeight.inMilliseconds,270);
    expect(ReferenceMotion.navigation.inMilliseconds,300);
    expect(ReferenceMotion.pill.inMilliseconds,340);
    expect(ReferenceMotion.reader.inMilliseconds,280);
    expect(ReferenceMotion.sheet.inMilliseconds,300);
    expect(ReferenceMotion.close.inMilliseconds,210);
  });
  test('Digital Craft roles use package families and reference metrics', () {
    final title = CW.role(CwTypeRole.jobTitle);
    expect(title.fontFamily, CW.body);
    expect(title.fontSize, 19);
    expect(title.fontFamilyFallback, contains(CW.ethiopic));
    expect(title.fontVariations!.single.value, 650);
    expect(CW.role(CwTypeRole.jobTitle, viewportWidth: 320).fontSize, 17);
    expect(CW.role(CwTypeRole.hero, viewportWidth: 320).fontSize, 27);
    expect(CW.role(CwTypeRole.hero, viewportWidth: 540).fontSize, 33);
    final pay = CW.role(CwTypeRole.jobPay);
    expect(pay.fontFamily, CW.display);
    expect(pay.fontSize, 23);
    expect(pay.fontFeatures, hasLength(2));
  });
  testWidgets('Organic Fold delegates saving and opening to its host',(tester) async{
    var saves=0,opens=0;
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:Center(child:SizedBox(width:356,child:OrganicFold(job:opportunities.first,saved:false,onSave:()=>saves++,onOpen:()=>opens++,onHold:(){}))))));
    expect(find.text('Junior Graphic Designer'),findsOneWidget);
    await tester.tap(find.byTooltip('Save job'));
    expect(saves,1);
    await tester.tap(find.byTooltip('View details'));
    expect(opens,1);
    expect(tester.takeException(),isNull);
  });
  testWidgets('Splash retains its minimum normal-motion duration',(tester) async{
    var complete=false;
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:ConnectionSplash(onComplete:()=>complete=true))));
    await tester.pump(const Duration(milliseconds:2500));
    expect(complete,false);
    await tester.pump(const Duration(milliseconds:699));
    expect(complete,false);
    await tester.pump(const Duration(milliseconds:2));
    expect(complete,true);
  });
  testWidgets('Playground advances mixed spotlight and retains phone preview',(tester) async{
    await tester.pumpWidget(const ClickWorkPoc());
    expect(tester.takeException(),isNull,reason:'Initial splash and underlying header must fit.');
    await tester.pump(const Duration(milliseconds:3300));
    await tester.pumpAndSettle();
    expect(find.text('Office Administrator'),findsOneWidget);
    expect(tester.takeException(),isNull,reason:'Standard phone header and initial spotlight must fit.');
    await tester.tap(find.byTooltip('Next spotlight'));
    await tester.pumpAndSettle();
    expect(find.text('Customer Support'),findsOneWidget);
    expect(find.text('2 of 6'),findsOneWidget);
    expect(tester.takeException(),isNull);
  });
  testWidgets('Compact phone retains spotlight and supports replay without overflow',(tester) async{
    await tester.pumpWidget(const ClickWorkPoc());
    await tester.pump(const Duration(milliseconds:3300));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Preview device and orientation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Compact phone · 320 × 568'));
    await tester.pumpAndSettle();
    expect(find.text('Office Administrator'),findsOneWidget);
    expect(tester.takeException(),isNull,reason:'Compact phone layout');
    await tester.tap(find.byTooltip('Preview device and orientation'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Replay splash animation').last);
    await tester.pump();
    await tester.pump(const Duration(milliseconds:1500));
    expect(tester.takeException(),isNull,reason:'Compact phone splash midpoint');
    await tester.pump(const Duration(milliseconds:1800));
    await tester.pumpAndSettle();
    expect(find.text('Office Administrator'),findsOneWidget);
    expect(tester.takeException(),isNull,reason:'Compact phone splash completion');
  });
  testWidgets('V22 modal shares a scroll surface and closes with Escape',(tester) async{
    await tester.pumpWidget(const ClickWorkPoc());
    await tester.pump(const Duration(milliseconds:3300));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    final dialog=find.byKey(const ValueKey('v22-dialog-scroll'));
    expect(dialog,findsOneWidget);
    expect(find.descendant(of:dialog,matching:find.byTooltip('Close details')),findsOneWidget);
    expect(find.descendant(of:dialog,matching:find.text('Back')),findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(dialog,findsNothing);
    expect(tester.takeException(),isNull);
  });
  testWidgets('Keyboard hides the dock until the viewport recovers',(tester) async{
    await tester.pumpWidget(const ClickWorkPoc());
    await tester.pump(const Duration(milliseconds:3300));
    await tester.pumpAndSettle();
    expect(find.byType(FloatingPill),findsOneWidget);
    tester.view.viewInsets=const FakeViewPadding(bottom:240);
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpAndSettle();
    expect(find.byType(FloatingPill),findsNothing);
    tester.view.resetViewInsets();
    await tester.pumpAndSettle();
    expect(find.byType(FloatingPill),findsOneWidget);
    expect(tester.takeException(),isNull);
  });
  testWidgets('Expired saved opportunity exposes the closed state and still opens',(tester) async{
    var opened=false;
    const job=Opportunity('Sample job','Sample employer','Regular employment','Addis Ababa','15,000','ETB / month','Closed Dec 3','Matches your occupation',expired:true);
    await tester.pumpWidget(MaterialApp(home:Scaffold(body:OrganicFold(job:job,saved:true,onSave:(){},onOpen:()=>opened=true,onHold:(){}))));
    expect(find.text('Applications closed'),findsOneWidget);
    expect(find.text('Matches your occupation'),findsNothing);
    await tester.tap(find.byTooltip('View details'));
    expect(opened,true);
  });
}
