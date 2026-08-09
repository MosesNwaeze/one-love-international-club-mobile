import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// System Admin – Control Panel screen.
/// Rebuilt 1:1 from the ONELOVE Figma "Admin - Home" design (393x852).
class SystemAdminPage extends StatefulWidget {
  const SystemAdminPage({super.key});

  @override
  State<SystemAdminPage> createState() => _SystemAdminPageState();
}

class _SystemAdminPageState extends State<SystemAdminPage> {
  int _currentIndex = 0;

  // Palette pulled directly from the design SVG.
  static const _bg = Color(0xFFF5F1EC);
  static const _ink = Color(0xFF141414);
  static const _crimson = Color(0xFFB01030);
  static const _orange = Color(0xFFD77D06);
  static const _gray = Color(0xFF5F6368);
  static const _cardBorder = Color(0xFFE7E1D9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(),
              const SizedBox(height: 20),
              _titleRow(),
              const SizedBox(height: 10),
              Text(
                'User provisioning, role assignment, system\nconfiguration, and security.',
                style: GoogleFonts.bitter(
                  fontSize: 14,
                  height: 1.4,
                  color: _gray,
                ),
              ),
              const SizedBox(height: 20),
              _statCards(),
              const SizedBox(height: 16),
              _actionCards(),
              const SizedBox(height: 24),
              _sectionHeader('PENDING APPLICATIONS'),
              const SizedBox(height: 12),
              _applicationCard('JO', 'John Okafor',
                  'Guarantor: Mr. Fidelis Dike ·', 'Applied 20 Jul'),
              const SizedBox(height: 10),
              _applicationCard('RE', 'Ruth Eze',
                  'Guarantor: Adaeze Falana ·', 'Applied 21 Jul'),
              const SizedBox(height: 24),
              _sectionHeader('EXECUTIVE ROLES'),
              const SizedBox(height: 12),
              _roleCard('Treasurer', 'Custody of funds', 'Held by Mr. Fidelis Dike'),
              const SizedBox(height: 10),
              _roleCard('Secretary', 'Records & minutes', 'Held by Adaeze Falana'),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _header() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          clipBehavior: Clip.antiAlias,
          child: Image.asset(
            'asset/red_one_love_logo.png',
            fit: BoxFit.contain,
            errorBuilder: (_, __, ___) => const SizedBox(),
          ),
        ),
        const Spacer(),
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              const Icon(Icons.notifications_none, size: 22, color: _ink),
              Positioned(
                top: 11,
                right: 12,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: _crimson,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          width: 42,
          height: 42,
          decoration: const BoxDecoration(color: _ink, shape: BoxShape.circle),
          alignment: Alignment.center,
          child: Text(
            'NA',
            style: GoogleFonts.bitter(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _titleRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Control Panel',
          style: GoogleFonts.bitter(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: _ink,
          ),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: _ink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: _orange,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                'SYSTEM ADMIN',
                style: GoogleFonts.bitter(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statCards() {
    return Row(
      children: [
        _statCard('94/100', 'MEMBERSHIP\nSEATS'),
        const SizedBox(width: 12),
        _statCard('3', 'PEDNING\nAPPLICATIONS'),
        const SizedBox(width: 12),
        _statCard('12', 'EXECUTIVE\nOFFICES'),
      ],
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        height: 84,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: _cardBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              value,
              style: GoogleFonts.bitter(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: _ink,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.bitter(
                fontSize: 9,
                height: 1.2,
                letterSpacing: 0.3,
                color: _gray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionCards() {
    return Row(
      children: [
        _actionCard(Icons.assignment_turned_in_outlined, 'Review Applications'),
        const SizedBox(width: 14),
        _actionCard(Icons.settings, 'Assign Role'),
      ],
    );
  }

  Widget _actionCard(IconData icon, String label) {
    return Expanded(
      child: Container(
        height: 108,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _cardBorder),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: Color(0xFFFBE3E7),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 20, color: _crimson),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: GoogleFonts.bitter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: _ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: GoogleFonts.bitter(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            letterSpacing: 1.2,
            color: _gray,
          ),
        ),
        Text(
          'SEE ALL',
          style: GoogleFonts.bitter(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: _crimson,
          ),
        ),
      ],
    );
  }

  Widget _applicationCard(
      String initials, String name, String line1, String line2) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _cardBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(color: _ink, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              initials,
              style: GoogleFonts.bitter(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: GoogleFonts.bitter(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '$line1\n$line2',
                  style: GoogleFonts.bitter(
                    fontSize: 11.5,
                    height: 1.3,
                    color: _gray,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFDF0E0),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'AWAITING REVIEW',
              style: GoogleFonts.bitter(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
                color: _orange,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _roleCard(String role, String desc, String heldBy) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _cardBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                role,
                style: GoogleFonts.bitter(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
              Text(
                desc,
                style: GoogleFonts.bitter(fontSize: 12, color: _gray),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            heldBy,
            style: GoogleFonts.bitter(fontSize: 11.5, color: _gray),
          ),
        ],
      ),
    );
  }

  Widget _bottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _cardBorder)),
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: _crimson,
          unselectedItemColor: _gray,
          selectedLabelStyle: GoogleFonts.bitter(
              fontSize: 11, fontWeight: FontWeight.w600),
          unselectedLabelStyle: GoogleFonts.bitter(fontSize: 11),
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.assignment_outlined), label: 'Overview'),
            BottomNavigationBarItem(
                icon: Icon(Icons.groups_outlined), label: 'Members'),
            BottomNavigationBarItem(
                icon: Icon(Icons.settings_outlined), label: 'Roles'),
          ],
        ),
      ),
    );
  }
}
