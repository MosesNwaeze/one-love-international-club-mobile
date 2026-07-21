import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class AttendancePage extends StatelessWidget {
  const AttendancePage({super.key});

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
          Text("Attendance Ledger", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87)),
          const SizedBox(height: 8),
          Text("Late arrival attracts a fixed fine of N2,000 per occurrence, deducted.", style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4)),
          const SizedBox(height: 20),
          Row(
            children: [
              _buildStatCard("18", "TOTAL MEETINGS", Colors.black87),
              const SizedBox(width: 8),
              _buildStatCard("3", "TIMES LATE", const Color(0xFF8B2F2F)),
              const SizedBox(width: 8),
              _buildStatCard("N2,000", "FINES OWED", Colors.black87),
            ],
          ),
          const SizedBox(height: 24),
          _buildTabs(),
          const SizedBox(height: 16),
          _buildMeetingItem("12 Jul 26 · 10:00 AM", "General Assembly Meeting", "ON TIME", null, null),
          const SizedBox(height: 12),
          _buildMeetingItem("12 Jul 26 · 10:00 AM", "General Assembly Meeting", "ON TIME", "N2,000 unpaid", null),
          const SizedBox(height: 12),
          _buildMeetingItem("12 Jul 26 · 10:00 AM", "Condolence Visit Meeting", "ON TIME", null, null),
          const SizedBox(height: 12),
          _buildMeetingItem("12 Jul 26 · 10:00 AM", "General Assembly Meeting", "ON TIME", "N2,000 paid", true),
          const SizedBox(height: 12),
          _buildMeetingItem("12 Jul 26 · 10:00 AM", "General Assembly Meeting", "ON TIME", "N2,000 paid", true),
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

  Widget _buildStatCard(String value, String label, Color color) {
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

  Widget _buildTabs() {
    return Row(
      children: [
        _buildTab("HISTORY", "[18]", true),
        _buildTab("UPCOMING", "[4]", false),
        _buildTab("CANCELLED", "[2]", false),
      ],
    );
  }

  Widget _buildTab(String label, String count, bool active) {
    return Expanded(
      child: Column(
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.bitter(fontSize: 12, fontWeight: FontWeight.w700, color: active ? Colors.black87 : Colors.black45),
              children: [
                TextSpan(text: "$label "),
                TextSpan(text: count, style: TextStyle(color: active ? Colors.black87 : Colors.black38)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            color: active ? const Color(0xFF8B2F2F) : Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingItem(String date, String title, String status, String? fine, bool? paid) {
    final hasRedBorder = fine != null && paid == null;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: hasRedBorder ? Border(left: BorderSide(color: const Color(0xFFC62828), width: 3)) : null,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(date, style: GoogleFonts.bitter(fontSize: 10, color: Colors.black45)),
                const SizedBox(height: 4),
                Text(title, style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.black87)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(status, style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w600, color: const Color(0xFF4CAF50))),
                    if (fine != null) ...[
                      const SizedBox(width: 8),
                      Text(fine, style: GoogleFonts.bitter(fontSize: 11, color: paid == true ? const Color(0xFF4CAF50) : const Color(0xFF8B2F2F))),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Text("View minutes", style: GoogleFonts.bitter(fontSize: 11, color: Colors.black54, decoration: TextDecoration.underline)),
        ],
      ),
    );
  }
}
