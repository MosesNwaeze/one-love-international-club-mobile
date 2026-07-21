import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dues_page.dart';
import 'attendance_page.dart';
import 'welfare_page.dart';
import 'directory_page.dart';
import 'profile_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}


class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  bool _showProfile = false;

  void _openProfile() {
    setState(() {
      _showProfile = true;
    });
  }

  void _closeProfile() {
    setState(() {
      _showProfile = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeContent(onProfileTap: _openProfile),
      const DuesPage(),
      const AttendancePage(),
      const WelfarePage(),
      const DirectoryPage(),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: _showProfile
            ? ProfilePage(onBack: _closeProfile)
            : pages[_currentIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() {
            _currentIndex = i;
            _showProfile = false;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedFontSize: 10,
        unselectedFontSize: 10,
        selectedLabelStyle: GoogleFonts.bitter(fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.bitter(fontWeight: FontWeight.w600),
        selectedItemColor: const Color(0xFF8B2F2F),
        unselectedItemColor: Colors.black45,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_outlined), activeIcon: Icon(Icons.account_balance_wallet), label: "Dues"),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), activeIcon: Icon(Icons.calendar_today), label: "Attendance"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), activeIcon: Icon(Icons.favorite), label: "Welfare"),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), activeIcon: Icon(Icons.dashboard), label: "Directory"),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  final VoidCallback onProfileTap;

  const HomeContent({super.key, required this.onProfileTap});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(context),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Text(
                  "Welcome back, Nonso.",
                  style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87),
                ),
                const SizedBox(height: 4),
                Text(
                  "SAT, 18 JUL 2026",
                  style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, letterSpacing: 1),
                ),
                const SizedBox(height: 20),
                _buildStatGrid(),
                const SizedBox(height: 20),
                _buildPendingDues(),
                const SizedBox(height: 24),
                _buildCalendarSection(),
                const SizedBox(height: 24),
                _buildQuickLinks(),
                const SizedBox(height: 24),
                _buildRecentActivity(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showProfileMenu(BuildContext context) {
    final scaffoldContext = context;

    late OverlayEntry overlayEntry;
    overlayEntry = OverlayEntry(
      builder: (context) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onTap: () => overlayEntry.remove(),
              behavior: HitTestBehavior.translucent,
            ),

          ),
          Positioned(
            right: 20,
            top: MediaQuery.of(scaffoldContext).padding.top + 101,
            child: Material(
              color: Colors.transparent,
              child: Container(
                width: 260,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            decoration: const BoxDecoration(color: Color(0xFF8B2F2F), shape: BoxShape.circle),
                            child: Center(
                              child: Text("NA", style: GoogleFonts.bitter(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w700)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Nonso Aginwa", style: GoogleFonts.bitter(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
                                const SizedBox(height: 2),
                                Text("System Admin - Lagos", style: GoogleFonts.bitter(fontSize: 12, color: Colors.black54)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(height: 1),
                    _buildPopupMenuItem(
                      icon: Icons.person_outline,
                      label: "Profile",
                      onTap: () {
                        overlayEntry.remove();
                        onProfileTap();
                      },
                    ),
                    _buildPopupMenuItem(
                      icon: Icons.swap_horiz,
                      label: "Switch to Admin mode",
                      labelColor: const Color(0xFF8B2F2F),
                      onTap: () => overlayEntry.remove(),
                    ),
                    _buildPopupMenuItem(
                      icon: Icons.settings_outlined,
                      label: "Settings",
                      onTap: () => overlayEntry.remove(),
                    ),
                    _buildPopupMenuItem(
                      icon: Icons.logout,
                      label: "Log out",
                      labelColor: const Color(0xFF8B2F2F),
                      onTap: () {
                        overlayEntry.remove();
                        Navigator.pushReplacement(
                          scaffoldContext,
                          MaterialPageRoute(builder: (_) => const LoginPage()),
                        );
                      },
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );

    Overlay.of(context).insert(overlayEntry);
  }

  Widget _buildPopupMenuItem({
    required IconData icon,
    required String label,
    Color? labelColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, size: 20, color: labelColor ?? Colors.black54),
            const SizedBox(width: 12),
            Text(
              label,
              style: GoogleFonts.bitter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: labelColor ?? Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Image.asset('asset/red_one_love_logo.png', width: 40, height: 40),
          const Spacer(),
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
            child: const Center(child: Icon(Icons.notifications_outlined, size: 18, color: Colors.black54)),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () => _showProfileMenu(context),
            child: Container(
              width: 36,
              height: 36,
              decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
              child: Center(
                child: Text("NA", style: GoogleFonts.bitter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatGrid() {
    return Column(
      children: [
        Row(
          children: [
            _buildStatCard("14", "MEETINGS", Colors.black87),
            const SizedBox(width: 12),
            _buildStatCard("N85,000", "DONATIONS", const Color(0xFF8B2F2F)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildStatCard("N40,000", "GRANTS", Colors.black87),
            const SizedBox(width: 12),
            _buildStatCard("1", "OPEN PENALTY", const Color(0xFF8B2F2F)),
          ],
        ),
      ],
    );
  }

  Widget _buildStatCard(String value, String label, Color valueColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: GoogleFonts.bitter(fontSize: 18, fontWeight: FontWeight.w800, color: valueColor)),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.bitter(fontSize: 10, color: Colors.black45, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildPendingDues() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0F0),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFD4A0A0), width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("PENDING DUES", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1)),
                const SizedBox(height: 6),
                Text("N15,000", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: const Color(0xFF8B2F2F))),
                const SizedBox(height: 4),
                Text("Includes N10,000 penalty, Due 31 Jul 2026", style: GoogleFonts.bitter(fontSize: 11, color: Colors.black54)),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF8B2F2F), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)), elevation: 0),
            child: Text("Pay Now", style: GoogleFonts.bitter(fontSize: 12, fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("NEXT ON YOUR CALENDAR", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: const Color(0xFF2C2C2C), borderRadius: BorderRadius.circular(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("UPCOMING EVENT", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFFD4796A), letterSpacing: 1)),
              const SizedBox(height: 8),
              Text("Quarterly General Meeting", style: GoogleFonts.bitter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
              const SizedBox(height: 6),
              Text("24 Jul 2026  ·  10 : 00 - 11 : 30  ·  Main Hall", style: GoogleFonts.bitter(fontSize: 12, color: Colors.white60)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(color: const Color(0xFF8B2F2F), borderRadius: BorderRadius.circular(4)),
                child: Text("In 6 days", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildQuickLinks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("QUICK LINKS", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
            Text("SEE ALL", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _buildQuickLinkCard("Knowledge Hub"),
            const SizedBox(width: 12),
            _buildQuickLinkCard("Business Connections"),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickLinkCard(String title) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Text(title, style: GoogleFonts.bitter(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87)),
      ),
    );
  }

  Widget _buildRecentActivity() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("RECENT ACTIVITY", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
            Text("SEE ALL", style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 12),
        _buildActivityItem("Attended Quarterly General Meeting", "12 Jul 26", "MEETING", false),
        _buildActivityItem("Donation - Renovation Fund", "28 Jun 26", "N50,000", false),
        _buildActivityItem("Penalty - Unregistered guest", "21 Jun 26", "N10,000", true),
        _buildActivityItem("Attended Business Mixer", "03 Jun 26", "MEETING", false),
      ],
    );
  }

  Widget _buildActivityItem(String title, String date, String tag, bool isPenalty) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE8E8E8), width: 0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.black87)),
                const SizedBox(height: 4),
                Text(date, style: GoogleFonts.bitter(fontSize: 12, color: Colors.black45)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: isPenalty ? const Color(0xFFFDF0F0) : const Color(0xFFF5F5F5),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              tag,
              style: GoogleFonts.bitter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isPenalty ? const Color(0xFF8B2F2F) : Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
