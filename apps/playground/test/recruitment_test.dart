import 'package:flutter_test/flutter_test.dart';
import 'package:clickwork_playground/recruitment.dart';

void main(){
  test('withdrawing a reschedule restores confirmed attendance',(){
    final state=const RecruitmentState().confirm().reschedule(DateTime(2026,12,17,11),'Available after 10');
    expect(state.status,'reschedule');
    expect(state.request,'2026-12-17 11:00 EAT');
    expect(state.withdraw().status,'confirmed');
  });
  test('repeated requests retain original attendance status',(){
    final state=const RecruitmentState().confirm().reschedule(DateTime(2026,12,17,11),'').reschedule(DateTime(2026,12,18,12),'');
    expect(state.withdraw().status,'confirmed');
    expect(const RecruitmentState().reschedule(DateTime(2026,12,17,11),'').withdraw().status,'');
  });
  test('preferred time must be after fixed demo clock',(){
    expect(RecruitmentState.parseRequestedTime('2026-12-04 09:00'),isNull);
    expect(RecruitmentState.parseRequestedTime('2026-12-04 09:01'),isNotNull);
  });
  test('preferred time matches minute-precision local calendar input',(){
    expect(RecruitmentState.parseRequestedTime('2026-12-04T09:01'),DateTime(2026,12,4,9,1));
    expect(RecruitmentState.parseRequestedTime('2028-02-29 12:00'),DateTime(2028,2,29,12));
    for(final invalid in ['','2027-02-29 12:00','2026-12-32 09:00','2026-13-01 09:00',
      '2026-12-17 24:00','2026-12-17 09:60','2026-12-17','2026-12-17T09:00:30',
      '2026-12-17T09:00Z','2026-12-17T09:00+03:00']){
      expect(RecruitmentState.parseRequestedTime(invalid),isNull,reason:invalid);
    }
  });
}
