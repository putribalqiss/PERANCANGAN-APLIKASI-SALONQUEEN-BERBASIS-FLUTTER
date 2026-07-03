import 'package:flutter/material.dart';

import '../app/app_colors.dart';
import '../data/dummy_data.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  String selectedRange = 'Harian';
  String selectedPayment = 'All';
  String searchQuery = '';

  final List<_ChartPoint> dailyData = const [
    _ChartPoint(label: 'Sen', value: 120000),
    _ChartPoint(label: 'Sel', value: 160000),
    _ChartPoint(label: 'Rab', value: 90000),
    _ChartPoint(label: 'Kam', value: 250000),
    _ChartPoint(label: 'Jum', value: 300000),
    _ChartPoint(label: 'Sab', value: 180000),
    _ChartPoint(label: 'Min', value: 220000),
  ];

  final List<_ChartPoint> weeklyData = const [
    _ChartPoint(label: 'W1', value: 580000),
    _ChartPoint(label: 'W2', value: 740000),
    _ChartPoint(label: 'W3', value: 620000),
    _ChartPoint(label: 'W4', value: 890000),
  ];

  final List<_ChartPoint> monthlyData = const [
    _ChartPoint(label: 'Jan', value: 1800000),
    _ChartPoint(label: 'Feb', value: 2100000),
    _ChartPoint(label: 'Mar', value: 2450000),
    _ChartPoint(label: 'Apr', value: 2280000),
    _ChartPoint(label: 'Mei', value: 2750000),
    _ChartPoint(label: 'Jun', value: 3100000),
  ];

  final List<_ChartPoint> yearlyData = const [
    _ChartPoint(label: '2023', value: 14500000),
    _ChartPoint(label: '2024', value: 18700000),
    _ChartPoint(label: '2025', value: 22600000),
    _ChartPoint(label: '2026', value: 26800000),
  ];

  bool _isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 920;
  }

  Color _strongColor(Color color) {
    if (color == AppColors.lavender) return AppColors.primary;
    if (color == AppColors.peach) return AppColors.accent;
    if (color == AppColors.mint) return AppColors.success;
    if (color == AppColors.blueSoft) return Colors.blueAccent;
    return color;
  }

  List<String> get ranges {
    return ['Harian', 'Mingguan', 'Bulanan', 'Tahunan'];
  }

  List<String> get payments {
    final data = DummyData.histories
        .map((item) => item.paymentStatus)
        .toSet()
        .toList();

    return ['All', ...data];
  }

  List<SalonHistoryData> get filteredHistories {
    return DummyData.histories.where((item) {
      final keyword = searchQuery.toLowerCase();

      final matchPayment =
          selectedPayment == 'All' || item.paymentStatus == selectedPayment;

      final matchSearch = item.customerName.toLowerCase().contains(keyword) ||
          item.treatment.toLowerCase().contains(keyword) ||
          item.stylistName.toLowerCase().contains(keyword) ||
          item.date.toLowerCase().contains(keyword) ||
          item.paymentStatus.toLowerCase().contains(keyword) ||
          item.note.toLowerCase().contains(keyword);

      return matchPayment && matchSearch;
    }).toList();
  }

  List<_ChartPoint> get activeChartData {
    if (selectedRange == 'Mingguan') return weeklyData;
    if (selectedRange == 'Bulanan') return monthlyData;
    if (selectedRange == 'Tahunan') return yearlyData;
    return dailyData;
  }

  int get activeTotal {
    return activeChartData.fold(
      0,
      (previousValue, item) => previousValue + item.value,
    );
  }

  int get totalHistoryRevenue {
    return DummyData.histories.fold(
      0,
      (previousValue, item) => previousValue + item.price,
    );
  }

  SalonHistoryData get topTreatment {
    final list = [...DummyData.histories];
    list.sort((a, b) => b.price.compareTo(a.price));
    return list.first;
  }

  void _showSnack(String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$title akan kita upgrade nanti 🔥'),
      ),
    );
  }

  void _showHistoryDetail(SalonHistoryData history) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(36),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColors.textGrey.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Container(
                    width: 88,
                    height: 88,
                    decoration: BoxDecoration(
                      color: history.color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Icon(
                      history.icon,
                      color: _strongColor(history.color),
                      size: 42,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    history.customerName,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    history.treatment,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Column(
                      children: [
                        _detailRow(
                          icon: Icons.calendar_month_rounded,
                          title: 'Tanggal',
                          value: history.date,
                        ),
                        const SizedBox(height: 12),
                        _detailRow(
                          icon: Icons.person_rounded,
                          title: 'Stylist',
                          value: history.stylistName,
                        ),
                        const SizedBox(height: 12),
                        _detailRow(
                          icon: Icons.payments_rounded,
                          title: 'Harga',
                          value: DummyData.formatRupiah(history.price),
                        ),
                        const SizedBox(height: 12),
                        _detailRow(
                          icon: Icons.verified_rounded,
                          title: 'Payment',
                          value: history.paymentStatus,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: Text(
                      history.note,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 13,
                        height: 1.55,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _sheetButton(
                          title: 'Export',
                          icon: Icons.download_rounded,
                          color: AppColors.accent,
                          onTap: () {
                            Navigator.pop(context);
                            _showSnack('Export history');
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _sheetButton(
                          title: 'Close',
                          icon: Icons.close_rounded,
                          color: AppColors.primary,
                          onTap: () => Navigator.pop(context),
                          filled: true,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          color: AppColors.primary,
          size: 20,
        ),
        const SizedBox(width: 10),
        Text(
          '$title:',
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _sheetButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
    bool filled = false,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: filled ? color : color.withOpacity(0.12),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: filled ? Colors.white : _strongColor(color),
              size: 18,
            ),
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: filled ? Colors.white : _strongColor(color),
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = _isDesktop(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showSnack('Tambah history'),
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add History',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
      ),
      body: isDesktop ? _desktopLayout() : _mobileLayout(),
    );
  }

  Widget _desktopLayout() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(18, 8, 24, 110),
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 7,
              child: _heroSection(),
            ),
            const SizedBox(width: 18),
            Expanded(
              flex: 4,
              child: _historyInsightPanel(),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _statGrid(),
        const SizedBox(height: 18),
        _chartDashboard(),
        const SizedBox(height: 18),
        _toolbar(),
        const SizedBox(height: 16),
        _historyGrid(),
      ],
    );
  }

  Widget _mobileLayout() {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 120),
      children: [
        _heroSection(),
        const SizedBox(height: 18),
        _historyInsightPanel(),
        const SizedBox(height: 18),
        _statGrid(),
        const SizedBox(height: 18),
        _chartDashboard(),
        const SizedBox(height: 18),
        _toolbar(),
        const SizedBox(height: 16),
        _historyList(),
      ],
    );
  }

  Widget _heroSection() {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.secondary,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(38),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.26),
            blurRadius: 28,
            offset: const Offset(0, 16),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;

          final textContent = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.18),
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.20),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.receipt_long_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                    SizedBox(width: 7),
                    Text(
                      'Treatment History',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Track salon revenue with cute mini charts',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  height: 1.08,
                  letterSpacing: -1,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Pantau riwayat perawatan, transaksi, pembayaran, stylist, dan perkembangan revenue dari harian sampai tahunan.',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  height: 1.55,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 22),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  _HeroChip(title: 'Daily'),
                  _HeroChip(title: 'Weekly'),
                  _HeroChip(title: 'Monthly'),
                  _HeroChip(title: 'Yearly'),
                ],
              ),
            ],
          );

          final iconBox = Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),
              borderRadius: BorderRadius.circular(36),
              border: Border.all(
                color: Colors.white.withOpacity(0.20),
              ),
            ),
            child: const Icon(
              Icons.show_chart_rounded,
              color: Colors.white,
              size: 52,
            ),
          );

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                textContent,
                const SizedBox(height: 22),
                Center(child: iconBox),
              ],
            );
          }

          return Row(
            children: [
              Expanded(child: textContent),
              const SizedBox(width: 20),
              iconBox,
            ],
          );
        },
      ),
    );
  }

  Widget _historyInsightPanel() {
    final treatment = topTreatment;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.auto_graph_rounded,
                  color: AppColors.primary,
                  size: 27,
                ),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'History Insight',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.4,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Ringkasan treatment salon',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(26),
            ),
            child: Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: treatment.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Icon(
                    treatment.icon,
                    color: _strongColor(treatment.color),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Top Treatment',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        treatment.treatment,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${treatment.customerName} • ${DummyData.formatRupiah(treatment.price)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _miniMetric(
                  title: 'History',
                  value: '${DummyData.histories.length}',
                  icon: Icons.receipt_long_rounded,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _miniMetric(
                  title: 'Revenue',
                  value: DummyData.formatRupiah(totalHistoryRevenue),
                  icon: Icons.payments_rounded,
                  color: AppColors.accent,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniMetric({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: _strongColor(color),
            size: 22,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statGrid() {
    final stats = [
      _HistoryStat(
        icon: Icons.receipt_long_rounded,
        title: 'Histories',
        value: '${DummyData.histories.length}',
        subtitle: 'Treatment selesai',
        color: AppColors.primary,
      ),
      _HistoryStat(
        icon: Icons.payments_rounded,
        title: 'Revenue',
        value: DummyData.formatRupiah(totalHistoryRevenue),
        subtitle: 'Total income',
        color: AppColors.success,
      ),
      _HistoryStat(
        icon: Icons.verified_rounded,
        title: 'Paid',
        value: '${DummyData.histories.where((e) => e.paymentStatus == 'Paid').length}',
        subtitle: 'Pembayaran lunas',
        color: AppColors.accent,
      ),
      _HistoryStat(
        icon: Icons.auto_graph_rounded,
        title: selectedRange,
        value: DummyData.formatRupiah(activeTotal),
        subtitle: 'Grafik aktif',
        color: AppColors.danger,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final count = width >= 1050
            ? 4
            : width >= 650
                ? 2
                : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            mainAxisExtent: 150,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
          ),
          itemBuilder: (context, index) {
            final item = stats[index];

            return Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.035),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: item.color.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Icon(
                      item.icon,
                      color: _strongColor(item.color),
                      size: 27,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.4,
                          ),
                        ),
                        Text(
                          item.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textDark,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _chartDashboard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(36),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          _chartHeader(),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 760;

              if (compact) {
                return Column(
                  children: [
                    _mainChartCard(),
                    const SizedBox(height: 14),
                    _miniChartGrid(),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 7,
                    child: _mainChartCard(),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 5,
                    child: _miniChartGrid(),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _chartHeader() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Revenue Analytics',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.4,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'Grafik mini harian, mingguan, bulanan, dan tahunan',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          constraints: const BoxConstraints(maxWidth: 360),
          height: 46,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: ranges.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final item = ranges[index];
              final active = selectedRange == item;

              return InkWell(
                borderRadius: BorderRadius.circular(99),
                onTap: () {
                  setState(() {
                    selectedRange = item;
                  });
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: active ? AppColors.primary : AppColors.background,
                    borderRadius: BorderRadius.circular(99),
                  ),
                  child: Text(
                    item,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: active ? Colors.white : AppColors.textGrey,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _mainChartCard() {
    return Container(
      height: 320,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.13),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.show_chart_rounded,
                  color: AppColors.primary,
                  size: 27,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Grafik $selectedRange',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Total: ${DummyData.formatRupiah(activeTotal)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textGrey,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _CuteLineChart(
              data: activeChartData,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniChartGrid() {
    final miniCharts = [
      _MiniChartData(title: 'Harian', data: dailyData, color: AppColors.primary),
      _MiniChartData(title: 'Mingguan', data: weeklyData, color: AppColors.success),
      _MiniChartData(title: 'Bulanan', data: monthlyData, color: AppColors.accent),
      _MiniChartData(title: 'Tahunan', data: yearlyData, color: AppColors.danger),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth < 430 ? 1 : 2;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: miniCharts.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            mainAxisExtent: 153,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final item = miniCharts[index];
            final total = item.data.fold(
              0,
              (previousValue, element) => previousValue + element.value,
            );

            return InkWell(
              borderRadius: BorderRadius.circular(26),
              onTap: () {
                setState(() {
                  selectedRange = item.title;
                });
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: item.title == selectedRange
                      ? item.color.withOpacity(0.13)
                      : AppColors.background,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: item.title == selectedRange
                        ? item.color.withOpacity(0.28)
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            item.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.auto_graph_rounded,
                          color: _strongColor(item.color),
                          size: 18,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        DummyData.formatRupiah(total),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: _CuteLineChart(
                        data: item.data,
                        color: item.color,
                        showLabels: false,
                        strokeWidth: 3,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _toolbar() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 720;

          final searchBox = TextField(
            onChanged: (value) {
              setState(() {
                searchQuery = value;
              });
            },
            decoration: const InputDecoration(
              hintText: 'Search history...',
              prefixIcon: Icon(Icons.search_rounded),
            ),
          );

          final paymentBox = SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: payments.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = payments[index];
                final active = selectedPayment == item;

                return InkWell(
                  borderRadius: BorderRadius.circular(99),
                  onTap: () {
                    setState(() {
                      selectedPayment = item;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: active ? AppColors.primary : AppColors.background,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      item,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: active ? Colors.white : AppColors.textGrey,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                );
              },
            ),
          );

          if (compact) {
            return Column(
              children: [
                searchBox,
                const SizedBox(height: 12),
                paymentBox,
              ],
            );
          }

          return Row(
            children: [
              Expanded(
                flex: 4,
                child: searchBox,
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 6,
                child: paymentBox,
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _historyGrid() {
    final list = filteredHistories;

    if (list.isEmpty) {
      return _emptyState();
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 430,
        mainAxisExtent: 395,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemBuilder: (context, index) {
        return _historyCard(list[index]);
      },
    );
  }

  Widget _historyList() {
    final list = filteredHistories;

    if (list.isEmpty) {
      return _emptyState();
    }

    return Column(
      children: list.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: SizedBox(
            height: 395,
            child: _historyCard(item),
          ),
        );
      }).toList(),
    );
  }

  Widget _emptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(32),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.search_off_rounded,
            color: AppColors.primary,
            size: 54,
          ),
          SizedBox(height: 12),
          Text(
            'History tidak ditemukan',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Coba gunakan keyword atau filter pembayaran lain.',
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColors.textGrey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyCard(SalonHistoryData item) {
    return InkWell(
      borderRadius: BorderRadius.circular(34),
      onTap: () => _showHistoryDetail(item),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(34),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 20,
              offset: const Offset(0, 12),
            ),
          ],
          border: Border.all(
            color: Colors.white.withOpacity(0.90),
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 62,
                  height: 62,
                  decoration: BoxDecoration(
                    color: item.color.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    item.icon,
                    color: _strongColor(item.color),
                    size: 30,
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.customerName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.treatment,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _paymentChip(item.paymentStatus),
              ],
            ),
            const SizedBox(height: 14),
            _infoRow(
              icon: Icons.calendar_month_rounded,
              title: 'Date',
              value: item.date,
            ),
            const SizedBox(height: 10),
            _infoRow(
              icon: Icons.person_rounded,
              title: 'Stylist',
              value: item.stylistName,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _smallInfoBox(
                    icon: Icons.payments_rounded,
                    title: 'Price',
                    value: DummyData.formatRupiah(item.price),
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _smallInfoBox(
                    icon: Icons.verified_rounded,
                    title: 'Payment',
                    value: item.paymentStatus,
                    color: AppColors.success,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                item.note,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.textGrey,
                  fontSize: 11,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _actionButton(
                    title: 'Detail',
                    icon: Icons.visibility_rounded,
                    color: AppColors.primary,
                    onTap: () => _showHistoryDetail(item),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _actionButton(
                    title: 'Export',
                    icon: Icons.download_rounded,
                    color: AppColors.accent,
                    onTap: () => _showSnack('Export history'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentChip(String payment) {
    final color = payment == 'Paid' ? AppColors.success : AppColors.accent;

    return Container(
      constraints: const BoxConstraints(maxWidth: 82),
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.13),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        payment,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: _strongColor(color),
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 18,
          ),
          const SizedBox(width: 9),
          Text(
            '$title: ',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textGrey,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textDark,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _smallInfoBox({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withOpacity(0.13),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              icon,
              color: _strongColor(color),
              size: 18,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(19),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: color.withOpacity(0.11),
          borderRadius: BorderRadius.circular(19),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: _strongColor(color),
              size: 17,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: _strongColor(color),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CuteLineChart extends StatelessWidget {
  final List<_ChartPoint> data;
  final Color color;
  final bool showLabels;
  final double strokeWidth;

  const _CuteLineChart({
    required this.data,
    required this.color,
    this.showLabels = true,
    this.strokeWidth = 4,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CuteLineChartPainter(
        data: data,
        color: color,
        showLabels: showLabels,
        strokeWidth: strokeWidth,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _CuteLineChartPainter extends CustomPainter {
  final List<_ChartPoint> data;
  final Color color;
  final bool showLabels;
  final double strokeWidth;

  const _CuteLineChartPainter({
    required this.data,
    required this.color,
    required this.showLabels,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final maxValue = data.map((e) => e.value).reduce((a, b) => a > b ? a : b);
    final minValue = data.map((e) => e.value).reduce((a, b) => a < b ? a : b);

    final leftPadding = showLabels ? 10.0 : 4.0;
    final rightPadding = showLabels ? 10.0 : 4.0;
    final topPadding = 18.0;
    final bottomPadding = showLabels ? 28.0 : 10.0;

    final chartWidth = size.width - leftPadding - rightPadding;
    final chartHeight = size.height - topPadding - bottomPadding;

    final gridPaint = Paint()
      ..color = AppColors.textGrey.withOpacity(0.10)
      ..strokeWidth = 1;

    for (int i = 0; i < 4; i++) {
      final y = topPadding + (chartHeight / 3) * i;
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(size.width - rightPadding, y),
        gridPaint,
      );
    }

    final points = <Offset>[];

    for (int i = 0; i < data.length; i++) {
      final x = leftPadding + (chartWidth / (data.length - 1)) * i;
      final normalized = maxValue == minValue
          ? 0.5
          : (data[i].value - minValue) / (maxValue - minValue);
      final y = topPadding + chartHeight - (normalized * chartHeight);
      points.add(Offset(x, y));
    }

    final fillPath = Path()
      ..moveTo(points.first.dx, size.height - bottomPadding);

    for (final point in points) {
      fillPath.lineTo(point.dx, point.dy);
    }

    fillPath.lineTo(points.last.dx, size.height - bottomPadding);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          color.withOpacity(0.22),
          color.withOpacity(0.02),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawPath(fillPath, fillPaint);

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      final previous = points[i - 1];
      final current = points[i];

      final controlPoint1 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        previous.dy,
      );

      final controlPoint2 = Offset(
        previous.dx + (current.dx - previous.dx) / 2,
        current.dy,
      );

      linePath.cubicTo(
        controlPoint1.dx,
        controlPoint1.dy,
        controlPoint2.dx,
        controlPoint2.dy,
        current.dx,
        current.dy,
      );
    }

    final linePaint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(linePath, linePaint);

    final dotPaint = Paint()..color = color;
    final dotBorderPaint = Paint()..color = Colors.white;

    for (final point in points) {
      canvas.drawCircle(point, strokeWidth + 4, dotBorderPaint);
      canvas.drawCircle(point, strokeWidth + 1.5, dotPaint);
    }

    if (showLabels) {
      final textPainter = TextPainter(
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
      );

      for (int i = 0; i < data.length; i++) {
        textPainter.text = TextSpan(
          text: data[i].label,
          style: const TextStyle(
            color: AppColors.textGrey,
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        );

        textPainter.layout(maxWidth: 42);

        textPainter.paint(
          canvas,
          Offset(
            points[i].dx - textPainter.width / 2,
            size.height - 19,
          ),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CuteLineChartPainter oldDelegate) {
    return oldDelegate.data != data ||
        oldDelegate.color != color ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}

class _HeroChip extends StatelessWidget {
  final String title;

  const _HeroChip({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 9,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(
          color: Colors.white.withOpacity(0.18),
        ),
      ),
      child: Text(
        title,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _ChartPoint {
  final String label;
  final int value;

  const _ChartPoint({
    required this.label,
    required this.value,
  });
}

class _MiniChartData {
  final String title;
  final List<_ChartPoint> data;
  final Color color;

  const _MiniChartData({
    required this.title,
    required this.data,
    required this.color,
  });
}

class _HistoryStat {
  final IconData icon;
  final String title;
  final String value;
  final String subtitle;
  final Color color;

  const _HistoryStat({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
  });
}