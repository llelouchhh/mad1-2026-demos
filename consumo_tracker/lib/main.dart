import 'dart:math' as math;

import 'package:flutter/material.dart';

void main() => runApp(const KonsumoTrackApp());

class AppColors {
  static const ink = Color(0xFF18332C);
  static const green = Color(0xFF087858);
  static const greenDark = Color(0xFF075F47);
  static const greenSoft = Color(0xFFE8F5F0);
  static const amber = Color(0xFFEDA92A);
  static const amberSoft = Color(0xFFFFF5DD);
  static const blue = Color(0xFF4DA4DA);
  static const blueSoft = Color(0xFFE8F5FC);
  static const violet = Color(0xFF7567D9);
  static const violetSoft = Color(0xFFF0EEFF);
  static const background = Color(0xFFF7F8F6);
  static const line = Color(0xFFE1E8E4);
  static const muted = Color(0xFF7D8F88);
}

class KonsumoTrackApp extends StatelessWidget {
  const KonsumoTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KonsumoTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.green,
          primary: AppColors.green,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: AppColors.background,
        fontFamily: 'sans-serif',
        textTheme: const TextTheme(
          headlineMedium: TextStyle(
            color: AppColors.ink,
            fontSize: 27,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.7,
          ),
          titleMedium: TextStyle(
            color: AppColors.ink,
            fontSize: 16,
            fontWeight: FontWeight.w800,
          ),
          bodyMedium: TextStyle(color: AppColors.muted, height: 1.45),
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class Reading {
  Reading({
    required this.utility,
    required this.value,
    required this.cost,
    required this.date,
  });

  final String utility;
  final String value;
  final String cost;
  final String date;
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _pageIndex = 0;
  bool _weekly = true;
  final List<Reading> _readings = [
    Reading(
      utility: 'Electricity',
      value: '12.6 kWh',
      cost: '₱145.53',
      date: 'Today, 7:42 AM',
    ),
    Reading(
      utility: 'Water',
      value: '0.42 m³',
      cost: '₱18.90',
      date: 'Yesterday, 6:15 PM',
    ),
    Reading(
      utility: 'Wi-Fi',
      value: 'May plan',
      cost: '₱1,499.00',
      date: 'May 22, 9:10 AM',
    ),
    Reading(
      utility: 'Electricity',
      value: '11.9 kWh',
      cost: '₱137.45',
      date: 'May 21, 8:03 AM',
    ),
  ];

  static const _labels = [
    'Overview',
    'Consumption',
    'History',
    'Budget',
    'Tips',
  ];

  static const _icons = [
    Icons.grid_view_rounded,
    Icons.bar_chart_rounded,
    Icons.history_rounded,
    Icons.account_balance_wallet_outlined,
    Icons.lightbulb_outline_rounded,
  ];

  Future<void> _addReading() async {
    final reading = await showModalBottomSheet<Reading>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddReadingSheet(),
    );
    if (reading == null || !mounted) return;
    setState(() => _readings.insert(0, reading));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(Icons.check_circle_rounded, color: Colors.white, size: 19),
            SizedBox(width: 10),
            Text('Meter reading saved'),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.green,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 1,
        shadowColor: Colors.black12,
        titleSpacing: 20,
        title: const Brand(),
        actions: [
          IconButton.filledTonal(
            onPressed: () {},
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFFF2F6F4),
              foregroundColor: AppColors.ink,
            ),
            icon: const Badge(child: Icon(Icons.notifications_none_rounded)),
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFFF2CBB5),
            child: Text(
              'MR',
              style: TextStyle(
                color: Color(0xFF814529),
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 18),
        ],
      ),
      body: SafeArea(
        top: false,
        child: IndexedStack(
          index: _pageIndex,
          children: [
            _overview(),
            const ConsumptionPage(),
            HistoryPage(readings: _readings),
            const BudgetPage(),
            const RecommendationsPage(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addReading,
        backgroundColor: AppColors.green,
        foregroundColor: Colors.white,
        elevation: 4,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add reading',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      bottomNavigationBar: KonsumoNavigationBar(
        selectedIndex: _pageIndex,
        labels: _labels,
        icons: _icons,
        onSelected: (index) => setState(() => _pageIndex = index),
      ),
    );
  }

  Widget _overview() {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 120),
          sliver: SliverList.list(
            children: [
              const Text(
                'REYES HOUSEHOLD  ·  QUEZON CITY',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.15,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                'Magandang umaga,\nMaria!',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 7),
              const Text(
                'Here’s how your household is doing today.',
                style: TextStyle(color: AppColors.muted, fontSize: 13),
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  Expanded(
                    child: UtilityCard(
                      title: 'ELECTRICITY',
                      value: '326.8',
                      unit: 'kWh',
                      cost: '₱3,774.54',
                      change: '↓ 8.4%',
                      icon: Icons.bolt_rounded,
                      color: AppColors.amber,
                      softColor: AppColors.amberSoft,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: UtilityCard(
                      title: 'WATER',
                      value: '12.7',
                      unit: 'm³',
                      cost: '₱571.50',
                      change: '↓ 3.2%',
                      icon: Icons.water_drop_rounded,
                      color: AppColors.blue,
                      softColor: AppColors.blueSoft,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const UtilityCard(
                title: 'WI-FI BILL',
                value: '₱1,499',
                unit: '/ month',
                cost: 'Due May 28  ·  200 Mbps plan',
                change: 'Paid',
                icon: Icons.wifi_rounded,
                color: AppColors.violet,
                softColor: AppColors.violetSoft,
              ),
              const SizedBox(height: 14),
              const BudgetCard(),
              const SizedBox(height: 14),
              ChartCard(
                weekly: _weekly,
                onChanged: (value) => setState(() => _weekly = value),
              ),
              const SizedBox(height: 14),
              const InsightCard(),
              const SizedBox(height: 14),
              SectionHeader(
                title: 'Recent readings',
                subtitle: 'Your latest meter activity',
                action: 'View all',
                onTap: () => setState(() => _pageIndex = 2),
              ),
              const SizedBox(height: 8),
              SurfaceCard(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: _readings
                      .take(3)
                      .map(
                        (reading) => ReadingTile(
                          reading: reading,
                        showDivider: reading != _readings.take(3).last,
                        ),
                      )
                      .toList(),
                ),
              ),
              const SizedBox(height: 14),
              const ImpactCard(),
            ],
          ),
        ),
      ],
    );
  }
}

class KonsumoNavigationBar extends StatelessWidget {
  const KonsumoNavigationBar({
    required this.selectedIndex,
    required this.labels,
    required this.icons,
    required this.onSelected,
    super.key,
  });

  final int selectedIndex;
  final List<String> labels;
  final List<IconData> icons;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColors.line)),
        boxShadow: [
          BoxShadow(
            color: Color(0x120F3328),
            blurRadius: 22,
            offset: Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: List.generate(labels.length, (index) {
              final selected = selectedIndex == index;
              return Expanded(
                child: Semantics(
                  selected: selected,
                  button: true,
                  label: '${labels[index]} tab',
                  child: InkWell(
                    onTap: () => onSelected(index),
                    splashColor: AppColors.greenSoft,
                    highlightColor: AppColors.greenSoft.withOpacity(.45),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 220),
                            curve: Curves.easeOutCubic,
                            width: selected ? 42 : 34,
                            height: 30,
                            decoration: BoxDecoration(
                              color: selected
                                  ? AppColors.greenSoft
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              icons[index],
                              size: selected ? 21 : 20,
                              color: selected
                                  ? AppColors.green
                                  : const Color(0xFF87968F),
                            ),
                          ),
                          const SizedBox(height: 3),
                          AnimatedDefaultTextStyle(
                            duration: const Duration(milliseconds: 220),
                            style: TextStyle(
                              color: selected
                                  ? AppColors.green
                                  : const Color(0xFF87968F),
                              fontSize: 9,
                              fontWeight: selected
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                            ),
                            child: Text(
                              labels[index],
                              maxLines: 1,
                              overflow: TextOverflow.fade,
                              softWrap: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class Brand extends StatelessWidget {
  const Brand({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.green,
            borderRadius: BorderRadius.all(Radius.circular(11)),
          ),
          child: Padding(
            padding: EdgeInsets.all(8),
            child: Icon(Icons.energy_savings_leaf_rounded, color: Colors.white, size: 20),
          ),
        ),
        SizedBox(width: 9),
        Text(
          'Konsumo',
          style: TextStyle(
            color: AppColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
        Text(
          'Track',
          style: TextStyle(
            color: Color(0xFF10A77A),
            fontSize: 18,
            fontWeight: FontWeight.w900,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class SurfaceCard extends StatelessWidget {
  const SurfaceCard({
    required this.child,
    this.padding = const EdgeInsets.all(18),
    super.key,
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A1D4237),
            blurRadius: 14,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }
}

class UtilityCard extends StatelessWidget {
  const UtilityCard({
    required this.title,
    required this.value,
    required this.unit,
    required this.cost,
    required this.change,
    required this.icon,
    required this.color,
    required this.softColor,
    super.key,
  });

  final String title;
  final String value;
  final String unit;
  final String cost;
  final String change;
  final IconData icon;
  final Color color;
  final Color softColor;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: softColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  change,
                  style: const TextStyle(
                    color: AppColors.green,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: value,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
                children: [
                  TextSpan(
                    text: ' $unit',
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            cost,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class BudgetCard extends StatelessWidget {
  const BudgetCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'MONTHLY BUDGET',
                      style: TextStyle(
                        color: AppColors.muted,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text.rich(
                      TextSpan(
                        text: '₱5,845 ',
                        style: TextStyle(
                          color: AppColors.ink,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                        children: [
                          TextSpan(
                            text: 'of ₱7,500',
                            style: TextStyle(
                              color: AppColors.muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: AppColors.green,
                  size: 21,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: const LinearProgressIndicator(
              value: 0.78,
              minHeight: 9,
              backgroundColor: Color(0xFFEDF1EF),
              color: AppColors.green,
            ),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '78% used',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                '₱1,655 remaining',
                style: TextStyle(color: AppColors.muted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ChartCard extends StatelessWidget {
  const ChartCard({
    required this.weekly,
    required this.onChanged,
    super.key,
  });

  final bool weekly;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Consumption overview',
                      style: TextStyle(
                        color: AppColors.ink,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'May 19–25, 2025',
                      style: TextStyle(color: AppColors.muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
              SegmentedButton<bool>(
                segments: const [
                  ButtonSegment(value: true, label: Text('Week')),
                  ButtonSegment(value: false, label: Text('Month')),
                ],
                selected: {weekly},
                onSelectionChanged: (value) => onChanged(value.first),
                showSelectedIcon: false,
                style: ButtonStyle(
                  textStyle: const WidgetStatePropertyAll(
                    TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
                  ),
                  padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 8),
                  ),
                  visualDensity: VisualDensity.compact,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 185,
            width: double.infinity,
            child: CustomPaint(
              painter: UsageChartPainter(
                weekly
                    ? const [42, 57, 49, 65, 59, 78, 69]
                    : const [65, 48, 73, 59, 82, 68, 77],
                weekly
                    ? const [48, 36, 52, 44, 63, 55, 72]
                    : const [52, 61, 47, 70, 58, 74, 64],
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChartLegend(color: AppColors.amber, label: 'Electricity'),
              SizedBox(width: 22),
              ChartLegend(color: AppColors.blue, label: 'Water'),
            ],
          ),
        ],
      ),
    );
  }
}

class UsageChartPainter extends CustomPainter {
  UsageChartPainter(this.energy, this.water);

  final List<int> energy;
  final List<int> water;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = const Color(0xFFE8EEEB)
      ..strokeWidth = 1;
    final labelPainter = TextPainter(textDirection: TextDirection.ltr);
    const labels = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];
    final chartHeight = size.height - 22;

    for (var i = 0; i < 4; i++) {
      final y = chartHeight * i / 4;
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final groupWidth = size.width / 7;
    final barWidth = math.min(11.0, groupWidth * .24);
    final energyPaint = Paint()..color = AppColors.amber;
    final waterPaint = Paint()..color = AppColors.blue;

    for (var i = 0; i < 7; i++) {
      final center = groupWidth * (i + .5);
      final energyHeight = chartHeight * energy[i] / 100;
      final waterHeight = chartHeight * water[i] / 100;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            center - barWidth - 2,
            chartHeight - energyHeight,
            barWidth,
            energyHeight,
          ),
          const Radius.circular(3),
        ),
        energyPaint,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(
            center + 2,
            chartHeight - waterHeight,
            barWidth,
            waterHeight,
          ),
          const Radius.circular(3),
        ),
        waterPaint,
      );
      labelPainter
        ..text = TextSpan(
          text: labels[i],
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        )
        ..layout();
      labelPainter.paint(
        canvas,
        Offset(center - labelPainter.width / 2, chartHeight + 8),
      );
    }
  }

  @override
  bool shouldRepaint(covariant UsageChartPainter oldDelegate) =>
      oldDelegate.energy != energy || oldDelegate.water != water;
}

class ChartLegend extends StatelessWidget {
  const ChartLegend({required this.color, required this.label, super.key});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class InsightCard extends StatelessWidget {
  const InsightCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.green,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x290B7657),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.auto_awesome_rounded, color: Colors.white),
          ),
          const SizedBox(height: 18),
          const Text(
            'SMART INSIGHT',
            style: TextStyle(
              color: Color(0xFFA8DACB),
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Your weekend energy use is 18% higher.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w900,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 9),
          const Text(
            'Laundry and cooling contribute most. Running full loads before noon could save around ₱240 monthly.',
            style: TextStyle(
              color: Color(0xFFCCE8DF),
              fontSize: 12,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 15),
          TextButton.icon(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              padding: EdgeInsets.zero,
            ),
            label: const Text(
              'View recommendations',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
            ),
            iconAlignment: IconAlignment.end,
            icon: const Icon(Icons.arrow_forward_rounded, size: 16),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onTap,
    super.key,
  });

  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(color: AppColors.muted, fontSize: 10),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: onTap,
          child: Text(
            action,
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class ReadingTile extends StatelessWidget {
  const ReadingTile({
    required this.reading,
    this.showDivider = true,
    super.key,
  });

  final Reading reading;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final electricity = reading.utility == 'Electricity';
    final wifi = reading.utility == 'Wi-Fi';
    final color = wifi
        ? AppColors.violet
        : electricity
            ? AppColors.amber
            : AppColors.blue;
    final background = wifi
        ? AppColors.violetSoft
        : electricity
            ? AppColors.amberSoft
            : AppColors.blueSoft;
    final icon = wifi
        ? Icons.wifi_rounded
        : electricity
            ? Icons.bolt_rounded
            : Icons.water_drop_rounded;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        border: showDivider
            ? const Border(bottom: BorderSide(color: Color(0xFFEDF1EF)))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 39,
            height: 39,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: color,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${reading.utility} reading',
                  style: const TextStyle(
                    color: AppColors.ink,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  reading.date,
                  style: const TextStyle(color: AppColors.muted, fontSize: 9),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                reading.value,
                style: const TextStyle(
                  color: AppColors.ink,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                reading.cost,
                style: const TextStyle(color: AppColors.muted, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ImpactCard extends StatelessWidget {
  const ImpactCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'This month’s impact',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Small changes, meaningful results',
            style: TextStyle(color: AppColors.muted, fontSize: 10),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              Expanded(
                child: ImpactStat(
                  icon: Icons.energy_savings_leaf_rounded,
                  value: '18.4 kg',
                  label: 'CO₂ avoided',
                  color: AppColors.green,
                  background: AppColors.greenSoft,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: ImpactStat(
                  icon: Icons.water_drop_rounded,
                  value: '1,240 L',
                  label: 'Water saved',
                  color: AppColors.blue,
                  background: AppColors.blueSoft,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ImpactStat extends StatelessWidget {
  const ImpactStat({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
    required this.background,
    super.key,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: color, size: 17),
          ),
          const SizedBox(height: 11),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.ink,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(color: AppColors.muted, fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class AddReadingSheet extends StatefulWidget {
  const AddReadingSheet({super.key});

  @override
  State<AddReadingSheet> createState() => _AddReadingSheetState();
}

class _AddReadingSheetState extends State<AddReadingSheet> {
  String _utility = 'Electricity';
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save() {
    final amount = double.tryParse(_controller.text.trim());
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid consumption amount.')),
      );
      return;
    }
    final isElectricity = _utility == 'Electricity';
    final isWifi = _utility == 'Wi-Fi';
    final rate = isElectricity
        ? 11.55
        : isWifi
            ? 1.0
            : 45.0;
    Navigator.of(context).pop(
      Reading(
        utility: _utility,
        value: isWifi
            ? 'Monthly plan'
            : '${amount.toStringAsFixed(isElectricity ? 1 : 2)} ${isElectricity ? 'kWh' : 'm³'}',
        cost: '₱${(amount * rate).toStringAsFixed(2)}',
        date: 'Just now',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFD8E0DC),
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Add meter reading',
              style: TextStyle(
                color: AppColors.ink,
                fontSize: 22,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Record today’s household usage.',
              style: TextStyle(color: AppColors.muted, fontSize: 12),
            ),
            const SizedBox(height: 22),
            SegmentedButton<String>(
              expandedInsets: EdgeInsets.zero,
              segments: const [
                ButtonSegment(
                  value: 'Electricity',
                  icon: Icon(Icons.bolt_rounded),
                  label: Text('Electricity'),
                ),
                ButtonSegment(
                  value: 'Water',
                  icon: Icon(Icons.water_drop_rounded),
                  label: Text('Water'),
                ),
                ButtonSegment(
                  value: 'Wi-Fi',
                  icon: Icon(Icons.wifi_rounded),
                  label: Text('Wi-Fi'),
                ),
              ],
              selected: {_utility},
              onSelectionChanged: (value) =>
                  setState(() => _utility = value.first),
              showSelectedIcon: false,
            ),
            const SizedBox(height: 20),
            Text(
              _utility == 'Wi-Fi' ? 'MONTHLY BILL AMOUNT' : 'CONSUMPTION USED',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.9,
              ),
            ),
            const SizedBox(height: 7),
            TextField(
              controller: _controller,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: _utility == 'Electricity'
                    ? 'e.g. 12.4'
                    : _utility == 'Water'
                        ? 'e.g. 0.41'
                        : 'e.g. 1499',
                prefixText: _utility == 'Wi-Fi' ? '₱ ' : null,
                suffixText: _utility == 'Electricity'
                    ? 'kWh'
                    : _utility == 'Water'
                        ? 'm³'
                        : null,
                filled: true,
                fillColor: const Color(0xFFFAFBFA),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: const BorderSide(
                    color: AppColors.green,
                    width: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _save,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.add_rounded, size: 20),
                label: const Text(
                  'Save meter reading',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HistoryPage extends StatefulWidget {
  const HistoryPage({required this.readings, super.key});

  final List<Reading> readings;

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final readings = _filter == 'All'
        ? widget.readings
        : widget.readings.where((reading) => reading.utility == _filter).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 120),
      children: [
        Text('Consumption history', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        const Text(
          'Your previous readings and estimated expenses.',
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 20),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['All', 'Electricity', 'Water', 'Wi-Fi']
                .map(
                  (filter) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: _filter == filter,
                      onSelected: (_) => setState(() => _filter = filter),
                      selectedColor: AppColors.greenSoft,
                      labelStyle: TextStyle(
                        color: _filter == filter ? AppColors.green : AppColors.muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                      side: const BorderSide(color: AppColors.line),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 14),
        SurfaceCard(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: readings.isEmpty
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 34),
                  child: Center(
                    child: Text(
                      'No entries for this utility yet.',
                      style: TextStyle(color: AppColors.muted, fontSize: 12),
                    ),
                  ),
                )
              : Column(
                  children: readings
                      .map(
                        (reading) => ReadingTile(
                          reading: reading,
                          showDivider: reading != readings.last,
                        ),
                      )
                      .toList(),
                ),
        ),
      ],
    );
  }
}

class ConsumptionPage extends StatefulWidget {
  const ConsumptionPage({super.key});

  @override
  State<ConsumptionPage> createState() => _ConsumptionPageState();
}

class _ConsumptionPageState extends State<ConsumptionPage> {
  String _utility = 'Electricity';
  bool _weekly = true;

  @override
  Widget build(BuildContext context) {
    final electricity = _utility == 'Electricity';
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 120),
      children: [
        Text('Consumption', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        const Text(
          'Understand where your household resources go.',
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 20),
        SegmentedButton<String>(
          expandedInsets: EdgeInsets.zero,
          segments: const [
            ButtonSegment(
              value: 'Electricity',
              icon: Icon(Icons.bolt_rounded),
              label: Text('Electricity'),
            ),
            ButtonSegment(
              value: 'Water',
              icon: Icon(Icons.water_drop_rounded),
              label: Text('Water'),
            ),
          ],
          selected: {_utility},
          onSelectionChanged: (value) => setState(() => _utility = value.first),
          showSelectedIcon: false,
        ),
        const SizedBox(height: 14),
        SurfaceCard(
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: electricity ? AppColors.amberSoft : AppColors.blueSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  electricity ? Icons.bolt_rounded : Icons.water_drop_rounded,
                  color: electricity ? AppColors.amber : AppColors.blue,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      electricity ? '326.8 kWh this month' : '12.7 m³ this month',
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      electricity ? '₱3,774.54 estimated cost' : '₱571.50 estimated cost',
                      style: const TextStyle(color: AppColors.muted, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Text(
                '↓ 8.4%',
                style: TextStyle(
                  color: AppColors.green,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ChartCard(
          weekly: _weekly,
          onChanged: (value) => setState(() => _weekly = value),
        ),
        const SizedBox(height: 14),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Usage breakdown',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 18),
              UsageRow(
                label: electricity ? 'Cooling' : 'Bathroom',
                value: electricity ? '38%' : '44%',
                progress: electricity ? .38 : .44,
                color: electricity ? AppColors.amber : AppColors.blue,
              ),
              const SizedBox(height: 15),
              UsageRow(
                label: electricity ? 'Appliances' : 'Laundry',
                value: electricity ? '27%' : '28%',
                progress: electricity ? .27 : .28,
                color: electricity ? AppColors.amber : AppColors.blue,
              ),
              const SizedBox(height: 15),
              UsageRow(
                label: electricity ? 'Lighting & others' : 'Kitchen & others',
                value: electricity ? '35%' : '28%',
                progress: electricity ? .35 : .28,
                color: electricity ? AppColors.amber : AppColors.blue,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class UsageRow extends StatelessWidget {
  const UsageRow({
    required this.label,
    required this.value,
    required this.progress,
    required this.color,
    super.key,
  });

  final String label;
  final String value;
  final double progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.ink,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 7,
            color: color,
            backgroundColor: const Color(0xFFEDF1EF),
          ),
        ),
      ],
    );
  }
}

class BudgetPage extends StatefulWidget {
  const BudgetPage({super.key});

  @override
  State<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  double _budget = 7500;

  @override
  Widget build(BuildContext context) {
    const spent = 5845.0;
    final percent = (spent / _budget).clamp(0.0, 1.0).toDouble();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 120),
      children: [
        Text('Monthly budget', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        const Text(
          'Keep every household utility within your plan.',
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: AppColors.green,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TOTAL SPENDING',
                style: TextStyle(
                  color: Color(0xFFA8DACB),
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '₱5,845 of ₱${_budget.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: percent,
                  minHeight: 10,
                  color: Colors.white,
                  backgroundColor: Colors.white24,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                '₱${math.max(0, _budget - spent).toStringAsFixed(0)} remaining this month',
                style: const TextStyle(color: Color(0xFFCCE8DF), fontSize: 10),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SurfaceCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Set total budget',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Slider(
                value: _budget,
                min: 6000,
                max: 12000,
                divisions: 24,
                label: '₱${_budget.toStringAsFixed(0)}',
                onChanged: (value) => setState(() => _budget = value),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('₱6,000', style: TextStyle(color: AppColors.muted, fontSize: 9)),
                  Text(
                    'Budget: ₱${_budget.toStringAsFixed(0)}',
                    style: const TextStyle(
                      color: AppColors.green,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Text('₱12,000', style: TextStyle(color: AppColors.muted, fontSize: 9)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const BudgetUtilityTile(
          icon: Icons.bolt_rounded,
          title: 'Electricity',
          spent: '₱3,774.54',
          allocation: '₱4,800',
          progress: .79,
          color: AppColors.amber,
          background: AppColors.amberSoft,
        ),
        const SizedBox(height: 10),
        const BudgetUtilityTile(
          icon: Icons.water_drop_rounded,
          title: 'Water',
          spent: '₱571.50',
          allocation: '₱900',
          progress: .64,
          color: AppColors.blue,
          background: AppColors.blueSoft,
        ),
        const SizedBox(height: 10),
        const BudgetUtilityTile(
          icon: Icons.wifi_rounded,
          title: 'Wi-Fi',
          spent: '₱1,499.00',
          allocation: '₱1,800',
          progress: .83,
          color: AppColors.violet,
          background: AppColors.violetSoft,
        ),
      ],
    );
  }
}

class BudgetUtilityTile extends StatelessWidget {
  const BudgetUtilityTile({
    required this.icon,
    required this.title,
    required this.spent,
    required this.allocation,
    required this.progress,
    required this.color,
    required this.background,
    super.key,
  });

  final IconData icon;
  final String title;
  final String spent;
  final String allocation;
  final double progress;
  final Color color;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return SurfaceCard(
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '$spent / $allocation',
                      style: const TextStyle(color: AppColors.muted, fontSize: 9),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 7,
                    color: color,
                    backgroundColor: const Color(0xFFEDF1EF),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class RecommendationsPage extends StatefulWidget {
  const RecommendationsPage({super.key});

  @override
  State<RecommendationsPage> createState() => _RecommendationsPageState();
}

class _RecommendationsPageState extends State<RecommendationsPage> {
  final Set<int> _completed = {};

  static const _tips = [
    (
      Icons.local_laundry_service_outlined,
      'Run full laundry loads',
      'Do laundry before noon and use full loads to save around ₱240 monthly.',
      '₱240/mo',
      AppColors.amber,
      AppColors.amberSoft,
    ),
    (
      Icons.ac_unit_rounded,
      'Raise cooling by 1°C',
      'Set your air conditioner to 25°C during the warmest hours.',
      '₱180/mo',
      AppColors.green,
      AppColors.greenSoft,
    ),
    (
      Icons.water_drop_outlined,
      'Shorten showers',
      'Reducing each shower by two minutes can save about 720 liters.',
      '720 L/mo',
      AppColors.blue,
      AppColors.blueSoft,
    ),
    (
      Icons.router_outlined,
      'Schedule Wi-Fi downtime',
      'Turn off the router automatically while everyone is asleep.',
      '6 hrs/day',
      AppColors.violet,
      AppColors.violetSoft,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 120),
      children: [
        Text('Smart recommendations', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 6),
        const Text(
          'Personalized actions based on your household usage.',
          style: TextStyle(color: AppColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 20),
        SurfaceCard(
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.greenSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.eco_rounded, color: AppColors.green),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${_completed.length} of ${_tips.length} actions completed',
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 7),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: _completed.length / _tips.length,
                        minHeight: 7,
                        color: AppColors.green,
                        backgroundColor: const Color(0xFFEDF1EF),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(_tips.length, (index) {
          final tip = _tips[index];
          final done = _completed.contains(index);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: SurfaceCard(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: tip.$6,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(tip.$1, color: tip.$5, size: 21),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                tip.$2,
                                style: TextStyle(
                                  color: AppColors.ink,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  decoration: done ? TextDecoration.lineThrough : null,
                                ),
                              ),
                            ),
                            Text(
                              tip.$4,
                              style: const TextStyle(
                                color: AppColors.green,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          tip.$3,
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 10,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton.icon(
                          onPressed: () => setState(() {
                            done ? _completed.remove(index) : _completed.add(index);
                          }),
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            visualDensity: VisualDensity.compact,
                          ),
                          icon: Icon(
                            done ? Icons.check_circle_rounded : Icons.circle_outlined,
                            size: 17,
                          ),
                          label: Text(
                            done ? 'Completed' : 'Mark as done',
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
