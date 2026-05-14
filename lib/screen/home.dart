import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:projectapp/constant/colours.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _hideBalance = false;

  static const Color _primary = btntxt;
  static const Color _primaryDark = Color(0xFF4a1f80);
  static const Color _bg = Color(0xFFF6F7FB);
  static const Color _green = Color(0xFF1FA971);
  static const Color _red = Color(0xFFE54848);

  final List<_AssetData> _assets = const [
    _AssetData(
      name: 'Gold',
      symbol: 'XAU',
      unit: 'g',
      balance: 1254.32,
      valueSGD: 142890.50,
      color: Color(0xFFD4A82A),
      icon: Icons.diamond_outlined,
    ),
    _AssetData(
      name: 'Silver',
      symbol: 'XAG',
      unit: 'g',
      balance: 8420.10,
      valueSGD: 9620.45,
      color: Color(0xFF9BA4B5),
      icon: Icons.workspace_premium_outlined,
    ),
    _AssetData(
      name: 'Platinum',
      symbol: 'XPT',
      unit: 'g',
      balance: 320.75,
      valueSGD: 18560.80,
      color: Color(0xFF6B8E9E),
      icon: Icons.shield_outlined,
    ),
    _AssetData(
      name: 'US Dollar',
      symbol: 'USD',
      unit: '\$',
      balance: 4520.00,
      valueSGD: 6105.00,
      color: Color(0xFF2E7D32),
      icon: Icons.attach_money_outlined,
    ),
    _AssetData(
      name: 'SG Dollar',
      symbol: 'SGD',
      unit: 'S\$',
      balance: 12480.55,
      valueSGD: 12480.55,
      color: Color(0xFFC62828),
      icon: Icons.payments_outlined,
    ),
  ];

  final List<_LivePrice> _prices = const [
    _LivePrice('Gold', 'XAU/SGD', 113.92, 0.84, true),
    _LivePrice('Silver', 'XAG/SGD', 1.14, -0.32, false),
    _LivePrice('Platinum', 'XPT/SGD', 57.86, 1.27, true),
    _LivePrice('USD', 'USD/SGD', 1.35, 0.04, true),
  ];

  final List<_SavingPlan> _plans = const [
    _SavingPlan(
      title: 'Gold Saver',
      assetSymbol: 'XAU',
      assetColor: Color(0xFFD4A82A),
      amount: '250 g',
      progress: 0.62,
      daysLeft: 23,
      durationLabel: '2 months',
    ),
    _SavingPlan(
      title: 'Silver Builder',
      assetSymbol: 'XAG',
      assetColor: Color(0xFF9BA4B5),
      amount: '1,500 g',
      progress: 0.34,
      daysLeft: 19,
      durationLabel: '1 month',
    ),
  ];

  final List<_Tx> _txns = const [
    _Tx(
      title: 'Bought Gold',
      subtitle: 'XAU • 12.50 g',
      amount: '-S\$ 1,424.00',
      icon: Icons.arrow_downward,
      iconBg: Color(0xFFFFF1D6),
      iconColor: Color(0xFFD4A82A),
      isIncoming: false,
      time: 'Today, 10:42',
    ),
    _Tx(
      title: 'Sold Silver',
      subtitle: 'XAG • 320.00 g',
      amount: '+S\$ 365.40',
      icon: Icons.arrow_upward,
      iconBg: Color(0xFFE8F5E9),
      iconColor: _HomeState._green,
      isIncoming: true,
      time: 'Yesterday',
    ),
    _Tx(
      title: 'Plan Top-up',
      subtitle: 'Gold Saver',
      amount: '-S\$ 200.00',
      icon: Icons.savings_outlined,
      iconBg: Color(0xFFEDE7F6),
      iconColor: _HomeState._primary,
      isIncoming: false,
      time: '12 May',
    ),
    _Tx(
      title: 'Exchange',
      subtitle: 'USD → SGD',
      amount: '+S\$ 540.00',
      icon: Icons.compare_arrows,
      iconBg: Color(0xFFE3F2FD),
      iconColor: Color(0xFF1565C0),
      isIncoming: true,
      time: '10 May',
    ),
  ];

  String _fmt(double v) {
    final s = v.toStringAsFixed(2);
    final parts = s.split('.');
    final intPart = parts[0].replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+$)'),
      (m) => '${m[1]},',
    );
    return '$intPart.${parts[1]}';
  }

  double get _totalSGD =>
      _assets.fold<double>(0, (sum, a) => sum + a.valueSGD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildPortfolioCard(),
              const SizedBox(height: 20),
              _buildQuickActions(),
              const SizedBox(height: 24),
              _buildNotificationBanner(),
              const SizedBox(height: 24),
              _sectionHeader('My Assets', 'See all'),
              const SizedBox(height: 12),
              _buildAssetsList(),
              const SizedBox(height: 24),
              _sectionHeader('Live Prices', 'Markets'),
              const SizedBox(height: 12),
              _buildLivePrices(),
              const SizedBox(height: 24),
              _sectionHeader('Saving Plans', 'New plan'),
              const SizedBox(height: 12),
              _buildSavingPlans(),
              const SizedBox(height: 24),
              _sectionHeader('Recent Transactions', 'View all'),
              const SizedBox(height: 8),
              _buildTransactions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: _primary.withValues(alpha: 0.12),
            child: Text(
              'J',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: _primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
                Text(
                  'Jimmy Silver',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          _iconButton(
            icon: Icons.search,
            onTap: () {},
          ),
          const SizedBox(width: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _iconButton(
                icon: Icons.notifications_none,
                onTap: () {},
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: _red,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _iconButton({required IconData icon, required VoidCallback onTap}) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          width: 42,
          height: 42,
          alignment: Alignment.center,
          child: Icon(icon, color: Colors.black87, size: 22),
        ),
      ),
    );
  }

  Widget _buildPortfolioCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [_primary, _primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: _primary.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Total Portfolio Value',
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => setState(() => _hideBalance = !_hideBalance),
                child: Icon(
                  _hideBalance
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'S\$ ',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              Text(
                _hideBalance ? '••••••' : _fmt(_totalSGD),
                style: GoogleFonts.poppins(
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.trending_up,
                        size: 14, color: Colors.white),
                    const SizedBox(width: 4),
                    Text(
                      '+ S\$ 1,240.50 (0.63%)',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Today',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                _portfolioStat('Assets', '${_assets.length}'),
                Container(
                  width: 1,
                  height: 22,
                  color: Colors.white24,
                ),
                _portfolioStat('Plans', '${_plans.length} active'),
                Container(
                  width: 1,
                  height: 22,
                  color: Colors.white24,
                ),
                _portfolioStat('P&L 30d', '+4.21%'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _portfolioStat(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 10.5,
              color: Colors.white60,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    const items = [
      _Action('Buy', Icons.add_circle_outline, _primary),
      _Action('Sell', Icons.remove_circle_outline, _red),
      _Action('Exchange', Icons.compare_arrows, Color(0xFF1565C0)),
      _Action('Save', Icons.savings_outlined, _green),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: items
            .map((a) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                        right: a == items.last ? 0 : 10),
                    child: _quickActionTile(a),
                  ),
                ))
            .toList(),
      ),
    );
  }

  Widget _quickActionTile(_Action a) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: a.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(a.icon, color: a.color, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                a.label,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFFFE082)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFFFC107).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.campaign_outlined,
                color: Color(0xFFE65100), size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Gold price alert',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'XAU is up 0.84% today. A good time to review your position.',
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    color: Colors.black54,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.black38),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title, String action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          InkWell(
            onTap: () {},
            child: Text(
              action,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: _primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAssetsList() {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _assets.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) => _assetCard(_assets[i]),
      ),
    );
  }

  Widget _assetCard(_AssetData a) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: a.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(a.icon, color: a.color, size: 18),
              ),
              const Spacer(),
              Text(
                a.symbol,
                style: GoogleFonts.poppins(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            a.name,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _hideBalance
                ? '••••'
                : (a.symbol == 'USD' || a.symbol == 'SGD'
                    ? '${a.unit} ${_fmt(a.balance)}'
                    : '${_fmt(a.balance)} ${a.unit}'),
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const Spacer(),
          Text(
            _hideBalance ? '≈ S\$ ••••' : '≈ S\$ ${_fmt(a.valueSGD)}',
            style: GoogleFonts.poppins(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: _primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLivePrices() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: List.generate(_prices.length, (i) {
          final p = _prices[i];
          return Column(
            children: [
              _livePriceRow(p),
              if (i != _prices.length - 1)
                const Divider(height: 1, indent: 16, endIndent: 16),
            ],
          );
        }),
      ),
    );
  }

  Widget _livePriceRow(_LivePrice p) {
    final up = p.isUp;
    final changeColor = up ? _green : _red;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              up ? Icons.trending_up : Icons.trending_down,
              color: changeColor,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.name,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  p.pair,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    color: Colors.black45,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 48,
            height: 22,
            child: CustomPaint(painter: _SparkPainter(color: changeColor)),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'S\$ ${_fmt(p.price)}',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${up ? '+' : ''}${p.changePct.toStringAsFixed(2)}%',
                style: GoogleFonts.poppins(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                  color: changeColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSavingPlans() {
    return SizedBox(
      height: 170,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _plans.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          if (i == _plans.length) return _newPlanCard();
          return _planCard(_plans[i]);
        },
      ),
    );
  }

  Widget _planCard(_SavingPlan p) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: p.assetColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Text(
                    p.assetSymbol,
                    style: GoogleFonts.poppins(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: p.assetColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  p.title,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'Target',
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: Colors.black45,
            ),
          ),
          Text(
            p.amount,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: p.progress,
              minHeight: 7,
              backgroundColor: const Color(0xFFEDE7F6),
              valueColor: const AlwaysStoppedAnimation<Color>(_primary),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${(p.progress * 100).toStringAsFixed(0)}% saved',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: _primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${p.daysLeft}d • ${p.durationLabel}',
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _newPlanCard() {
    return Container(
      width: 160,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: _primary.withValues(alpha: 0.4),
            style: BorderStyle.solid,
            width: 1.4),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _primary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: _primary, size: 22),
            ),
            const SizedBox(height: 10),
            Text(
              'Create plan',
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: _primary,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              '1-12 months',
              style: GoogleFonts.poppins(
                fontSize: 10.5,
                color: Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactions() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: List.generate(_txns.length, (i) {
          final t = _txns[i];
          return Column(
            children: [
              _txRow(t),
              if (i != _txns.length - 1)
                const Divider(height: 1, indent: 64, endIndent: 16),
            ],
          );
        }),
      ),
    );
  }

  Widget _txRow(_Tx t) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: t.iconBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(t.icon, color: t.iconColor, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.title,
                  style: GoogleFonts.poppins(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  t.subtitle,
                  style: GoogleFonts.poppins(
                    fontSize: 11.5,
                    color: Colors.black45,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                t.amount,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: t.isIncoming ? _green : Colors.black87,
                ),
              ),
              Text(
                t.time,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AssetData {
  final String name;
  final String symbol;
  final String unit;
  final double balance;
  final double valueSGD;
  final Color color;
  final IconData icon;
  const _AssetData({
    required this.name,
    required this.symbol,
    required this.unit,
    required this.balance,
    required this.valueSGD,
    required this.color,
    required this.icon,
  });
}

class _LivePrice {
  final String name;
  final String pair;
  final double price;
  final double changePct;
  final bool isUp;
  const _LivePrice(this.name, this.pair, this.price, this.changePct, this.isUp);
}

class _SavingPlan {
  final String title;
  final String assetSymbol;
  final Color assetColor;
  final String amount;
  final double progress;
  final int daysLeft;
  final String durationLabel;
  const _SavingPlan({
    required this.title,
    required this.assetSymbol,
    required this.assetColor,
    required this.amount,
    required this.progress,
    required this.daysLeft,
    required this.durationLabel,
  });
}

class _Tx {
  final String title;
  final String subtitle;
  final String amount;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final bool isIncoming;
  final String time;
  const _Tx({
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.isIncoming,
    required this.time,
  });
}

class _Action {
  final String label;
  final IconData icon;
  final Color color;
  const _Action(this.label, this.icon, this.color);
}

class _SparkPainter extends CustomPainter {
  final Color color;
  _SparkPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final pts = [
      Offset(0, size.height * 0.6),
      Offset(size.width * 0.2, size.height * 0.75),
      Offset(size.width * 0.4, size.height * 0.45),
      Offset(size.width * 0.55, size.height * 0.55),
      Offset(size.width * 0.75, size.height * 0.25),
      Offset(size.width, size.height * 0.15),
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _SparkPainter oldDelegate) =>
      oldDelegate.color != color;
}
