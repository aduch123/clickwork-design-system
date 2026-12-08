import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_ui/clickwork_ui.dart';
void main(){
  test('reference dictionary, counts, Gregorian dates and user search are preserved',(){
    String am(String s)=>referenceTranslate(s,amharic:true);
    expect(am('Find your next job.'),referenceAmharic['Find your next job.']);
    expect(am('2 of 6'),'6 ውስጥ 2');
    expect(am('3 days remaining'),'3 ቀን ቀርቷል');
    expect(am('Search: My exact query'),'ፍለጋ፦ My exact query');
    expect(am('Wed, 16 Dec, 10:00 am'),'ረቡዕ, 16 ዲሴምበር, 10:00 am');
    expect(referenceTranslate('Worker',amharic:false),'Worker');
    expect(am('ClickWork'),'ClickWork');
  });
  testWidgets('changing language retains child state and switches visible copy',(tester)async{
    final value=ValueNotifier(false);
    await tester.pumpWidget(MaterialApp(home:ValueListenableBuilder<bool>(valueListenable:value,builder:(context,am,child)=>CwLocale(amharic:am,child:const CwText('Worker')))));
    expect(find.text('Worker'),findsOneWidget);
    value.value=true;await tester.pump();
    expect(find.text(referenceAmharic['Worker']!),findsOneWidget);
    value.value=false;await tester.pump();expect(find.text('Worker'),findsOneWidget);
    await tester.pumpWidget(const SizedBox());value.dispose();
  });
}
