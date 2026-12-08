import 'dart:math' as math;
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:clickwork_ui/clickwork_ui.dart';
import 'fixtures.dart';
import 'priority.dart';
import 'recruitment.dart';

export 'fixtures.dart';

void main() => runApp(const ClickWorkPoc());

class ClickWorkPoc extends StatelessWidget {
  const ClickWorkPoc({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(debugShowCheckedModeBanner: false,
    title: 'ClickWork Design Playground', theme: CW.theme, home: const Playground());
}

class Playground extends StatefulWidget {
  const Playground({super.key});
  @override
  State<Playground> createState() => _PlaygroundState();
}

class _PlaygroundState extends State<Playground> with TickerProviderStateMixin {
  final _logoKey=GlobalKey(),_wordKey=GlobalKey();
  // QA-only direct viewport. The default playground and worker UI are unchanged.
  final _qa=Uri.base.queryParameters;
  bool get _directCapture=>['home','splash'].contains(_qa['parity']);
  @override void initState(){
    super.initState();
    if(!_directCapture)return;
    currentWindow=true;showSplash=_qa['parity']=='splash';
    amharic=_qa['locale']=='am';reduced=_qa['motion']=='reduce';
    final scale=double.tryParse(_qa['scale']??'1')??1;
    textScale=[1.0,1.25,1.5,2.0].contains(scale)?scale:1;
    if(showSplash)return;
    WidgetsBinding.instance.addPostFrameCallback((_){
      if(!mounted)return;
      final state=_qa['scenario'];if(state!=null&&state!='Standard')setScenario(state);
      final id=_qa['spot'];if(id!=null){final matches=rankedItems.where((item)=>item.id==id);if(matches.isNotEmpty)setState(()=>activeSpot=matches.first.index);}
      final target=_qa['panel'];if(target=='reader'){openJob(0);}else if(target=='appointment'&&entries.isNotEmpty){openActivity(entries.first);}else if(target=='offer'){openSpot(0);}
      WidgetsBinding.instance.addPostFrameCallback((_){if(!mounted)return;final y=double.tryParse(_qa['y']??'0')??0;if(scrolls[0].hasClients&&y>0)scrolls[0].jumpTo(y.clamp(0.0,scrolls[0].position.maxScrollExtent).toDouble());});
    });
  }
  final _dialogScope=FocusScopeNode(debugLabel:'V22 dialog'),_dialogHeading=FocusNode(debugLabel:'V22 heading',skipTraversal:true);
  FocusNode? _returnFocus;
  final _dockFocus=List.generate(5,(i)=>FocusNode(debugLabel:'V22 dock $i'));
  final _dialogScroll=ScrollController(keepScrollOffset:false);
  bool get keyboardOpen=>MediaQuery.viewInsetsOf(context).bottom>0;
  bool amharic=false;
  late final AnimationController _nav=AnimationController(vsync:this,duration:ReferenceMotion.navigation,value:1);
  late final AnimationController _deck=AnimationController(vsync:this,duration:ReferenceMotion.deck,value:1);
  int _previous=0,_direction=1,_deckStep=0;
  final sizes = const [Size(320,568), Size(390,844), Size(430,932), Size(540,960), Size(768,1024), Size(800,1280)];
  final names = const ['Compact phone','Standard phone','Large phone','Foldable','Tablet','Large tablet'];
  final scrolls = List.generate(5, (_) => ScrollController());
  final search = TextEditingController(),homeSearch=TextEditingController();
  String appliedQuery='';
  final saved = <int>{}, hidden = <int>{}, read = <String>{}, demoted = <String>{}, resolved = <int>{};
  int selected = 1, destination = 0, splashGeneration = 0, activeSpot = 0;
  bool landscape = false, showSplash = true, reduced = false, currentWindow = false;
  bool latest = false, refreshing = false, offline = false;
  RecruitmentState appointment=const RecruitmentState();
  bool get confirmed=>appointment.status=='confirmed';
  bool get reschedule=>appointment.status=='reschedule';
  final requestedTime=TextEditingController(),employerNote=TextEditingController(),occupationDraft=TextEditingController();
  String preferredOccupation='';
  bool get profileIncomplete=>scenario=='Incomplete profile'&&preferredOccupation.isEmpty;
  bool occupationRequired=false;
  String recruitmentForm='',formError='';
  final List<AgendaEntry> history=[];
  static const busyRoles=['Retail Assistant','Project Assistant','Marketing Assistant','Office Administrator','Event Service Assistant','Warehouse Coordinator'];
  static const busyUpdates=['Warehouse Coordinator','Customer Support','Retail Assistant','Junior Graphic Designer','Office Administrator','Event Service Assistant'];
  double textScale = 1,_sheetDrag=0;
  bool _closing=false;
  String loadMode='Approved hybrid',network='Connected',loadPhase='ready';
  String refreshTitle='',refreshSubtitle='';
  int loadGeneration=0,revealStage=3;
  double pullDistance=0;
  final List<Timer> _loadTimers=[];
  bool get failedNetwork=>network=='Offline'||network=='Request failed';
  bool get coldFailed=>loadPhase=='cold-failed';
  int get loadMs=>network=='Slow connection'?4400:2100;
  late final AnimationController _dismiss=AnimationController(vsync:this,duration:ReferenceMotion.close,value:0);
  String filter = '', location = 'Addis Ababa', scenario = 'Standard';
  String _notice='',_lastNotice='';
  Timer? _noticeTimer;
  bool _responseInJourney=false;
  String get notice=>_notice;
  set notice(String value){
    _noticeTimer?.cancel();_notice=value;
    if(value.isEmpty)return;
    _lastNotice=value;
    _noticeTimer=Timer(const Duration(milliseconds:1600),(){if(mounted)setState(()=>_notice='');});
  }
  String? panel;
  String? reportReason;
  bool reportRequired=false;
  final shareController=TextEditingController();
  final shareFocus=FocusNode();
  final sampleReports=<({int job,String reason})>[];
  String workType(int id)=>opportunities[id].type.split(' · ').first;
  void normalizeSpot(){final ids=deckIds;if(!ids.contains(activeSpot))activeSpot=ids.isEmpty?0:ids.first;}
  int? activeJob;
  String activeActivity = 'interview';
  bool get isReduced => reduced || MediaQuery.of(context).disableAnimations;
  Duration motion(int milliseconds) => Duration(milliseconds: isReduced ? 0 : milliseconds);
  List<PriorityItem> get rankedItems {
    if(scenario=='Empty marketplace')return [];
    final jobsOnly=['New worker','Incomplete profile','Long content','Undisclosed salary'].contains(scenario);
    final seed=[...prioritySeed,if(scenario=='Busy recruitment')for(var i=0;i<6;i++)PriorityItem(6+i,'busy-invite-$i','invitation',18.0+9*i,true,80,85.0-i,i+2.0)];
    return rankedPriority(seed,eligible:(item){
      final i=item.index;
      return !resolved.contains(i)&&!(i==3&&hidden.contains(3))&&!(i==4&&(hidden.contains(0)||scenario=='Expired opportunity'))&&!(i==5&&hidden.contains(2))&&!(jobsOnly&&i<3)&&!(scenario=='No personalized matches'&&i>=3)&&!(scenario=='Expired opportunity'&&i==0);
    });
  }
  List<int> get deckIds=>rankedItems.map((i)=>i.index).toList();
  String hoursRemaining(double hours){
    final n=hours.round();
    return n<1?'Less than an hour':n<=24?'$n hour${n==1?'':'s'}':'${n~/24} day${n~/24==1?'':'s'}${n%24==0?'':' ${n%24}h'}';
  }
  SpotlightItem spotlightFor(int id){
    if(id>=6)return SpotlightItem('Employer invitation',busyRoles[id-6],'An employer invited you to apply','Review invitation','','Respond · ${hoursRemaining(18.0+9*(id-6))} remaining');
    if(id==2)return SpotlightItem(spotlight[id].label,spotlight[id].title,spotlight[id].meta,spotlight[id].pay,spotlight[id].unit,confirmed?'Attendance confirmed':reschedule?'Reschedule request pending':'Review your appointment details');
    if(id>=3){
      final job=displayedJob(id==3?3:id==4?0:2);
      return SpotlightItem('Picked for you',job.title,id==3?'Full-time · Addis Ababa':job.meta,job.pay,job.unit,job.reason);
    }
    return spotlight[id];
  }
  List<AgendaEntry> get entries {
    if(['New worker','Incomplete profile','Empty marketplace'].contains(scenario))return [];
    return [
      ...history,
      AgendaEntry(id:'interview',title:reschedule?'Reschedule requested':confirmed?'Attendance confirmed':'Interview scheduled',
        subtitle:'Customer Support · Wed 16 Dec, 10:00 am',icon:Icons.calendar_today_outlined,unread:!read.contains('interview')),
      AgendaEntry(id:'review',title:'Application under review',subtitle:'Marketing Assistant · 2 hours ago',icon:Icons.schedule,unread:!read.contains('review')),
      AgendaEntry(id:'submitted',title:'Application submitted',subtitle:'Office Administrator · Dec 2',icon:Icons.check,unread:!read.contains('submitted')),
      if(scenario=='Busy recruitment')for(var i=0;i<12;i++)AgendaEntry(id:'busy-$i',title:i%3==0?'Application submitted':'Application under review',subtitle:'${busyUpdates[i%6]} · ${3+i} hours ago',icon:i%3==0?Icons.check:Icons.schedule,unread:!read.contains('busy-$i')),
    ];
  }
  @override
  void dispose() {
    for (final controller in scrolls) { controller.dispose(); }
    for(final timer in _loadTimers){timer.cancel();}
    _noticeTimer?.cancel();
    for(final node in _dockFocus){node.dispose();}
    _dialogScroll.dispose();
    _dialogScope.dispose();_dialogHeading.dispose();requestedTime.dispose();employerNote.dispose();occupationDraft.dispose();shareController.dispose();shareFocus.dispose();search.dispose(); homeSearch.dispose(); _nav.dispose(); _deck.dispose(); _dismiss.dispose(); super.dispose();
  }
  void cancelLoad(){
    for(final timer in _loadTimers){timer.cancel();}
    _loadTimers.clear();loadGeneration++;
    if(mounted)setState((){loadPhase='ready';showSplash=false;refreshing=false;refreshTitle='';refreshSubtitle='';revealStage=3;pullDistance=0;});
  }
  void later(int milliseconds,VoidCallback fn){
    final generation=loadGeneration;
    _loadTimers.add(Timer(Duration(milliseconds:milliseconds),(){if(mounted&&generation==loadGeneration)fn();}));
  }
  void replay() {
    cancelLoad();
    if(scrolls[0].hasClients)scrolls[0].jumpTo(0);
    final branded=loadMode=='Approved hybrid'||loadMode=='B — Branded arrival';
    final minimum=branded?(isReduced?180:3200):0;
    setState((){destination=0;panel=null;showSplash=branded;splashGeneration++;loadPhase='cold';revealStage=0;});
    if(failedNetwork){
      later(math.max(minimum,loadMs),()=>setState((){showSplash=false;loadPhase='cold-failed';}));
      return;
    }
    if(branded||loadMode=='C — Progressive reveal'){
      for(var i=0;i<3;i++){
        final stage=i+1;
        later(ReferenceLoad.revealAt(loadMs,i),()=>setState(()=>revealStage=stage));
      }
    }
    later(math.max(minimum,loadMs),()=>setState((){loadPhase='ready';showSplash=false;revealStage=3;}));
  }
  void navigate(int index) {
    if(index!=destination&&loadPhase!='ready')cancelLoad();
    if (index == 0 && destination==0 && scrolls[0].hasClients) {
      if(isReduced){scrolls[0].jumpTo(0);}else{scrolls[0].animateTo(0,duration:const Duration(milliseconds:220),curve:ReferenceMotion.out);}
    }
    if(index!=destination){
      _previous=destination;_direction=index>destination?1:-1;
      setState(() { destination = index; panel = null; });
      if(isReduced){_nav.value=1;}else{_nav.forward(from:0);}
    }else{setState(()=>panel=null);}
  }
  void explore([String value = '',String query='']) {
    FocusManager.instance.primaryFocus?.unfocus();
    setState(() { filter = value; appliedQuery=query; search.text=query; });
    navigate(1);
    if(scrolls[1].hasClients)scrolls[1].jumpTo(0);
  }
  void refine(String value){setState(()=>filter=value);if(scrolls[1].hasClients)scrolls[1].jumpTo(0);}
  void focusDialog(){
    if(panel==null)_returnFocus=FocusManager.instance.primaryFocus;
    WidgetsBinding.instance.addPostFrameCallback((_){if(mounted&&panel!=null)_dialogHeading.requestFocus();});
  }
  void restoreFocus(){
    final previous=_returnFocus;_returnFocus=null;
    WidgetsBinding.instance.addPostFrameCallback((_){
      if(!mounted||panel!=null)return;
      if(previous!=null&&previous.context!=null&&previous.canRequestFocus&&previous is! FocusScopeNode){previous.requestFocus();}
      else if(_dockFocus[destination].context!=null){_dockFocus[destination].requestFocus();}
    });
  }
  void openPanel(String value){focusDialog();setState(()=>panel=value);}
  Future<void> closePanel() async {
    if(panel==null||_closing)return;
    if(isReduced){setState((){panel=null;_sheetDrag=0;});restoreFocus();return;}
    final closingPanel=panel;
    setState(()=>_closing=true);
    await _dismiss.forward(from:0);
    if(!mounted)return;
    setState((){if(panel==closingPanel){panel=null;}_closing=false;_sheetDrag=0;});
    _dismiss.value=0;restoreFocus();
  }
  void openJob(int id){activeJob=id;openPanel('reader');}
  void actions(int id){activeJob=id;openPanel('actions');}
  void toggle(int id) => setState(() { final added=saved.add(id);if(!added)saved.remove(id);notice=added?'Job saved':'Job removed from saved'; });
  void move(int delta) {
    final ids = deckIds;
    if (ids.isEmpty) return;
    final index = math.max(0, ids.indexOf(activeSpot));
    final next=ids[(index+delta).clamp(0,ids.length-1).toInt()];
    if(next==activeSpot)return;
    _deckStep=delta;
    setState(()=>activeSpot=next);
    if(isReduced){_deck.value=1;}else{_deck.forward(from:0);}
  }
  void openSpot(int id) {
    if (id == 3) { openJob(3); return; }
    if (id == 4) { openJob(0); return; }
    if (id == 5) { openJob(2); return; }
    focusDialog();setState(() { activeSpot=id;activeActivity=id==2?'interview':'spot-$id';read.add(activeActivity);recruitmentForm='';formError='';panel=id==0?'journey':'activity'; });
  }
  void openActivity(AgendaEntry item) {
    focusDialog();setState(() { read.add(item.id); activeActivity = item.id; recruitmentForm='';formError='';panel = 'activity'; });
  }
  void resolveSpot(String response) {
    focusDialog();
    setState(() {
    _responseInJourney=panel=='journey';
    final id=int.parse(activeActivity.substring(5));final item=spotlightFor(id);
    resolved.add(id);history.insert(0,AgendaEntry(id:'history-$id',title:response,subtitle:'${item.title} · Just now',icon:Icons.check,unread:false));
    read.add('history-$id');final ids=deckIds;if(!ids.contains(activeSpot))activeSpot=ids.isEmpty?0:ids.first;
    panel='response-recorded';recruitmentForm='';notice='Sample response recorded';
    });
  }
  Future<void> refresh() async {
    if(refreshing||loadPhase=='cold'||coldFailed)return;
    cancelLoad();
    setState((){refreshing=true;loadPhase='refresh';refreshTitle='Refreshing opportunities';refreshSubtitle='Your current view stays available';});
    later(loadMs,(){
      setState((){
        refreshing=false;
        if(failedNetwork){loadPhase='refresh-failed';refreshTitle=network=='Offline'?'You’re offline':'Refresh failed';refreshSubtitle='Showing your last loaded sample content';}
        else{loadPhase='refresh-complete';refreshTitle='You’re up to date';refreshSubtitle='Sample refresh completed';}
      });
      if(!failedNetwork)later(1500,cancelLoad);
    });
  }
  bool handlePull(ScrollNotification n){
    if(loadPhase!='ready'||destination!=0)return false;
    if(n is OverscrollNotification&&n.metrics.pixels<=n.metrics.minScrollExtent&&n.overscroll<0){
      setState(()=>pullDistance=(pullDistance-n.overscroll).clamp(0.0,160.0).toDouble());
    }
    if(n is ScrollEndNotification&&pullDistance>0){
      final go=pullDistance>=ReferenceLoad.pullThreshold;
      setState(()=>pullDistance=0);if(go)refresh();
    }
    return false;
  }
  void setScenario(String value) {cancelLoad();setState(() {
    scenario = value; preferredOccupation='';occupationDraft.clear();occupationRequired=false;offline = value == 'Offline with cache'; saved.clear(); hidden.clear(); read.clear();
    resolved.clear(); demoted.clear();sampleReports.clear();reportReason=null;reportRequired=false;appointment=const RecruitmentState();history.clear();recruitmentForm='';formError='';network='Connected';activeSpot=['New worker','Long content','Undisclosed salary','Incomplete profile'].contains(value)?3:0;if(value=='Expired opportunity')saved.add(0);
    latest = false; destination = 0; filter = ''; appliedQuery='';search.clear();homeSearch.clear();location='Addis Ababa'; panel = null; notice = '';
  });if(value=='Offline with cache'||value=='Offline first launch'){setState(()=>network='Offline');if(value=='Offline first launch'){replay();}else{refresh();}}}
  List<int> listings({bool onlySaved = false, bool applyFilter = false}) {
    if (scenario == 'Empty marketplace' && !onlySaved) return [];
    if (scenario == 'No personalized matches' && !latest && !applyFilter && !onlySaved) return [];
    final result = <int>[];
    for (var i = 0; i < opportunities.length; i++) {
      if (i >= 3 && !onlySaved && !applyFilter) continue;
      if(scenario=='Expired opportunity'&&i==0&&!onlySaved)continue;
      final job = displayedJob(i);
      if (onlySaved ? !saved.contains(i) : hidden.contains(i)) continue;
      if (applyFilter) {
        final query = appliedQuery.trim().toLowerCase();
        if (query.isNotEmpty && ![job.title,job.employer,job.type,job.meta].expand((text)=>[text,referenceTranslate(text,amharic:true)]).join(' ').toLowerCase().contains(query)) continue;
        if (filter == 'Daily work' && !job.type.startsWith('Daily')) continue;
        if (filter == 'Regular jobs' && !job.type.startsWith('Regular')) continue;
        if (filter == 'Projects' && !job.type.startsWith('Project')) continue;
        if (filter == 'Recurring' && !job.type.startsWith('Recurring')) continue;
        if (filter == 'Remote' && !job.meta.contains('Remote')) continue;
        if (filter == 'Nearby' && ((!['Addis Ababa','Anywhere'].contains(location))||i==2)) continue;
        if (filter == 'Work today') continue;
        if (filter == 'New this week' && i >= 3) continue;
      }
      result.add(i);
    }
    if(applyFilter)return [for(final id in filter=='New this week'?[0,2,1]:filter=='Nearby'?[0,1,4,3]:[3,0,1,2,4]) if(result.contains(id))id];
    if (latest && !onlySaved && !applyFilter) return [for(final id in [1,2,0]) if(result.contains(id)) id];
    if (!onlySaved && !applyFilter) result.sort((a,b) {
      final x = demoted.contains(workType(a)) ? 1 : 0;
      final y = demoted.contains(workType(b)) ? 1 : 0;
      return x == y ? a.compareTo(b) : x.compareTo(y);
    });
    return result;
  }
  Opportunity displayedJob(int id) {
    final j=opportunities[id];
    final long=scenario=='Long content'&&(id==0||id==3),missing=scenario=='Undisclosed salary'&&[0,1,3].contains(id),identity=scenario=='Private employer';
    final unavailable=identity&&id==1;
    return Opportunity(long?'Senior Digital Communications and Community Engagement Coordinator for Regional Development Programs':j.title,
      unavailable?'Employer undisclosed':j.employer,
      unavailable?'${j.type.split(' · ').first} · Identity not available':j.type,
      long&&id==0?'Addis Ababa · Full-time · Hybrid · Regional travel required':j.meta,
      missing?'Compensation not disclosed':j.pay,missing?'':j.unit,
      scenario=='Expired opportunity'&&id==0?'Closed Dec 3':j.schedule,
      (scenario=='New worker'||profileIncomplete)?'Browse available opportunities':j.reason,
      company:j.company&&!(identity&&id==0),photo:j.photo&&!unavailable,identityHidden:unavailable,expired:scenario=='Expired opportunity'&&id==0);
  }
  Widget jobCard(int id) => OrganicFold(job: displayedJob(id), saved: saved.contains(id),
    onSave: () => toggle(id), onOpen: () => openJob(id), onHold: () => actions(id));

  Widget deckWidget() {
    final ids = deckIds;
    if(ids.isEmpty)return scenario=='Empty marketplace'?empty('Nothing new just yet','New opportunities and recruitment actions will appear here when available.'):const CwText('No featured opportunities or actions right now. Explore jobs below.');
    final index = math.max(0, ids.indexOf(activeSpot));
    final id = ids[index];
    return Column(children: [
      ReferenceDeckSwipe(enabled:ids.length>1&&loadPhase=='ready'&&panel==null,reducedMotion:isReduced,onStep:move,
        child: Stack(children: [
          if (ids.length > 2) Positioned(left:18,right:18,bottom:0,height:54,child:DecoratedBox(decoration:BoxDecoration(color:const Color(0xffd3dfcf),borderRadius:const BorderRadius.only(topLeft:Radius.circular(16),topRight:Radius.circular(40),bottomRight:Radius.circular(15),bottomLeft:Radius.circular(22))))),
          if (ids.length > 1) Positioned(left:9,right:9,bottom:7,height:54,child:DecoratedBox(decoration:BoxDecoration(color:const Color(0xffaacdb7),borderRadius:const BorderRadius.only(topLeft:Radius.circular(16),topRight:Radius.circular(40),bottomRight:Radius.circular(15),bottomLeft:Radius.circular(22))))),
          Padding(padding:EdgeInsets.only(bottom:ids.length > 1 ? 16 : 0),child:AnimatedSize(duration:isReduced?Duration.zero:ReferenceMotion.deckHeight,curve:ReferenceMotion.out,alignment:Alignment.topCenter,
            child:AnimatedBuilder(animation:_deck,builder:(context,child){final p=ReferenceMotion.out.transform(_deck.value);return Opacity(opacity:.55+.45*p,child:Transform.translate(offset:Offset(_deckStep*22*(1-p),0),child:Transform.rotate(angle:_deckStep*math.pi/120*(1-p),child:Transform.scale(scale:.96+.04*p,child:child))));},
            child:SculpturalSpotlight(key:ValueKey(id),item:spotlightFor(id),onOpen:()=>openSpot(id),saved:id==4?saved.contains(0):id==5?saved.contains(2):saved.contains(3),onSave:id>=3&&id<=5?()=>toggle(id==4?0:id==5?2:3):null)))),
        ])),
      if(ids.length>1)...[
      const SizedBox(height:8),
      Row(children: [
        IconButton.outlined(tooltip:'Previous spotlight',onPressed:index==0?null:()=>move(-1),style:IconButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,fixedSize:const Size(44,44),minimumSize:const Size(44,44),backgroundColor:CW.white,disabledBackgroundColor:CW.white.withValues(alpha:.35),side:BorderSide(color:const Color(0xffcbd9ce).withValues(alpha: index == 0 ? 0.35 : 1.0))),icon:ReferenceIcon('previous',size:17,color:index==0?const Color(0xffa8bfb4):CW.jade)),
        Expanded(child: Row(mainAxisAlignment:MainAxisAlignment.center,children:[
          Flexible(child: Wrap(spacing:6,runSpacing:4,alignment:WrapAlignment.center,children:[
            for(var i=0;i<ids.length&&ids.length<=7;i++) AnimatedContainer(duration:motion(180),width:i==index?19:6,height:6,
              decoration:BoxDecoration(color:i==index?CW.jade:const Color(0xffbbc9be),borderRadius:BorderRadius.circular(10))),
          ])),
          const SizedBox(width:8),CwText('${index+1} of ${ids.length}',style:CW.text(11,color:CW.muted,weight:FontWeight.w600)),
        ])),
        IconButton.outlined(tooltip:'Next spotlight',onPressed:index==ids.length-1?null:()=>move(1),style:IconButton.styleFrom(visualDensity:VisualDensity.standard,tapTargetSize:MaterialTapTargetSize.shrinkWrap,fixedSize:const Size(44,44),minimumSize:const Size(44,44),backgroundColor:CW.white,disabledBackgroundColor:CW.white.withValues(alpha:.35),side:BorderSide(color:const Color(0xffcbd9ce).withValues(alpha: index == ids.length - 1 ? 0.35 : 1.0))),icon:ReferenceIcon('chevron',size:17,color:index==ids.length-1?const Color(0xffa8bfb4):CW.jade)),
      ]),
      ],
      const SizedBox(height:2),
    ]);
  }
  Widget empty(String title, String body, {VoidCallback? action, String label = 'Explore'}) => Container(
    padding: const EdgeInsets.all(20), decoration: BoxDecoration(color:CW.white,borderRadius:BorderRadius.circular(22),border:Border.all(color:CW.line)),
    child: Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      CwText(title,style:CW.text(18,weight:FontWeight.w700,displayFace:true)),const SizedBox(height:8),
      CwText(body,style:CW.text(13,color:CW.muted)),
      if(action!=null) ...[const SizedBox(height:12),OutlinedButton(onPressed:action,child:CwText(label))],
    ]));
  Widget feedControls() => Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    SectionHeading(latest?'Recently posted':'Recommended for you',action:'See all',onAction:()=>explore()),
    CwText(latest?'Newest sample opportunities':profileIncomplete?'Explore opportunities while you build your profile':'Based on your profile and work preferences',style:CW.text(12,color:CW.muted)),
    const SizedBox(height:12),
    Wrap(spacing:7,runSpacing:4,children:[
      for(final value in ['For you','Latest']) ...[
        ChoiceChip(label:CwText(value),selected:latest==(value=='Latest'),onSelected:(_)=>setState(()=>latest=value=='Latest'),
          selectedColor:CW.petrol,backgroundColor:CW.ivory,showCheckmark:false,
          labelStyle:CW.text(12,color:latest==(value=='Latest')?CW.white:CW.ink,weight:FontWeight.w600),
          side:const BorderSide(color:CW.line),shape:const StadiumBorder()),
      ],
    ]),
    const SizedBox(height:8),
  ]);
  Widget grid(List<int> ids,double w) {
    if(ids.isEmpty){if(scenario=='Empty marketplace')return empty('No open opportunities right now','Check again later or refresh the feed. Your saved items and activity are still available.',action:refresh,label:'Refresh opportunities');if(scenario=='No personalized matches'&&!latest&&destination==0)return empty('No personalized matches yet','There are still jobs to explore. Browse all opportunities or try a different work type.',action:()=>explore(),label:'Explore opportunities');return empty('No opportunities to show','Try changing your filters or check the latest opportunities.',action:()=>setState((){latest=true;filter='';search.clear();}),label:'Clear filters');}
    return LayoutBuilder(builder:(context,c){
      final cols=ReferenceViewport.feedColumns(w,c.maxWidth,largeText:textScale>1.25);
      final gap=ReferenceViewport.columnGap(w);
      final cardWidth=(c.maxWidth-(cols-1)*gap)/cols;
      return Wrap(spacing:gap,runSpacing:14,children:[for(final id in ids) SizedBox(width:cardWidth,child:ReferenceSkeleton(masked:destination==0&&revealStage<3,kind:'card',child:jobCard(id)))]);
    });
  }
  EdgeInsets contentPadding(double w) {final h=currentWindow?MediaQuery.sizeOf(context).height:landscape?sizes[selected].width:sizes[selected].height;final size=Size(w,h);final side=ReferenceViewport.horizontal(w);return EdgeInsets.fromLTRB(side,ReferenceViewport.top(size),side,keyboardOpen?24:ReferenceViewport.bottom(size));}
  Widget home(double w) => NotificationListener<ScrollNotification>(onNotification:handlePull,child:CustomScrollView(
    controller:scrolls[0],physics:const AlwaysScrollableScrollPhysics(),slivers:[
      SliverPadding(padding:contentPadding(w).copyWith(bottom:0),sliver:SliverList.list(children:[
        HomeHeader(hideBrand:showSplash,hasUnread:entries.any((e)=>e.unread)||rankedItems.any((e)=>e.kind!='job'&&!read.contains(e.kind=='interview'?'interview':'spot-${e.index}')),location:location,logoKey:_logoKey,wordKey:_wordKey,onWorkspace:()=>openPanel('workspace'),onNotifications:()=>openPanel('notifications'),
          onLocation:()=>openPanel('location'),onSearch:()=>explore(),onFilter:()=>openPanel('filters'),onReplay:replay,searchController:homeSearch,onSubmitted:(q)=>explore('',q.trim())),
        if(offline) Padding(padding:const EdgeInsets.only(top:8),child:CwText('Offline · showing cached content',style:CW.text(12,color:CW.jade))),
        const SizedBox(height:17),
        if(w>=720) LayoutBuilder(builder:(context,c){final gap=ReferenceViewport.featureGap(w),feature=(c.maxWidth-gap)*ReferenceViewport.featureFraction(w);return Row(crossAxisAlignment:CrossAxisAlignment.start,children:[SizedBox(width:feature,child:ReferenceSkeleton(masked:revealStage<1,kind:'spot',child:deckWidget())),SizedBox(width:gap),Expanded(child:Padding(padding:const EdgeInsets.only(left:5),child:OpenDiscovery(onSelect:explore,onExplore:()=>explore())))]);}) else ...[ReferenceSkeleton(masked:revealStage<1,kind:'spot',child:deckWidget()),const SizedBox(height:14),OpenDiscovery(onSelect:explore,onExplore:()=>explore())],
        const SizedBox(height:20),
        if(scenario=='New worker')empty('Your activity starts here','Follow applications, interviews and offers in one place when you start applying.',action:()=>explore(),label:'Explore opportunities') else ReferenceSkeleton(masked:revealStage<2,kind:'activity',child:Agenda(entries:entries,onOpen:openActivity,onAll:()=>openPanel('activity-all'),adaptive:true,limit:scenario=='Busy recruitment'?3:null,moreCount:scenario=='Busy recruitment'?entries.length:null)),
        if(profileIncomplete)...[
          const SizedBox(height:14),empty('Make your matches more relevant','Add your preferred occupation to improve recommendations. You can still browse every job.',action:editOccupation,label:'Complete profile'),
        ],
        const SizedBox(height:21),
      ])),
      SliverPersistentHeader(pinned:true,delegate:_FeedHeader(height:textScale>=2?258:textScale>=1.5?205:textScale>1.25?178:amharic?150:126,child:ColoredBox(color:CW.ivory,
        child:Padding(padding:EdgeInsets.symmetric(horizontal:ReferenceViewport.horizontal(w)),child:feedControls())))),
      SliverPadding(padding:contentPadding(w).copyWith(top:6),sliver:SliverToBoxAdapter(child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[grid(listings(),w),const SizedBox(height:12),const Divider(height:1,color:CW.line),Padding(padding:const EdgeInsets.fromLTRB(0,12,0,6),child:CwText('Design preview · Sample employment data',textAlign:TextAlign.center,style:CW.text(11,color:CW.muted)))]))),
    ]));
  Widget page(double w,int id) => SingleChildScrollView(controller:scrolls[id],padding:contentPadding(w),child:
    Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      CwText('ClickWork / Worker',style:CW.text(11,color:CW.jade,weight:FontWeight.w600)),const SizedBox(height:6),
      CwText(id==2?'My work':FloatingPill.labels[id],style:CW.text(30,displayFace:true,weight:FontWeight.w700,color:CW.petrol)),
      const SizedBox(height:6),CwText('Supporting screen preview · Not a final design',style:CW.text(12,color:CW.muted)),const SizedBox(height:20),
      if(id==1) ...[
        ReferenceSearch(controller:search,onSubmitted:(q)=>explore(filter,q.trim()),onFilter:()=>openPanel('filters')),
        const SizedBox(height:18),
        Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
          CwText(appliedQuery.isNotEmpty?'Search: $appliedQuery':filter.isEmpty?'All opportunities':filter,style:CW.text(20,displayFace:true,weight:FontWeight.w600,variableWeight:650)),
          const SizedBox(height:3),CwText('${listings(applyFilter:true).length} sample ${listings(applyFilter:true).length==1?'opportunity':'opportunities'}',style:CW.text(11,color:CW.muted)),
        ])),if(filter.isNotEmpty||appliedQuery.isNotEmpty)TextButton(onPressed:()=>explore(),child:const CwText('Clear'))]),
        const SizedBox(height:8),Wrap(spacing:7,runSpacing:7,children:[for(final f in ['',...OpenDiscovery.types,...OpenDiscovery.filters])
          OutlinedButton(onPressed:()=>refine(f),style:OutlinedButton.styleFrom(minimumSize:const Size(0,44),backgroundColor:filter==f?CW.petrol:CW.white,foregroundColor:filter==f?CW.white:CW.ink,side:BorderSide(color:filter==f?CW.petrol:CW.line),padding:const EdgeInsets.symmetric(horizontal:13,vertical:8)),child:CwText(f.isEmpty?'All opportunities':f,style:CW.text(12,weight:FontWeight.w600,variableWeight:650,color:filter==f?CW.white:CW.ink)))]),
        const SizedBox(height:12),if(listings(applyFilter:true).isEmpty)empty('No matching opportunities','Try another work type, location or search. No same-day shifts are included in this sample.',action:()=>explore(),label:'Show all jobs')else grid(listings(applyFilter:true),w),
      ] else if(id==2) ...[
        SectionHeading('Saved opportunities'),
        if(saved.isEmpty) CwText('No saved jobs yet. Use the bookmark on any opportunity.',style:CW.text(13,color:CW.muted)) else grid(listings(onlySaved:true),w),
        const SizedBox(height:22),Agenda(entries:entries,onOpen:openActivity,onAll:()=>openPanel('activity-all'),fullAppointment:true),
      ] else if(id==3) CwText('Messages are not part of this design study. This tab stays selected while you navigate the prototype.',style:CW.text(13,color:CW.muted))
      else ...[
        CwText('Selam',style:CW.text(24,weight:FontWeight.w700)),const SizedBox(height:16),
        ListTile(title:const CwText('Language'),subtitle:CwText(amharic?'አማርኛ':'English',translate:false),onTap:()=>openPanel('language')),
        ListTile(title:const CwText('Switch workspace'),onTap:()=>openPanel('workspace')),
        ListTile(title:const CwText('Job location'),onTap:()=>openPanel('location')),
        ListTile(leading:const Icon(Icons.visibility_outlined),title:const CwText('Job discovery preferences'),subtitle:CwText('${hidden.length} hidden opportunities'),
          onTap:()=>openPanel('preferences')),
        ListTile(title:const CwText('Preview connection & refresh'),onTap:()=>openPanel('connection')),
        ListTile(leading:const Icon(Icons.replay),title:const CwText('Replay splash animation'),onTap:replay),
        if(profileIncomplete)empty('Make your matches more relevant','Add your preferred occupation to improve recommendations. You can still browse every job.',action:editOccupation,label:'Complete profile'),
        if(preferredOccupation.isNotEmpty)...[const CwText('Preferred occupation'),CwText(preferredOccupation,translate:false)],
      ],
    ]));
  void editOccupation(){occupationDraft.text=preferredOccupation;occupationRequired=false;openPanel('occupation');}
  void saveOccupation(){final value=occupationDraft.text.trim();if(value.isEmpty){setState(()=>occupationRequired=true);return;}setState((){preferredOccupation=value;occupationRequired=false;notice='Profile preference saved';});closePanel();}
  Widget actionButton(String label,VoidCallback action,{bool primary=false}) => Padding(padding:const EdgeInsets.only(top:8),
    child:primary?FilledButton(onPressed:action,style:FilledButton.styleFrom(backgroundColor:CW.petrol,foregroundColor:CW.white),child:CwText(label))
      :OutlinedButton(onPressed:action,child:CwText(label)));
  Widget sheetButton(String label,VoidCallback action,{String? icon,bool chosen=false})=>Padding(padding:const EdgeInsets.only(top:8),child:ReferencePress(child:OutlinedButton(onPressed:action,style:OutlinedButton.styleFrom(minimumSize:const Size(0,44),backgroundColor:chosen?CW.soft:CW.white,foregroundColor:CW.petrol,side:BorderSide(color:chosen?CW.jade:CW.line),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(12)),padding:const EdgeInsets.symmetric(horizontal:14,vertical:10)),child:Row(children:[if(icon!=null)...[ReferenceIcon(icon,size:18,color:CW.jade),const SizedBox(width:8)],Expanded(child:CwText(label,style:CW.text(13,weight:FontWeight.w600,variableWeight:650)))]))));
  Widget recButton(String label,VoidCallback onTap,{bool primary=false})=>Padding(padding:const EdgeInsets.only(top:8),child:ReferencePress(child:OutlinedButton(
    onPressed:onTap,style:OutlinedButton.styleFrom(backgroundColor:primary?CW.petrol:CW.white,foregroundColor:primary?CW.mint:CW.petrol,
      minimumSize:const Size(0,46),padding:const EdgeInsets.symmetric(horizontal:14,vertical:10),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(13)),side:BorderSide(color:primary?CW.petrol:CW.line)),
    child:Row(children:[Expanded(child:CwText(label,style:CW.text(13,weight:FontWeight.w600,variableWeight:650,color:primary?CW.mint:CW.petrol))),ReferenceIcon('chevron',size:16,color:primary?CW.mint:CW.jade)]))));
  Widget fact(String icon,String label,String value,{String extra=''})=>Container(margin:const EdgeInsets.symmetric(vertical:16),padding:const EdgeInsets.all(15),
    decoration:const BoxDecoration(color:CW.petrol,borderRadius:BorderRadius.only(topLeft:Radius.circular(15),topRight:Radius.circular(36),bottomLeft:Radius.circular(15),bottomRight:Radius.circular(15))),
    child:Row(children:[ReferenceIcon(icon,size:25,color:CW.mint),const SizedBox(width:13),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      CwText(label,style:CW.text(11,color:CW.mint)),const SizedBox(height:4),CwText(value,style:CW.text(19,displayFace:true,weight:FontWeight.w700,color:CW.ivory,height:1.2)),
      if(extra.isNotEmpty)...[const SizedBox(height:5),CwText(extra,style:CW.text(11,color:CW.mint))],
    ]))]));
  Widget stages(List<List<String>> data)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const SizedBox(height:19),CwText('Recruitment progress',style:CW.text(19,displayFace:true,weight:FontWeight.w700)),const SizedBox(height:14),
    for(var i=0;i<data.length;i++)IntrinsicHeight(child:Row(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
      SizedBox(width:27,child:Stack(alignment:Alignment.topCenter,children:[
        if(i<data.length-1)Positioned(top:24,bottom:0,width:1,child:const ColoredBox(color:CW.line)),
        Container(width:27,height:27,decoration:BoxDecoration(shape:BoxShape.circle,color:data[i][0]=='current'?CW.petrol:data[i][0]=='future'?CW.ivory:CW.soft,border:data[i][0]=='future'?Border.all(color:CW.line):null),
          child:Center(child:ReferenceIcon(data[i][0]=='done'?'check':data[i][0]=='current'?'clock':'calendar',size:15,color:data[i][0]=='current'?CW.mint:data[i][0]=='future'?CW.muted:CW.jade))),
      ])),const SizedBox(width:11),Expanded(child:Padding(padding:const EdgeInsets.only(bottom:20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        CwText(data[i][1],style:CW.text(14,weight:FontWeight.w700,height:1.3)),const SizedBox(height:3),CwText(data[i][2],style:CW.text(12,color:CW.muted,height:1.4)),
      ]))),
    ])),
  ]);
  InputDecoration recruitmentField({String? hint,String? error})=>InputDecoration(
    hintText:hint,errorText:error,counterText:'',isDense:true,filled:true,fillColor:CW.white,
    contentPadding:const EdgeInsets.all(12),
    constraints:const BoxConstraints(minHeight:44),
    border:OutlineInputBorder(borderRadius:BorderRadius.circular(10)),
    enabledBorder:OutlineInputBorder(borderRadius:BorderRadius.circular(10),borderSide:const BorderSide(color:CW.line)),
  );
  void beginResponse(String type)=>setState((){recruitmentForm=type;formError='';if(type=='reschedule'){requestedTime.clear();employerNote.clear();}});
  void sendRequest(){
    final when=RecruitmentState.parseRequestedTime(requestedTime.text);
    if(when==null){setState(()=>formError='Choose a future time');return;}
    setState((){appointment=appointment.reschedule(when,employerNote.text);recruitmentForm='';formError='';notice='Sample reschedule request sent';});
  }
  List<Widget> recruitmentBody(bool journey){
    final isAppointment=activeActivity=='interview';
    final fromSpot=activeActivity.startsWith('spot-');
    final spotId=fromSpot?int.parse(activeActivity.substring(5)):-1;
    final isOffer=spotId==0,isInvite=fromSpot&&!isOffer;
    final event=entries.where((e)=>e.id==activeActivity).firstOrNull;
    final item=fromSpot?spotlightFor(spotId):null;
    final role=isAppointment?'Customer Support':item?.title??event?.subtitle.split(' · ').first??'';
    final time=isAppointment?'Wed, 16 Dec, 10:00 am':isOffer?'1 day 6h remaining':isInvite?'${hoursRemaining(spotId==1?72:18.0+9*(spotId-6))} remaining':'';
    final title=isAppointment?(confirmed?'Attendance confirmed':reschedule?'Reschedule requested':'Interview scheduled'):item?.label??event?.title??'Recruitment update';
    final isReview=event?.icon==Icons.schedule,isHistory=activeActivity.startsWith('history-');
    final status=isAppointment?confirmed?'Attendance confirmed':reschedule?'Reschedule request pending · original appointment remains scheduled':'':'';
    final List<List<String>> timeline=isAppointment?[
      ['done','Interview scheduled','The appointment is available in your Agenda.'],
      ['current',confirmed?'Attendance confirmed':reschedule?'Reschedule requested':'Prepare for interview',reschedule?'Awaiting employer response.':'Confirm attendance or request a different time.'],
      ['future','Interview outcome','Not available yet.'],
    ]:isOffer?[
      ['done','Offer received','Employment terms are available.'],['current','Your decision','Review and respond before the deadline.'],['future','Next steps','Depend on your response.'],
    ]:isInvite?[
      ['done','Invitation received','An employer has expressed interest.'],['current','Your response','Review and decide whether to proceed.'],['future','Employer follow-up','Not available yet.'],
    ]:isReview?[
      ['done','Application submitted','Your application was received.'],['current','Under review','The employer is reviewing your application.'],['future','Next update','Await employer response.'],
    ]:isHistory?[['current',title,'Recorded in this prototype.']]:[
      ['current','Application submitted','Your application was received.'],['future','Employer review','Not confirmed yet.'],
    ];
    return [
      CwText(journey?'Recruitment journey':'Recruitment update',style:CW.text(11,color:CW.jade,weight:FontWeight.w700)),
      const SizedBox(height:6),dialogHeading(title,style:CW.text(27,displayFace:true,weight:FontWeight.w700,height:1.1,tracking:-1.1)),const SizedBox(height:5),CwText(role,style:CW.text(13,color:CW.muted)),
      if(isAppointment)fact('calendar','Scheduled interview · EAT',time),
      if(isOffer)fact('work','Proposed compensation','22,000 ETB / month',extra:time),
      if(isInvite)fact('mail','Response window',time),
      if(status.isNotEmpty)Container(padding:const EdgeInsets.fromLTRB(13,11,13,11),decoration:BoxDecoration(color:CW.soft,borderRadius:BorderRadius.circular(12)),child:Row(children:[
        const ReferenceIcon('check',size:16,color:CW.jade),const SizedBox(width:7),Expanded(child:CwText(status,style:CW.text(12,color:CW.jade))),
      ])),
      if(reschedule&&isAppointment)Padding(padding:const EdgeInsets.only(top:12),child:CwText('Requested: ${appointment.request} · ${appointment.note.isEmpty?'No additional note':appointment.note}',style:CW.text(13,color:CW.muted,height:1.6),translate:false)),
      const SizedBox(height:12),CwText(isAppointment?'Review your appointment and let the employer know if you can attend.':isOffer?'${item!.meta}. Review the employment terms before responding.':isInvite?'${item!.meta}. Review the invitation before deciding whether to express interest.':isHistory?'Sample response recorded. No real response was sent.':isReview?'Employer is reviewing your application. No action is needed right now.':'Your application was received. We’ll show updates when available in the real app.',style:CW.text(13,color:CW.muted,height:1.6)),
      if(journey)stages(timeline),
      if(isAppointment)...[
        if(!confirmed)recButton('Confirm attendance',()=>setState((){appointment=appointment.confirm();recruitmentForm='';notice='Sample attendance confirmed';}),primary:true),
        recButton(reschedule?'Withdraw reschedule request':'Request a different time',reschedule?()=>setState((){appointment=appointment.withdraw();notice='Sample request withdrawn';}):()=>beginResponse('reschedule')),
      ],
      if(isOffer||isInvite)...[
        recButton(isOffer?'Accept offer':'Express interest',()=>beginResponse(isOffer?'accept':'interested'),primary:true),
        recButton(isOffer?'Decline offer':'Decline invitation',()=>beginResponse('decline')),
      ],
      if(recruitmentForm=='reschedule')...[
        const SizedBox(height:12),CwText('Preferred new time',style:CW.text(12,weight:FontWeight.w600)),const SizedBox(height:6),
        TextField(controller:requestedTime,autofocus:true,style:CW.text(12,weight:FontWeight.w600),decoration:recruitmentField(hint:'YYYY-MM-DD HH:MM',error:formError.isEmpty?null:referenceTranslate(formError,amharic:amharic))),
        const SizedBox(height:12),CwText('Note to employer (optional)',style:CW.text(12,weight:FontWeight.w600)),const SizedBox(height:6),
        TextField(controller:employerNote,maxLength:240,minLines:3,maxLines:5,style:CW.text(12,weight:FontWeight.w600),decoration:recruitmentField(hint:referenceTranslate('Explain your availability',amharic:amharic))),
        CwText('The existing interview stays scheduled until the employer confirms a change.',style:CW.text(11,color:CW.muted,height:1.5)),
        recButton('Send sample request',sendRequest,primary:true),recButton('Cancel',()=>beginResponse('')),
      ]else if(recruitmentForm.isNotEmpty)Container(margin:const EdgeInsets.only(top:12),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:CW.soft,borderRadius:BorderRadius.circular(12)),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
        CwText('Confirm ${recruitmentForm=='accept'?'accepting this sample offer':recruitmentForm=='interested'?'expressing interest':'declining this sample ${isOffer?'offer':'invitation'}'}?',style:CW.text(13)),
        recButton('Confirm response',()=>resolveSpot(recruitmentForm=='accept'?'Offer accepted':recruitmentForm=='interested'?'Interest expressed':isOffer?'Offer declined':'Invitation declined'),primary:true),recButton('Cancel',()=>beginResponse('')),
      ])),
      const SizedBox(height:14),CwText('Demo only · No real message, appointment change or employment decision is sent.',style:CW.text(11,color:CW.muted,height:1.5)),
      if(!journey)recButton('View recruitment journey',()=>openPanel('journey')),
    ];
  }
  Widget dialogHeading(String label,{TextStyle? style})=>Focus(focusNode:_dialogHeading,child:Semantics(header:true,child:CwText(label,style:style??CW.text(27,displayFace:true,weight:FontWeight.w700,tracking:-1.215))));
  List<Widget> panelBody() {
    final job=activeJob==null?null:displayedJob(activeJob!);
    switch(panel) {
      case 'reader':
        if(job==null)return [];
        final copy=const [
          'Create visual assets for digital campaigns and support the studio’s design team.',
          'Assist with event setup, guest coordination and end-of-day breakdown during the scheduled shift.',
          'Refresh website copy and organize existing content for a defined five-day assignment.',
          'Coordinate project documentation, schedules and day-to-day administrative tasks.',
          'Support weekend retail operations and customer assistance on a recurring schedule.',
        ][activeJob!];
        final details=CW.text(14,height:1.55);
        final heading=CW.text(18,displayFace:true,weight:FontWeight.w600,variableWeight:650,height:1.2);
        return [
          const SizedBox(height:8),
          Container(decoration:const BoxDecoration(color:CW.petrol,borderRadius:BorderRadius.only(topLeft:Radius.circular(16),topRight:Radius.circular(38),bottomLeft:Radius.circular(16),bottomRight:Radius.circular(16))),
            padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
              EmployerIdentity(job:job,saved:saved.contains(activeJob),onSave:()=>toggle(activeJob!),dark:true),
              const SizedBox(height:10),
              dialogHeading(job.title,style:CW.text(26,displayFace:true,color:CW.ivory,weight:FontWeight.w600,variableWeight:650,height:1.13,tracking:-.91)),
              const SizedBox(height:10),
              Row(crossAxisAlignment:CrossAxisAlignment.start,children:[const ReferenceIcon('pin',size:15,color:Color(0xffc6ddd1)),const SizedBox(width:4),Expanded(child:CwText(job.meta,style:CW.text(12,color:const Color(0xffc6ddd1),height:1.4)))]),
              const SizedBox(height:12),
              Wrap(spacing:5,crossAxisAlignment:WrapCrossAlignment.center,children:[
                CwText(job.pay,style:job.unit.isEmpty?CW.text(16,color:CW.mint,weight:FontWeight.w600,variableWeight:650,height:1.35):CW.text(25,displayFace:true,weight:FontWeight.w700,color:CW.mint,height:1.18,numbers:true)),
                if(job.unit.isNotEmpty)CwText(job.unit,style:CW.text(11,color:const Color(0xffc6ddd1))),
              ]),
              const SizedBox(height:9),CwText(job.schedule,style:CW.text(12,color:const Color(0xffc6ddd1))),
            ])),
          if(job.expired)Container(margin:const EdgeInsets.symmetric(vertical:14),padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:const Color(0xfff5ecd7),border:Border.all(color:const Color(0xffd6c494)),borderRadius:BorderRadius.circular(14)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[CwText('Applications closed',style:CW.text(14,color:const Color(0xff71531e),weight:FontWeight.w700)),const SizedBox(height:5),CwText('This saved opportunity has expired. You can review the details or remove it from your saved list.',style:CW.text(14,color:const Color(0xff71531e),height:1.5))])),
          const SizedBox(height:18),
          CwText('About the opportunity',style:heading),const SizedBox(height:7),CwText(copy,style:details),
          const SizedBox(height:13),CwText('Timing',style:heading),const SizedBox(height:7),CwText(job.schedule,style:details),
          const SizedBox(height:13),CwText('Fictional job details for interaction testing. No real application is submitted.',style:CW.text(11,color:CW.muted,height:1.55)),
          const SizedBox(height:13),
          actionButton('More opportunity actions',()=>openPanel('actions')),
        ];
      case 'actions':
        if(job==null)return [];
        final id=activeJob!,type=workType(id);
        return [CwText('Opportunity actions',style:CW.text(13,color:CW.muted)),const SizedBox(height:6),
          sheetButton(saved.contains(id)?'Remove from saved':'Save opportunity',()=>toggle(id),icon:'bookmark'),
          sheetButton('Open job details',()=>openJob(id),icon:'arrow'),
          sheetButton('Share opportunity',(){shareController.text='ClickWork sample opportunity: ${job.title} · ${job.meta} · ${job.pay} ${job.unit}. Fictional vacancy.';openPanel('share');}),
          sheetButton(demoted.contains(type)?'Restore recommendations like this':'Show fewer jobs like this',()=>setState((){final added=demoted.add(type);if(!added)demoted.remove(type);notice=added?'Preference saved for sample recommendations':'Preference restored';})),
          sheetButton(hidden.contains(id)?'Restore opportunity':'Hide opportunity',(){if(hidden.contains(id)){setState(()=>hidden.remove(id));}else{openPanel('hide');}}),
          sheetButton('Report suspicious vacancy',(){reportReason=null;reportRequired=false;openPanel('report');}),
          const SizedBox(height:12),CwText('Prototype actions only. No real report or preference is sent.',style:CW.text(12,color:CW.muted,height:1.5))];
      case 'share':
        return [CwText('Sample text — no live vacancy link is available.',style:CW.text(13,color:CW.muted)),const SizedBox(height:12),
          TextField(controller:shareController,focusNode:shareFocus,readOnly:true,maxLines:5,decoration:const InputDecoration(labelText:'Share text',border:OutlineInputBorder())),
          sheetButton('Copy text',()async{try{await Clipboard.setData(ClipboardData(text:shareController.text));if(mounted)setState(()=>notice='Sample text copied');}catch(_){if(!mounted)return;shareFocus.requestFocus();shareController.selection=TextSelection(baseOffset:0,extentOffset:shareController.text.length);setState(()=>notice='Text selected — use Ctrl+C to copy');}}),
          sheetButton('Back to actions',()=>openPanel('actions'))];
      case 'hide':
        return [CwText(job?.title??''),const SizedBox(height:12),CwText('It will be removed from discovery and the spotlight. Saved jobs are retained.',style:CW.text(13,color:CW.muted,height:1.5)),
          sheetButton('Hide opportunity',(){setState((){hidden.add(activeJob!);normalizeSpot();});openPanel('hidden');}),
          sheetButton('Cancel',()=>openPanel('actions'))];
      case 'hidden':
        return [CwText('You can restore it now or through Profile.',style:CW.text(13,color:CW.muted)),
          sheetButton('Undo hide',(){setState(()=>hidden.remove(activeJob!));openPanel('preferences');setState(()=>notice='Opportunity restored');}),
          sheetButton('Done',closePanel)];
      case 'report':
        return [CwText('${job?.title??''} · Simulated report only',style:CW.text(13,color:CW.muted)),const SizedBox(height:15),
          const CwText('Reason'),const SizedBox(height:6),
          DropdownButtonFormField<String>(initialValue:reportReason,isExpanded:true,
            hint:const CwText('Choose a reason'),decoration:InputDecoration(border:const OutlineInputBorder(),errorText:reportRequired?'Choose a reason':null),
            items:[for(final reason in ['Requests money or sensitive information','Misleading job information','Impersonation or suspicious employer','Other concern'])DropdownMenuItem(value:reason,child:CwText(reason,maxLines:2,overflow:TextOverflow.ellipsis))],
            onChanged:(value)=>setState((){reportReason=value;reportRequired=false;})),
          sheetButton('Submit sample report',(){if(reportReason==null){setState(()=>reportRequired=true);return;}sampleReports.add((job:activeJob!,reason:reportReason!));openPanel('report-recorded');}),
          sheetButton('Cancel',()=>openPanel('actions'))];
      case 'report-recorded':
        return [CwText('No real report has been submitted. This demonstrates the reporting flow only.',style:CW.text(13,color:CW.muted,height:1.5)),sheetButton('Done',closePanel)];
      case 'activity':
      case 'journey':
        return recruitmentBody(panel=='journey');
      case 'response-recorded':
        return [dialogHeading('Response recorded'),const SizedBox(height:12),const CwText('Your sample response has been recorded. The resolved item has left the priority deck.')];
      case 'notifications':
        return [for(final item in rankedItems.where((e)=>e.kind!='job'))sheetButton('${spotlightFor(item.index).label} · ${spotlightFor(item.index).title}',(){final selected=activeSpot;openSpot(item.index);setState(()=>activeSpot=selected);}),for(final entry in entries.where((e)=>e.id!='interview'))sheetButton('${entry.title} · ${entry.subtitle.split(' · ').first}',()=>openActivity(entry)),if(rankedItems.every((e)=>e.kind=='job')&&entries.isEmpty)const CwText('No new updates.')];
      case 'activity-all':
        return [CwText('Recruitment updates · ${entries.where((e)=>e.unread).length} unread',style:CW.text(13,color:CW.muted)),const SizedBox(height:12),if(entries.isEmpty)const CwText('No updates.'),for(final item in entries) AgendaRow(entry:item,onTap:()=>openActivity(item))];
      case 'language':
        return [for(final entry in [('English',false),('አማርኛ',true)]) Semantics(selected:amharic==entry.$2,child:OutlinedButton(onPressed:(){setState(()=>amharic=entry.$2);closePanel();},child:CwText(entry.$1,translate:false)))];
      case 'location':
        return [CwText('Choose a preferred discovery area.',style:CW.text(13,color:CW.muted)),for(final city in ['Addis Ababa','Adama','Hawassa','Anywhere'])sheetButton(city,(){setState(()=>location=city);closePanel();},chosen:location==city)];
      case 'workspace':
        return [CwText('One account, multiple workspaces.',style:CW.text(13,color:CW.muted)),
          sheetButton('Worker · Current',()=>setState(()=>notice='Worker workspace selected'),chosen:true),
          sheetButton('Hire as an individual',()=>setState(()=>notice='Hiring workspace is outside this design study')),
          sheetButton('Hire as a company',()=>setState(()=>notice='Company workspace is outside this design study'))];
      case 'filters':
        return [for(final pair in [('', 'All opportunities'),('Regular jobs','Regular employment'),('Daily work','Daily work'),('Projects','Projects'),('Recurring','Recurring work'),...OpenDiscovery.filters.map((s)=>(s,s))])sheetButton(pair.$2,()=>explore(pair.$1))];
      case 'connection':
        return [CwText('Test loading and recovery with a simulated connection.',style:CW.text(13,color:CW.muted)),for(final n in [('Connected','Connected'),('Slow connection','Slow'),('Offline','Offline'),('Request failed','Request failed')])sheetButton(n.$2,()=>setState(()=>network=n.$1),chosen:network==n.$1),
          sheetButton('Replay initial loading',replay),sheetButton('Refresh existing Home',(){navigate(0);refresh();})];
      case 'occupation':
        return [const CwText('Preferred occupation'),const SizedBox(height:8),TextField(controller:occupationDraft,maxLength:90,decoration:recruitmentField(error:occupationRequired?'Preferred occupation':null),onSubmitted:(_)=>saveOccupation()),sheetButton('Save preference',saveOccupation)];
      case 'preferences':
        return [CwText('Local sample preferences. Hidden opportunities are removed from discovery and the spotlight, not from saved jobs.',style:CW.text(13,color:CW.muted,height:1.5)),const SizedBox(height:14),
          CwText('Hidden opportunities',style:CW.role(CwTypeRole.section)),
          if(hidden.isEmpty)const CwText('None hidden.') else for(final id in hidden.toList())sheetButton('Restore ${opportunities[id].title}',()=>setState((){hidden.remove(id);notice='Opportunity restored';})),
          const SizedBox(height:14),CwText('Show fewer',style:CW.role(CwTypeRole.section)),
          if(demoted.isEmpty)const CwText('No preferences set.') else for(final type in demoted.toList())sheetButton('Restore $type',()=>setState((){demoted.remove(type);notice='Preference restored';}))];
      default:return [];
    }
  }
  String get panelTitle => switch(panel){
    'reader'=>'Opportunity details','actions'=>activeJob==null?'Opportunity actions':displayedJob(activeJob!).title,'activity'=>'Activity details','share'=>'Share opportunity','hidden'=>'Opportunity hidden',
    'response-recorded'=>'Recruitment update','journey'=>'Recruitment journey','location'=>'Job location',
    'notifications'=>'Notifications','activity-all'=>'Your activity','language'=>'Choose language','workspace'=>'Switch workspace','filters'=>'Work type','connection'=>'Prototype connection',
    'occupation'=>'Complete profile','preferences'=>'Discovery preferences','report'=>'Report suspicious vacancy','report-recorded'=>'Sample report recorded',
    
    'hide'=>'Hide this opportunity?',_=>'Details'};
  Widget overlay(double w,double h) {
    final full=['reader','journey'].contains(panel)||(panel=='response-recorded'&&_responseInJourney);
    final wide=w>=720;
    final width=full?w:wide?math.min(560.0,w-40):math.min(430.0,w);
    final maxHeight=full?h:keyboardOpen?math.max(1.0,h-8):wide?math.min(h*.86,850.0):math.min(h*.88,740.0);
    final horizontal=wide?(full?math.max(28.0,(w-740)/2):28.0):20.0;
    return Stack(children:[
      Positioned.fill(child:TweenAnimationBuilder<double>(tween:Tween(begin:isReduced?1.0:0.0,end:1.0),duration:isReduced?Duration.zero:ReferenceMotion.veil,curve:const Cubic(.25,.1,.25,1),builder:(context,t,_)=>ModalBarrier(dismissible:true,onDismiss:closePanel,color:Color.lerp(Colors.transparent,panel=='reader'?const Color(0x90052f31):const Color(0x77052f31),t),semanticsLabel:'Close details'))),
      Align(alignment:full?Alignment.topCenter:Alignment.bottomCenter,child:TweenAnimationBuilder<double>(
        key:ValueKey(full),tween:Tween(begin:isReduced?1:0,end:1),duration:isReduced?Duration.zero:full?ReferenceMotion.reader:ReferenceMotion.sheet,curve:ReferenceMotion.out,
        builder:(context,t,child)=>AnimatedBuilder(animation:_dismiss,builder:(context,_){final q=ReferenceMotion.exit.transform(_dismiss.value);return FractionalTranslation(translation:Offset(full?(1-t)*.25+q*.30:0,full?0:(1-t)+q),child:Transform.translate(offset:Offset(0,full?0:_sheetDrag*(1-q)),child:Opacity(opacity:full?(.25+.75*t)*(1-q):1,child:child)));}),
        child:FocusScope(node:_dialogScope,child:Shortcuts(shortcuts:const {SingleActivator(LogicalKeyboardKey.escape):DismissIntent()},child:Actions(actions:{DismissIntent:CallbackAction<DismissIntent>(onInvoke:(_){closePanel();return null;})},child:Material(color:full?CW.ivory:CW.white,borderRadius:full?BorderRadius.zero:const BorderRadius.only(topLeft:Radius.circular(26),topRight:Radius.circular(42)),
          child:ConstrainedBox(constraints:BoxConstraints(maxWidth:width,maxHeight:maxHeight),
            child:SizedBox(width:width,height:full?maxHeight:null,child:SingleChildScrollView(key:const ValueKey('v22-dialog-scroll'),controller:_dialogScroll,primary:false,child:Column(mainAxisSize:MainAxisSize.min,children:[
              if(!full) GestureDetector(behavior:HitTestBehavior.opaque,onVerticalDragStart:(_)=>setState(()=>_sheetDrag=0),onVerticalDragUpdate:(d)=>setState(()=>_sheetDrag=math.max(0.0,_sheetDrag+d.delta.dy)),onVerticalDragCancel:()=>setState(()=>_sheetDrag=0),onVerticalDragEnd:(_){if(_sheetDrag>72){closePanel();}else{setState(()=>_sheetDrag=0);}},
                child:Padding(padding:const EdgeInsets.symmetric(vertical:11),child:Container(width:42,height:4,decoration:BoxDecoration(color:const Color(0xffaebdb1),borderRadius:BorderRadius.circular(10))))),
              Padding(padding:EdgeInsets.fromLTRB(horizontal,full?(wide?24:18):(wide?16:12),horizontal,full?10:6),child:Row(children:[
                Expanded(child:CwText('ClickWork · Mock preview',style:CW.text(10,color:CW.muted,weight:FontWeight.w700,tracking:1.4))),
                const SizedBox(width:8),
                IconButton(tooltip:'Close details',onPressed:closePanel,style:IconButton.styleFrom(backgroundColor:CW.soft,foregroundColor:CW.petrol,minimumSize:const Size(44,44),maximumSize:const Size(44,44),padding:EdgeInsets.zero,tapTargetSize:MaterialTapTargetSize.shrinkWrap,shape:const CircleBorder()),icon:const Icon(Icons.close,size:26)),
              ])),
              if(full)Padding(padding:EdgeInsets.symmetric(horizontal:horizontal),child:const Divider(height:1,thickness:1,color:CW.line)),
              Padding(padding:EdgeInsets.fromLTRB(horizontal,full?18:12,horizontal,wide?(full?26:24):22),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[if(!['reader','activity','journey','response-recorded'].contains(panel))...[
                dialogHeading(panelTitle),const SizedBox(height:5),
              ],...panelBody(),const SizedBox(height:20),FilledButton(onPressed:closePanel,style:FilledButton.styleFrom(backgroundColor:CW.petrol,foregroundColor:CW.white,padding:const EdgeInsets.all(12),shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(12))),child:CwText('Back',style:CW.text(14,color:CW.white))) ])),
            ])))))))))),
    ]);
  }
  Widget deviceContent(Size device) => CwLocale(amharic:amharic,child:MediaQuery(data:MediaQuery.of(context).copyWith(size:device,textScaler:TextScaler.linear(textScale),disableAnimations:isReduced),
    child:Material(color:CW.ivory,child:Stack(fit:StackFit.expand,children:[
      ExcludeFocus(excluding:showSplash||panel!=null||coldFailed,child:ExcludeSemantics(excluding:showSplash||panel!=null||coldFailed,child:IgnorePointer(ignoring:showSplash||panel!=null||coldFailed,child:ClipRect(child:AnimatedBuilder(animation:_nav,builder:(context,child){
        final p=ReferenceMotion.out.transform(_nav.value);
        return Stack(fit:StackFit.expand,children:[for(var i=0;i<5;i++) Offstage(offstage:i!=destination&&!(i==_previous&&p<1),
          child:ExcludeSemantics(excluding:i!=destination,child:IgnorePointer(ignoring:i!=destination,child:Transform.translate(
            offset:Offset(i==destination?_direction*device.width*(1-p):i==_previous?-_direction*device.width*p:0,0),
            child:i==0?home(device.width):page(device.width,i))))) ]);
      }))))),
      if(!keyboardOpen) Positioned(left:10,right:10,bottom:ReferenceViewport.dockBottom(device),child:Align(alignment:Alignment.bottomCenter,child:ConstrainedBox(constraints:BoxConstraints(maxWidth:ReferenceViewport.dockWidth(device)),
        child:ExcludeFocus(excluding:showSplash||panel!=null||coldFailed,child:ExcludeSemantics(excluding:showSplash||panel!=null||coldFailed,child:IgnorePointer(ignoring:showSplash||panel!=null||coldFailed,child:FloatingPill(selected:destination,onSelect:navigate,reducedMotion:isReduced,focusNodes:_dockFocus))))))),
      if(!showSplash) Positioned(left:16,right:16,bottom:18,child:IgnorePointer(child:ExcludeSemantics(excluding:notice.isEmpty||panel!=null,child:AnimatedOpacity(opacity:notice.isEmpty?0:1,duration:motion(200),curve:const Cubic(.25,.1,.25,1),child:TweenAnimationBuilder<double>(tween:Tween(end:notice.isEmpty?20.0:0.0),duration:motion(200),curve:const Cubic(.25,.1,.25,1),builder:(context,offset,child)=>Transform.translate(offset:Offset(0,offset),child:child),child:Center(child:Semantics(liveRegion:true,child:Material(color:CW.petrol,borderRadius:BorderRadius.circular(100),child:Padding(padding:const EdgeInsets.symmetric(horizontal:17,vertical:10),child:CwText(_lastNotice,style:CW.text(13,color:CW.white),textAlign:TextAlign.center)))))))))),
      if(refreshTitle.isNotEmpty||pullDistance>=12)Positioned(top:pullDistance>=12?(pullDistance*.22).clamp(2.0,28.0).toDouble():9,left:12,right:12,child:ReferenceLoadBanner(title:pullDistance>=12?(pullDistance>=84?'Release to refresh':'Pull to refresh'):refreshTitle,subtitle:refreshSubtitle,onRetry:loadPhase=='refresh-failed'?refresh:null,onDismiss:loadPhase=='refresh-failed'?cancelLoad:null)),
      if(panel!=null)overlay(device.width,device.height),
      if(coldFailed)ReferenceLoadError(offline:network=='Offline',onRetry:replay,onExit:cancelLoad),
      if(showSplash)ConnectionSplash(key:ValueKey(splashGeneration),reducedMotion:isReduced,handoff:!failedNetwork,logoTarget:_logoKey,wordTarget:_wordKey,onComplete:(){if(mounted&&!failedNetwork)setState(()=>showSplash=false);}),
    ]))));
  @override
  Widget build(BuildContext context)=>_directCapture?Scaffold(body:LayoutBuilder(builder:(context,c)=>deviceContent(Size(c.maxWidth,c.maxHeight)))):Scaffold(backgroundColor:const Color(0xffdce4dd),body:SafeArea(child:LayoutBuilder(builder:(context,c){
    final raw=sizes[selected];
    // Preserve the preview's scale when the keyboard reduces the visual viewport.
    final unoccludedHeight=c.maxHeight+MediaQuery.viewInsetsOf(context).bottom;
    final nominal=currentWindow?Size(math.max(1.0,c.maxWidth-24),math.max(1.0,unoccludedHeight-64)):(landscape?Size(raw.height,raw.width):raw);
    final scale=math.min(1.0,math.min((c.maxWidth-24)/nominal.width,(unoccludedHeight-64)/nominal.height)).clamp(.01,1.0).toDouble();
    final device=keyboardOpen?Size(nominal.width,math.min(nominal.height,math.max(1.0,(c.maxHeight-64)/scale))):nominal;
    return Stack(children:[
      Center(child:Padding(padding:const EdgeInsets.only(top:50),child:Container(width:device.width*scale,height:device.height*scale,
        decoration:BoxDecoration(borderRadius:BorderRadius.circular(18),boxShadow:const [BoxShadow(color:Color(0x22052f31),blurRadius:24)]),
        child:ClipRRect(borderRadius:BorderRadius.circular(18),child:FittedBox(fit:BoxFit.contain,child:SizedBox(width:device.width,height:device.height,child:deviceContent(device))))))),
      Positioned(top:4,right:8,child:PopupMenuButton<String>(tooltip:'Preview device and orientation',icon:const Icon(Icons.phone_android,color:CW.petrol),
        onSelected:(v){if(v=='rotate')setState(()=>landscape=!landscape);else if(v=='reduced')setState(()=>reduced=!reduced);else if(v=='replay')replay();else if(v=='locale')setState(()=>amharic=!amharic);
          else if(v=='window')setState(()=>currentWindow=true);else if(v.startsWith('text:'))setState(()=>textScale=double.parse(v.substring(5)));
          else setState((){selected=int.parse(v);currentWindow=false;});},
        itemBuilder:(context)=>[
          for(var i=0;i<sizes.length;i++)CheckedPopupMenuItem(value:'$i',checked:i==selected&&!currentWindow,child:CwText('${names[i]} · ${sizes[i].width.toInt()} × ${sizes[i].height.toInt()}')),
          CheckedPopupMenuItem(value:'window',checked:currentWindow,child:const CwText('Current window')),const PopupMenuDivider(),
          CheckedPopupMenuItem(value:'rotate',checked:landscape,child:const CwText('Landscape')),
          CheckedPopupMenuItem(value:'reduced',checked:reduced,child:const CwText('Reduce motion')),
          CheckedPopupMenuItem(value:'locale',checked:amharic,child:const CwText('አማርኛ')),
          for(final s in [1.0,1.25,1.5,2.0])CheckedPopupMenuItem(value:'text:$s',checked:s==textScale,child:CwText('Text size ${(s*100).round()}%')),
          const PopupMenuItem(value:'replay',child:CwText('Replay splash animation')),
        ])),
      Positioned(top:4,right:56,child:PopupMenuButton<String>(tooltip:'Loading simulation',icon:const Icon(Icons.sync,color:CW.petrol),onSelected:(v){if(v=='cold')replay();else if(v=='refresh'){navigate(0);refresh();}else if(v.startsWith('network:'))setState(()=>network=v.substring(8));else setState(()=>loadMode=v.substring(5));},itemBuilder:(context)=>[for(final m in ['Approved hybrid','A — Quiet structure','B — Branded arrival','C — Progressive reveal'])CheckedPopupMenuItem(value:'mode:$m',checked:loadMode==m,child:CwText(m)),const PopupMenuDivider(),for(final n in ['Connected','Slow connection','Offline','Request failed'])CheckedPopupMenuItem(value:'network:$n',checked:network==n,child:CwText(n)),const PopupMenuDivider(),const PopupMenuItem(value:'cold',child:CwText('Replay initial load')),const PopupMenuItem(value:'refresh',child:CwText('Refresh existing Home'))])),
      Positioned(top:49,right:8,child:PopupMenuButton<String>(tooltip:'Data scenario',icon:const Icon(Icons.layers_outlined,color:CW.petrol),
        onSelected:setScenario,itemBuilder:(context)=>[for(final s in ['Standard','Long content','Undisclosed salary','Private employer','No personalized matches','Empty marketplace','New worker','Incomplete profile','Offline with cache','Expired opportunity','Busy recruitment','Offline first launch'])
          CheckedPopupMenuItem(value:s,checked:s==scenario,child:CwText(s))])),
      Positioned(left:12,top:16,child:CwText('${device.width.toInt()} × ${device.height.toInt()} · ${(scale*100).round()}%',style:CW.text(12,color:CW.jade))),
    ]);
  })));
}

class _FeedHeader extends SliverPersistentHeaderDelegate {
  const _FeedHeader({required this.height,required this.child});
  final double height;
  final Widget child;
  @override double get minExtent=>height;
  @override double get maxExtent=>height;
  @override Widget build(BuildContext context,double shrinkOffset,bool overlapsContent)=>child;
  @override bool shouldRebuild(covariant _FeedHeader oldDelegate)=>true;
}
