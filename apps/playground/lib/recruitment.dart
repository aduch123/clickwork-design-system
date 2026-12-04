/// Local-only V22 recruitment preview state. Dates use the fixed EAT demo clock.
class RecruitmentState {
  const RecruitmentState({this.status='',this.priorStatus='',this.request='',this.note=''});
  final String status,priorStatus,request,note;
  static final demoNow=DateTime(2026,12,4,9);
  static DateTime? parseRequestedTime(String value){
    final parsed=DateTime.tryParse(value.trim().replaceFirst(' ','T'));
    if(parsed==null||parsed.isUtc||!parsed.isAfter(demoNow))return null;
    return parsed;
  }
  RecruitmentState confirm()=>const RecruitmentState(status:'confirmed');
  RecruitmentState reschedule(DateTime when,String note)=>RecruitmentState(
    status:'reschedule',priorStatus:status=='reschedule'?priorStatus:status,
    request:'${when.toIso8601String().substring(0,16).replaceFirst('T',' ')} EAT',note:note);
  RecruitmentState withdraw()=>RecruitmentState(status:priorStatus=='confirmed'?'confirmed':'');
}
