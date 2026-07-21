import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_page.dart';

class WelfarePage extends StatelessWidget {
  const WelfarePage({super.key});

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
          Text("Grants and Welfare", style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87)),
          const SizedBox(height: 8),
          Text("Mutual support & native land development", style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4)),
          const SizedBox(height: 24),
          _buildClearLedgerCard(),
          const SizedBox(height: 28),
          Text("COMMUNITY FUND", style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1)),
          const SizedBox(height: 12),
          _buildFundItem("Ogwashi-Uku borehole project", "N1.6M raised of N2M goal · Aim 9, Native Land Development"),
          const SizedBox(height: 16),
          _buildWelfareRequest(),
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

  Widget _buildClearLedgerCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          const Icon(Icons.favorite, size: 40, color: Color(0xFF8B2F2F)),
          const SizedBox(height: 16),
          Text(
            "Your welfare ledger is clear. If you require assistance, submit a private request to the Welfare Committee.",
            textAlign: TextAlign.center,
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 200,
            height: 40,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B2F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text("Submit a request", style: GoogleFonts.bitter(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFundItem(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: const Color(0xFFF5F0EB), borderRadius: BorderRadius.circular(8)),
            child: const Center(child: Text("\$", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.black54))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.black87)),
                const SizedBox(height: 4),
                Text(subtitle, style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, height: 1.4)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, size: 20, color: Colors.black38),
        ],
      ),
    );
  }

  Widget _buildWelfareRequest() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.campaign_outlined, size: 28, color: Color(0xFF8B2F2F)),
              const SizedBox(width: 12),
              Expanded(
                child: RichText(
                  text: TextSpan(
                    style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.4),
                    children: [
                      const TextSpan(text: "Mr. Solomon Idichie ", style: TextStyle(fontWeight: FontWeight.w700, color: Colors.black87)),
                      const TextSpan(text: "is seeking support of N500k, for hospital bill for his wife who was hospitalized."),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 38,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B2F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                elevation: 0,
              ),
              child: Text("Contribute", style: GoogleFonts.bitter(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
