/// V22 preview priority policy. No production ranking or wall-clock dependency.
class PriorityItem {
  const PriorityItem(this.index,this.id,this.kind,this.hours,this.action,this.impact,this.relevance,this.age,{this.status='active'});
  final int index;
  final String id,kind,status;
  final double hours,impact,relevance,age;
  final bool action;
  double get urgency=>(1-hours/168).clamp(0.0,1.0).toDouble()*100;
  double get freshness=>(1-age/168).clamp(0.0,1.0).toDouble()*100;
  bool get critical=>kind=='interview'?hours<=6:(kind=='offer'||kind=='invitation')&&action&&hours<=12;
  int get tier=>critical?0:action&&kind!='job'?1:kind=='interview'?2:3;
  double get score=>.35*urgency+.25*(action?100:0)+.20*impact+.15*relevance+.05*freshness;
}
const prioritySeed=[
  PriorityItem(2,'interview-1','interview',289,false,95,95,4),
  PriorityItem(0,'offer-1','offer',30,true,100,90,2),
  PriorityItem(1,'invitation-1','invitation',72,true,80,85,1),
  PriorityItem(3,'pick-spot','job',264,false,65,95,6),
  PriorityItem(4,'pick-regular','job',336,false,65,90,20),
  PriorityItem(5,'pick-project','job',240,false,65,82,3),
];
List<PriorityItem> rankedPriority(Iterable<PriorityItem> items,{bool Function(PriorityItem)? eligible}){
  final result=items.where((i)=>i.status=='active'&&i.hours>0&&(eligible?.call(i)??true)).toList();
  result.sort((a,b){
    var comparison=a.tier.compareTo(b.tier);
    if(comparison==0)comparison=b.score.compareTo(a.score);
    if(comparison==0)comparison=a.hours.compareTo(b.hours);
    if(comparison==0)comparison=a.id.compareTo(b.id);
    return comparison;
  });
  return result;
}
