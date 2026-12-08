import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_ui/clickwork_ui.dart';

void main(){
  test('V17 breakpoints, gutters, ratios, and dock geometry',(){
    expect(ReferenceViewport.horizontal(320),12);
    expect(ReferenceViewport.horizontal(390),17);
    expect(ReferenceViewport.horizontal(540),closeTo(21.6,.001));
    expect(ReferenceViewport.columns(719),1);
    expect(ReferenceViewport.columns(720),2);
    expect(ReferenceViewport.columns(1050),3);
    expect(ReferenceViewport.columnGap(720),16);
    expect(ReferenceViewport.featureGap(1050),34);
    expect(ReferenceViewport.dockWidth(const Size(540,960)),530);
    expect(ReferenceViewport.dockWidth(const Size(768,1024)),640);
    expect(ReferenceViewport.dockBottom(const Size(844,390)),6);
    expect(ReferenceViewport.bottom(const Size(844,390)),72);
    expect(ReferenceViewport.feedColumns(768,700,largeText:true),2);
    expect(ReferenceViewport.feedColumns(768,680,largeText:true),1);
  });
  for(final width in [320.0,390.0,540.0,768.0,1100.0]){
    for(final scale in [1.0,1.25,1.5,2.0]){
      testWidgets('Discovery wraps at $width px and $scale text scale',(tester)async{
        final size=Size(width,1200);
        tester.view.physicalSize=size;tester.view.devicePixelRatio=1;
        addTearDown(tester.view.resetPhysicalSize);addTearDown(tester.view.resetDevicePixelRatio);
        final discovery=OpenDiscovery(onSelect:(_){},onExplore:(){});
        final scroll=SingleChildScrollView(padding:EdgeInsets.symmetric(horizontal:ReferenceViewport.horizontal(width)),child:discovery);
        final body=MediaQuery(data:MediaQueryData(size:size,textScaler:TextScaler.linear(scale)),child:Scaffold(body:scroll));
        await tester.pumpWidget(MaterialApp(home:body));
        expect(tester.takeException(),isNull);
        expect(find.text('Work today'),findsOneWidget);
      });
    }
  }
}
