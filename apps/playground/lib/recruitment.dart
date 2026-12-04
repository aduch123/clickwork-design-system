/// Local-only V22 recruitment preview state. Dates use the fixed EAT demo clock.
class RecruitmentState {
  const RecruitmentState({this.status='',this.priorStatus='',this.request='',this.note=''});
  final String status,priorStatus,request,note;
  static final demoNow=DateTime(2026,12,4,9);
  static DateTime? parseRequestedTime(String value){
    // Match datetime-local's minute precision and reject normalized overflow.
    // All values are wall-clock EAT in this local-only preview.
    final match=RegExp(r'^(\d{4})-(\d{2})-(\d{2})[ T](\d{2}):(\d{2})
  }
  RecruitmentState confirm()=>const RecruitmentState(status:'confirmed');
  RecruitmentState reschedule(DateTime when,String note)=>RecruitmentState(
    status:'reschedule',priorStatus:status=='reschedule'?priorStatus:status,
    request:'${when.toIso8601String().substring(0,16).replaceFirst('T',' ')} EAT',note:note);
  RecruitmentState withdraw()=>RecruitmentState(status:priorStatus=='confirmed'?'confirmed':'');
}
).firstMatch(value.trim());
    if(match==null)return null;
    final year=int.parse(match[1]!),month=int.parse(match[2]!),day=int.parse(match[3]!);
    final hour=int.parse(match[4]!),minute=int.parse(match[5]!);
    final parsed=DateTime(year,month,day,hour,minute);
    if(parsed.year!=year||parsed.month!=month||parsed.day!=day||
      parsed.hour!=hour||parsed.minute!=minute||!parsed.isAfter(demoNow))return null;
    return parsed;
  }
  RecruitmentState confirm()=>const RecruitmentState(status:'confirmed');
  RecruitmentState reschedule(DateTime when,String note)=>RecruitmentState(
    status:'reschedule',priorStatus:status=='reschedule'?priorStatus:status,
    request:'${when.toIso8601String().substring(0,16).replaceFirst('T',' ')} EAT',note:note);
  RecruitmentState withdraw()=>RecruitmentState(status:priorStatus=='confirmed'?'confirmed':'');
}
