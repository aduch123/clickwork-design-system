import 'package:flutter/material.dart';
import 'foundations.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.onWorkspace, required this.onNotifications,
    required this.onLocation, required this.onSearch, required this.onFilter,
    required this.onReplay, this.hideBrand = false, this.location = 'Addis Ababa'});
  final VoidCallback onWorkspace, onNotifications, onLocation, onSearch, onFilter, onReplay;
  final bool hideBrand;
  final String location;

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final w = MediaQuery.sizeOf(context).width;
    final compact = w < 360;
    final headline = Text('Find your next job.', style: CW.role(CwTypeRole.hero, viewportWidth: w, color: CW.petrol));
    final search = Material(
      color: CW.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: const BorderSide(color: CW.line)),
      child: Row(children: [
        Expanded(child: InkWell(onTap: onSearch, borderRadius: BorderRadius.circular(16),
          child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 17),
            child: Row(children: [const Icon(Icons.search, size: 20, color: CW.jade), const SizedBox(width: 10),
              Expanded(child: Text('Job title or occupation', style: CW.text(14, color: CW.muted), maxLines: 1, overflow: TextOverflow.ellipsis))])))),
        Padding(padding: const EdgeInsets.all(5), child: IconButton(
          tooltip: 'Filters', onPressed: onFilter, style: IconButton.styleFrom(backgroundColor: CW.soft, foregroundColor: CW.jade,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), icon: const Icon(Icons.tune, size: 20))),
      ]));
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SizedBox(height: 48, child: Row(children: [
        Expanded(child: Opacity(opacity: hideBrand ? 0 : 1, child: Row(children: [
          Image.asset('assets/clickwork-symbol.png', package: 'clickwork_ui', width: compact ? 24 : 28, height: compact ? 24 : 28),
          const SizedBox(width: 7),
          Expanded(child: Text('ClickWork', maxLines: 1, overflow: TextOverflow.ellipsis,
            style: CW.text(compact ? 19 : 23, displayFace: true, weight: FontWeight.w700, color: CW.petrol, tracking: -1))),
        ]))),
        OutlinedButton(onPressed: onWorkspace, style: OutlinedButton.styleFrom(foregroundColor: CW.petrol,
          side: const BorderSide(color: CW.line), padding: EdgeInsets.symmetric(horizontal: compact ? 8 : 12)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [Text('Worker', style: CW.text(12, weight: FontWeight.w700)),
            const SizedBox(width: 4), const Icon(Icons.keyboard_arrow_down, size: 14)])),
        Stack(children: [IconButton(tooltip: 'Notifications', onPressed: onNotifications, icon: const Icon(Icons.notifications_none, color: CW.petrol)),
          const Positioned(right: 10, top: 8, child: DecoratedBox(decoration: BoxDecoration(color: CW.amber, shape: BoxShape.circle), child: SizedBox(width: 7, height: 7)))]),
      ])),
      const SizedBox(height: 13),
      Row(children: [
        Expanded(child: Text('Good afternoon, Selam', style: CW.text(14, color: CW.muted))),
        TextButton(onPressed: onLocation, style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 2)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.location_on_outlined, size: 14, color: CW.jade),
            const SizedBox(width: 4), Text(location, style: CW.text(12, color: CW.jade, weight: FontWeight.w700)),
            const Icon(Icons.keyboard_arrow_down, size: 14, color: CW.jade)])),
      ]),
      const SizedBox(height: 2),
      if (w >= 960) Row(children: [Expanded(child: headline), const SizedBox(width: 24), Expanded(child: search)])
      else ...[headline, const SizedBox(height: 10), search],
    ]);
  });
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(this.title, {super.key, this.action, this.onAction});
  final String title;
  final String? action;
  final VoidCallback? onAction;
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(title, style: CW.role(CwTypeRole.section))),
    if (action != null) TextButton(onPressed: onAction, child: Row(mainAxisSize: MainAxisSize.min, children: [
      Text(action!, style: CW.text(12, color: CW.jade, weight: FontWeight.w700)),
      const SizedBox(width: 6), const Icon(Icons.north_east, size: 14, color: CW.jade)])),
  ]);
}

class OpenDiscovery extends StatelessWidget {
  const OpenDiscovery({super.key, required this.onSelect, required this.onExplore});
  final ValueChanged<String> onSelect;
  final VoidCallback onExplore;
  static const types = ['Daily work', 'Regular jobs', 'Projects', 'Recurring'];
  static const filters = ['Nearby', 'New this week', 'Remote', 'Work today'];
  static const filterIcons = [Icons.location_on_outlined, Icons.schedule, Icons.language, Icons.today_outlined];
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SectionHeading('Explore by work type', action: 'Explore', onAction: onExplore),
    const SizedBox(height: 9),
    for (var i = 0; i < 4; i += 2)
      Row(children: [
        for (var j = i; j < i + 2; j++)
          Expanded(child: InkWell(onTap: () => onSelect(types[j]), borderRadius: BorderRadius.circular(12),
            child: Padding(padding: const EdgeInsets.fromLTRB(2, 12, 9, 12), child: Row(children: [
              SizedBox(width: 28, height: 28, child: CustomPaint(painter: DiscoveryGlyph(j))),
              const SizedBox(width: 9),
              Expanded(child: Text(types[j], style: CW.text(13, weight: FontWeight.w700))),
              const Icon(Icons.north_east, color: CW.jade, size: 15),
            ])))),
      ]),
    const SizedBox(height: 8),
    for (var i = 0; i < 4; i += 2) ...[
      Row(children: [for (var j = i; j < i + 2; j++) ...[
        if (j > i) const SizedBox(width: 7),
        Expanded(child: OutlinedButton(onPressed: () => onSelect(filters[j]),
          style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44), foregroundColor: CW.petrol,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9), side: const BorderSide(color: CW.line)),
          child: Row(children: [Icon(filterIcons[j], size: 15), const SizedBox(width: 7),
            Expanded(child: Text(filters[j], style: CW.text(12, color: CW.petrol, weight: FontWeight.w600)))]))),
      ]]),
      const SizedBox(height: 6),
    ],
  ]);
}

/// Small custom glyphs echo the approved open, layered discovery artwork.
class DiscoveryGlyph extends CustomPainter {
  const DiscoveryGlyph(this.kind);
  final int kind;
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save(); canvas.scale(size.width / 28, size.height / 28);
    void fill(Path p, Color color) => canvas.drawPath(p, Paint()..color = color);
    void rr(double x, double y, double w, double h, double r, Color color) => canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(x, y, w, h), Radius.circular(r)), Paint()..color = color);
    final stroke = Paint()..color = CW.petrol..style = PaintingStyle.stroke..strokeWidth = 2..strokeCap = StrokeCap.round;
    switch (kind) {
      case 0:
        rr(3, 6, 22, 21, 5, CW.mint); rr(3, 6, 22, 8, 4, CW.jade);
        canvas.drawLine(const Offset(9, 3), const Offset(9, 10), stroke);
        canvas.drawLine(const Offset(19, 3), const Offset(19, 10), stroke);
        fill(Path()..moveTo(15, 13)..lineTo(9, 20)..lineTo(13, 20)..lineTo(12, 25)..lineTo(19, 17)..lineTo(15, 17)..close(), CW.amber);
        break;
      case 1:
        rr(3, 10, 22, 16, 5, CW.jade); rr(3, 9, 22, 9, 4, CW.mint);
        canvas.drawRRect(RRect.fromRectAndRadius(const Rect.fromLTWH(9, 3, 10, 8), const Radius.circular(2)), stroke);
        rr(11, 15, 6, 5, 2, CW.white);
        break;
      case 2:
        for (var i = 2; i >= 0; i--) {
          final y = 2.0 + i * 6;
          fill(Path()..moveTo(14, y)..lineTo(27, y+7)..lineTo(14, y+14)..lineTo(1, y+7)..close(),
            [CW.amber, CW.mint, CW.jade][i]);
        }
        break;
      default:
        final p = Paint()..color = CW.jade..style = PaintingStyle.stroke..strokeWidth = 7..strokeCap = StrokeCap.round;
        canvas.drawArc(const Rect.fromLTWH(5, 5, 18, 18), 3.3, 2.7, false, p);
        p.color = CW.mint;
        canvas.drawArc(const Rect.fromLTWH(5, 5, 18, 18), .15, 2.7, false, p);
        canvas.drawCircle(const Offset(14, 14), 3, Paint()..color = CW.amber);
    }
    canvas.restore();
  }
  @override
  bool shouldRepaint(covariant DiscoveryGlyph oldDelegate) => kind != oldDelegate.kind;
}

class AgendaEntry {
  const AgendaEntry({required this.id, required this.title, required this.subtitle, required this.icon, this.unread = true});
  final String id, title, subtitle;
  final IconData icon;
  final bool unread;
}

class Agenda extends StatelessWidget {
  const Agenda({super.key, required this.entries, required this.onOpen, required this.onAll});
  final List<AgendaEntry> entries;
  final ValueChanged<AgendaEntry> onOpen;
  final VoidCallback onAll;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
    SectionHeading('Your activity', action: 'View all', onAction: onAll),
    const SizedBox(height: 8),
    if (entries.isEmpty) Padding(padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text('Your applications and interviews will appear here.', style: CW.text(13, color: CW.muted))),
    for (final entry in entries.take(3)) ...[
      AgendaRow(entry: entry, onTap: () => onOpen(entry)),
      const Divider(height: 1, color: CW.line),
    ],
  ]);
}

class AgendaRow extends StatelessWidget {
  const AgendaRow({super.key, required this.entry, required this.onTap});
  final AgendaEntry entry;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(onTap: onTap, child: Padding(
    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 2),
    child: Row(children: [
      Container(width: 34, height: 34, decoration: BoxDecoration(color: CW.soft, borderRadius: BorderRadius.circular(11)),
        child: Icon(entry.icon, size: 18, color: CW.jade)),
      const SizedBox(width: 11),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [Flexible(child: Text(entry.title, style: CW.text(14, weight: FontWeight.w700))),
          if (entry.unread) ...[const SizedBox(width: 6), const DecoratedBox(decoration: BoxDecoration(color: CW.jade, shape: BoxShape.circle), child: SizedBox(width: 6, height: 6))]]),
        const SizedBox(height: 4), Text(entry.subtitle, style: CW.text(12, color: CW.muted)),
      ])),
      const SizedBox(width: 4), const Icon(Icons.chevron_right, size: 17, color: CW.jade),
    ])));
}

class FloatingPill extends StatelessWidget {
  const FloatingPill({super.key, required this.selected, required this.onSelect, this.reducedMotion = false});
  final int selected;
  final ValueChanged<int> onSelect;
  final bool reducedMotion;
  static const labels = ['Home', 'Explore', 'My Work', 'Messages', 'Profile'];
  static const icons = [Icons.home_outlined, Icons.search, Icons.work_outline, Icons.chat_bubble_outline, Icons.person_outline];
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) {
    final wide = MediaQuery.sizeOf(context).width >= 720;
    final showActiveLabel = constraints.maxWidth >= 300 && MediaQuery.textScalerOf(context).scale(12) <= 18;
    return DecoratedBox(decoration: BoxDecoration(color: CW.white, borderRadius: BorderRadius.circular(40),
      border: Border.all(color: CW.line), boxShadow: const [BoxShadow(color: Color(0x18052f31), blurRadius: 16, offset: Offset(0,4))]),
      child: Padding(padding: const EdgeInsets.all(6), child: Row(children: [
        for (var i = 0; i < labels.length; i++)
          Expanded(flex: !wide && showActiveLabel && selected == i ? 24 : 10, child: Semantics(
            selected: selected == i, button: true, label: labels[i], child: Tooltip(message: labels[i], child: InkWell(
              borderRadius: BorderRadius.circular(32), onTap: () => onSelect(i),
              child: AnimatedContainer(duration: Duration(milliseconds: reducedMotion ? 0 : 240), curve: Curves.easeOutCubic,
                height: 48, padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(color: selected == i ? CW.petrol : Colors.transparent, borderRadius: BorderRadius.circular(32)),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(icons[i], size: 21, color: selected == i ? CW.mint : CW.jade),
                  if (wide || (selected == i && showActiveLabel)) ...[
                    const SizedBox(width: 6),
                    Flexible(child: Text(labels[i], maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: CW.text(11, color: selected == i ? CW.white : CW.jade))),
                  ],
                ])))))),
      ])));
  });
}
