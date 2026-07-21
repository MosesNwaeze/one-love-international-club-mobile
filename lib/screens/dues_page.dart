import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class DuesPage extends StatelessWidget {
  const DuesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _buildHeader(context),
          const SizedBox(height: 20),
          Text("Financial Desk", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87)),
          const SizedBox(height: 8),
          Text("Manage membership dues, welfare contributions, and lateness fees securely", style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4)),
          const SizedBox(height: 24),
          Text("CLUB OVERVIEW", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          Row(
            children: [
              _buildOverviewCard("N4.2M", "CLUB BALANCE", Colors.black87),
              const SizedBox(width: 8),
              _buildOverviewCard("N186,000", "OWED TO CLUB", const Color(0xFF8B2F2F)),
              const SizedBox(width: 8),
              _buildOverviewCard("N1.5M", "CLUB OWES", Colors.black87),
            ],
          ),
          const SizedBox(height: 24),
          Text("YOUR STANDING", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildStandingRow("You owe the club", "1 lateness fine outstanding", "N2,000", true),
          Divider(color: Colors.grey.shade200, height: 1),
          _buildStandingRow("The club owes you", "No pending payouts", "N0", false),
          const SizedBox(height: 24),
          Text("PAYABLE ITEMS", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildPayableItem(true, "Monthly dues (August pre-payment)", "Mandatory monthly club operational support subscription.", "N5,000"),
          const SizedBox(height: 12),
          _buildPayableItem(false, "Lateness fine (meeting of June 15)", "Generated automatically on check-in registration past the 15-minute grace period.", "N2,000"),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Image.asset('asset/red_one_love_logo.png', width: 40, height: 40),
        const Spacer(),
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.grey.shade300)),
          child: const Center(child: Icon(Icons.notifications_outlined, size: 18, color: Colors.black54)),
        ),
        const SizedBox(width: 10),
        GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
          },
          child: Container(
            width: 36, height: 36,
            decoration: const BoxDecoration(color: Colors.black87, shape: BoxShape.circle),
            child: Center(child: Text("NA", style: GoogleFonts.bitter(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700))),
          ),
        ),
      ],
    );
  }

  Widget _buildOverviewCard(String value, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: GoogleFonts.bitter(fontSize: 16, fontWeight: FontWeight.w800, color: color)),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.bitter(fontSize: 9, color: Colors.black45, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _buildStandingRow(String title, String subtitle, String amount, bool isOwed) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black87)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.bitter(fontSize: 12, color: Colors.black45)),
              ],
            ),
          ),
          Text(amount, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: isOwed ? const Color(0xFF8B2F2F) : Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildPayableItem(bool checked, String title, String desc, String amount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: checked ? const Color(0xFFFDF0F0) : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: checked ? const Color(0xFFD4A0A0) : Colors.grey.shade200, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22, height: 22,
            margin: const EdgeInsets.only(top: 2, right: 12),
            decoration: BoxDecoration(
              color: checked ? const Color(0xFF8B2F2F) : Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: checked ? const Color(0xFF8B2F2F) : Colors.grey.shade400),
            ),
            child: checked ? const Icon(Icons.check, size: 14, color: Colors.white) : null,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700, color: checked ? const Color(0xFF8B2F2F) : Colors.black87)),
                const SizedBox(height: 6),
                Text(desc, style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, height: 1.4)),
              ],
            ),
          ),
          Text(amount, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black87)),
        ],
      ),
    );
  }
}
