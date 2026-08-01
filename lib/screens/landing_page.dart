import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: const Color(0xFFF5F0EB),
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F0EB),
        body: Column(
          children: [
            _buildHeader(context),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildHeroSection(context),
                    _buildQuoteAndStatsSection(),
                    _buildConstitutionalAlignment(),
                    _buildMemberJourney(),
                    _buildWeAreActive(),
                    _buildCelebrateSuccess(),
                    _buildCTASection(context),
                    _buildFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Container(
      color: const Color(0xFFF5F0EB),
      padding: EdgeInsets.fromLTRB(20, topPadding + 8, 20, 14),
      child: Row(
        children: [
          _buildLogoAsset(40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "One Love Int'l",
                  style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black87),
                ),
                Text(
                  "CLUB",
                  style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54, letterSpacing: 2),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.menu, size: 22),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildLogoAsset(double size) {
    return ClipOval(
      child: Image.asset('asset/red_one_love_logo.png', width: size, height: size, fit: BoxFit.cover),
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white24),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              "6-Star Regions · 12 Chapters",
              style: GoogleFonts.bitter(fontSize: 11, color: Colors.white70),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            "Community,\nbusiness,",
            style: GoogleFonts.bitter(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.white, height: 1.1),
          ),
          const SizedBox(height: 2),
          Text(
            "bound by one love.",
            style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w400, fontStyle: FontStyle.italic, color: Colors.white, height: 1.2),
          ),
          const SizedBox(height: 16),
          Text(
            "The digital home of our physical values: unity, professional excellence, and mutual welfare — carried through a searchable business network, seminar archive, and transparent welfare pipeline.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.white70, height: 1.6),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B2F2F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text("Apply to join", style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text(
              "See how it works",
              style: GoogleFonts.bitter(fontSize: 13, color: Colors.white, decoration: TextDecoration.underline, decorationColor: Colors.white),
            ),
          ),
          const SizedBox(height: 24),
          Center(child: _buildWhiteLogo(80)),
          const SizedBox(height: 24),
          Container(height: 1, color: Colors.white24),
          const SizedBox(height: 12),
          _buildCitiesMarquee(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildWhiteLogo(double size) {
    return SizedBox(
      width: size,
      height: size,
      child: Image.asset('asset/onelove_logo.png', width: size, height: size, color: Colors.white, colorBlendMode: BlendMode.srcIn, fit: BoxFit.contain),
    );
  }

  Widget _buildCitiesMarquee() {
    final cities = ["Lagos", "Port Harcourt", "Kano", "Enugu", "Abuja", "Asaba", "Anambra", "Ebonyi"];
    return SizedBox(
      height: 28,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: cities.length,
        separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Center(child: Container(width: 16, height: 2, color: const Color(0xFF8B2F2F))),
        ),
        itemBuilder: (context, index) {
          return Center(
            child: Text(cities[index], style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w600, color: const Color(0xFF3A3A3A))),
          );
        },
      ),
    );
  }

  Widget _buildQuoteAndStatsSection() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F0EB),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(left: BorderSide(color: const Color(0xFF8B2F2F), width: 3)),
            ),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.bitter(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87, height: 1.6),
                children: [
                  const TextSpan(text: "We exist to bind "),
                  TextSpan(text: "community unity", style: TextStyle(color: const Color(0xFF8B2F2F))),
                  const TextSpan(text: ", "),
                  TextSpan(text: "business prosperity", style: TextStyle(color: const Color(0xFF8B2F2F))),
                  const TextSpan(text: ", and "),
                  TextSpan(text: "mutual welfare", style: TextStyle(color: const Color(0xFF8B2F2F))),
                  const TextSpan(text: " into one operational hub — not a registry of names, but a place where members are known, backed, and celebrated."),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "— One Love Int'l Club, Constitution Preamble",
            style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, fontStyle: FontStyle.italic),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(child: _buildStatItem("248", "ACTIVE MEMBERS")),
              Expanded(child: _buildStatItem("12", "CHAPTERS")),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _buildStatItem("N1.6M", "WELFARE RAISED")),
              Expanded(child: _buildStatItem("60", "CONNECTIONS MADE")),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: GoogleFonts.bitter(fontSize: 28, fontWeight: FontWeight.w800, color: Colors.black87),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1),
        ),
      ],
    );
  }

  Widget _buildConstitutionalAlignment() {
    final aims = [
      {"num": "01", "title": "Love & Unity", "desc": "Transparent communication and direct member support channels in every chapter."},
      {"num": "02", "title": "Business Exchange", "desc": "A dynamic, searchable professional skills and business directory that spans chapters, not just silos."},
      {"num": "03", "title": "Shared Values", "desc": "A living, enforceable code of conduct, visible to every member from their first day in the portal."},
      {"num": "04", "title": "Welfare Support", "desc": "Direct welfare request tracking, routed straight to the Welfare Committee."},
      {"num": "05", "title": "Peer-Led Seminars", "desc": "A dedicated knowledge hub distributing member expertise, templates, and recordings."},
      {"num": "06", "title": "Native Land Development", "desc": "Transparent contribution tracking, directed into infrastructure projects at home."},
      {"num": "07", "title": "Celebrate Success", "desc": "A living spotlight board that surfaces member milestones the moment they happen."},
    ];

    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "CONSTITUTIONAL ALIGNMENT",
            style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            "Ten founding aims. One operational hub.",
            style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            "Every feature in the portal traces back to a specific aim in the club constitution.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.white54, height: 1.5),
          ),
          const SizedBox(height: 24),
          ...aims.map((aim) => _buildAimItem(aim["num"]!, aim["title"]!, aim["desc"]!)),
        ],
      ),
    );
  }

  Widget _buildAimItem(String num, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(num, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white70)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.bitter(fontSize: 12, color: Colors.white54, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberJourney() {
    final steps = [
      {"num": "01", "title": "Discovery & Verification", "desc": "Enter the registration code issued by your Exco. The portal verifies your identity against the master executive registry."},
      {"num": "02", "title": "Professional Profiling", "desc": "Add your business details, location, and industry expertise to the searchable directory (optional)."},
      {"num": "03", "title": "Activation & Welcome", "desc": "Receive a unique membership ID and immediate access to the club's code of conduct."},
    ];

    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "MEMBER JOURNEY",
            style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            "From registration code to full standing, in three steps.",
            style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            "Every new member follows the same verified, structured path to full membership.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.white54, height: 1.5),
          ),
          const SizedBox(height: 24),
          ...steps.map((step) => _buildJourneyStep(step["num"]!, step["title"]!, step["desc"]!)),
        ],
      ),
    );
  }

  Widget _buildJourneyStep(String num, String title, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(num, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white70)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: GoogleFonts.bitter(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 4),
                Text(desc, style: GoogleFonts.bitter(fontSize: 12, color: Colors.white54, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeAreActive() {
    final members = [
      {"initials": "NA", "name": "Chief Nnena Aginwa", "role": "Legal Consultant", "chapter": "Lagos Chapter", "color": const Color(0xFF8B2F2F)},
      {"initials": "MO", "name": "Mrs. Amara Okafor", "role": "Logistics Expert", "chapter": "Port Harcourt Chapter", "color": const Color(0xFFC68A28)},
      {"initials": "DE", "name": "Engr. David Eze", "role": "Contracts & Procurement", "chapter": "Enugu Chapter", "color": const Color(0xFF4A6FA5)},
      {"initials": "TP", "name": "Chief T. Peterson", "role": "Corporate Strategy", "chapter": "Lagos Chapter", "color": const Color(0xFF6B8E6B)},
    ];

    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "WE ARE ACTIVE",
            style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            "Find trusted members across every chapter.",
            style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Text(
            "Filter by role, skill, or chapter and connect directly.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: members.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final m = members[index];
                return _buildMemberCard(m["initials"] as String, m["name"] as String, m["role"] as String, m["chapter"] as String, m["color"] as Color);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberCard(String initials, String name, String role, String chapter, Color color) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Center(
              child: Text(initials, style: GoogleFonts.bitter(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 8),
          Text(name, style: GoogleFonts.bitter(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.black87), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text(role, style: GoogleFonts.bitter(fontSize: 10, color: Colors.black45), maxLines: 1, overflow: TextOverflow.ellipsis),
          const Spacer(),
          Text(chapter, style: GoogleFonts.bitter(fontSize: 9, color: Colors.black38)),
        ],
      ),
    );
  }

  Widget _buildCelebrateSuccess() {
    final milestones = [
      {"type": "BUSINESS EXCHANGE", "title": "First cross-chapter export deal closed", "desc": "A Lagos customs broker connects with a Kano logistics firm.", "color": const Color(0xFF4CAF50)},
      {"type": "NATIVE LAND", "title": "Borehole project reaches 80% funding", "desc": "The community fund raises N1.6M for Igbo-Etiti village water access.", "color": const Color(0xFF4A6FA5)},
      {"type": "WELFARE", "title": "Three new mentees paired this month", "desc": "Senior members continue sharing strategic expertise with rising entrepreneurs.", "color": const Color(0xFF8B2F2F)},
      {"type": "SEMINAR", "title": "Compliance workshop resources now live", "desc": "Slides and recordings from June's session are ready for review.", "color": const Color(0xFFC68A28)},
      {"type": "ATTENDANCE", "title": "Asaba chapter hits 90% attendance streak", "desc": "The chapter is now FOUR with over six months' flawless attendance.", "color": const Color(0xFF6B8E6B)},
    ];

    return Container(
      width: double.infinity,
      color: const Color(0xFFFAFAFA),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "CELEBRATE SUCCESS",
            style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF8B2F2F), letterSpacing: 1.5),
          ),
          const SizedBox(height: 12),
          Text(
            "Milestones, pinned where every member can see them.",
            style: GoogleFonts.bitter(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Text(
            "Wins are surfaced automatically to every member's home feed.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.black54, height: 1.5),
          ),
          const SizedBox(height: 24),
          ...milestones.map((m) => _buildMilestoneItem(m["type"] as String, m["title"] as String, m["desc"] as String, m["color"] as Color)),
        ],
      ),
    );
  }

  Widget _buildMilestoneItem(String type, String title, String desc, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
            child: Text(type, style: GoogleFonts.bitter(fontSize: 9, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.5)),
          ),
          const SizedBox(height: 8),
          Text(title, style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(desc, style: GoogleFonts.bitter(fontSize: 12, color: Colors.black45, height: 1.4)),
        ],
      ),
    );
  }

  Widget _buildCTASection(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF8B2F2F),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Ready to bring your chapter online?",
            style: GoogleFonts.bitter(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            "Apply with your local chapter's registration code or reach out to your Exco for access credentials.",
            style: GoogleFonts.bitter(fontSize: 13, color: Colors.white70, height: 1.5),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const LoginPage()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF8B2F2F),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              child: Text("Apply to join", style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text("Contact Exco", style: GoogleFonts.bitter(fontSize: 13, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      color: Colors.black,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildWhiteLogo(32),
              const SizedBox(width: 10),
              Text("One Love Int'l", style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            "A digital ecosystem for community unity, business prosperity, and mutual welfare for every chapter, everywhere.",
            style: GoogleFonts.bitter(fontSize: 11, color: Colors.white54, height: 1.5),
          ),
          const SizedBox(height: 16),
          Center(
            child: GestureDetector(
              onTap: () {},
              child: Text(
                "Member Sign In",
                style: GoogleFonts.bitter(fontSize: 12, color: Colors.white, decoration: TextDecoration.underline, decorationColor: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Center(
            child: Text("© 2026 ONE LOVE INT'L CLUB", style: GoogleFonts.bitter(fontSize: 10, color: Colors.white38)),
          ),
        ],
      ),
    );
  }
}
