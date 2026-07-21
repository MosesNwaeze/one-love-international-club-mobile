import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class DirectoryPage extends StatelessWidget {
  const DirectoryPage({super.key});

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
          Text("Directory", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87)),
          const SizedBox(height: 8),
          Text("Tap into vital resources, build business connections, and review our community rules.", style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4)),
          const SizedBox(height: 24),
          Text("CONNECT & GROW", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildDirectoryCard(
            title: "Business Connections",
            badge: "NETWORK",
            badgeColor: const Color(0xFFE8F5E9),
            badgeTextColor: const Color(0xFF2E7D32),
            description: "The member business directory, introductions requests, and etiquette for referrals within the club.",
            footer: "318 listed members",
          ),
          const SizedBox(height: 12),
          _buildDirectoryCard(
            title: "Events & Reservations",
            badge: "OPEN",
            badgeColor: const Color(0xFFE8F5E9),
            badgeTextColor: const Color(0xFF2E7D32),
            description: "Upcoming club events, private dining bookings, and guest reservation requests.",
            footer: "5 upcoming events",
          ),
          const SizedBox(height: 28),
          Text("RULES & AGREEMENT", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildDirectoryCard(
            title: "Rules & Obligations",
            badge: "POLICY",
            badgeColor: const Color(0xFFFFF3E0),
            badgeTextColor: const Color(0xFFE65100),
            description: "Code of conduct, dress code, guest policy, and how conduct matters are reviewed.",
            footer: "Last updated 01 Jul 26",
          ),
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

  Widget _buildDirectoryCard({
    required String title,
    required String badge,
    required Color badgeColor,
    required Color badgeTextColor,
    required String description,
    required String footer,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: GoogleFonts.bitter(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black87)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: badgeColor, borderRadius: BorderRadius.circular(4)),
                child: Text(badge, style: GoogleFonts.bitter(fontSize: 9, fontWeight: FontWeight.w700, color: badgeTextColor, letterSpacing: 0.5)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(description, style: GoogleFonts.bitter(fontSize: 12, color: Colors.black45, height: 1.4)),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(footer, style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45)),
              const Icon(Icons.chevron_right, size: 18, color: Colors.black38),
            ],
          ),
        ],
      ),
    );
  }
}
