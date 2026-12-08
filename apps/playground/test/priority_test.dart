import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_playground/priority.dart';

void main(){
  test('V22 default rank and stable IDs',(){
    expect(rankedPriority(prioritySeed).map((i)=>i.id),['offer-1','invitation-1','interview-1','pick-spot','pick-regular','pick-project']);
  });
  test('Critical interview wins; expired and resolved entries excluded',(){
    const items=[
      PriorityItem(0,'offer','offer',30,true,100,90,2),
      PriorityItem(1,'interview','interview',3,false,95,95,4),
      PriorityItem(2,'expired','job',0,false,65,95,6),
      PriorityItem(3,'resolved','offer',2,true,100,90,0,status:'resolved'),
    ];
    expect(rankedPriority(items).map((i)=>i.id),['interview','offer']);
    expect(rankedPriority(items,eligible:(i)=>i.id!='interview').map((i)=>i.id),['offer']);
  });
  test('Tie is resolved by ID after remaining hours',(){
    const a=PriorityItem(0,'a','job',100,false,65,90,2);
    const b=PriorityItem(1,'b','job',100,false,65,90,2);
    expect(rankedPriority([b,a]).map((i)=>i.id),['a','b']);
  });
}
