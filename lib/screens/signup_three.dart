import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_love/models/signup_data.dart';
import 'package:one_love/utils/validators.dart';
import 'signup_four.dart';

class SignupThreePage extends StatefulWidget {
  const SignupThreePage({super.key, this.data});

  final SignupData? data;

  @override
  State<SignupThreePage> createState() => _SignupThreePageState();
}

class _SignupThreePageState extends State<SignupThreePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _letterController;
  bool _confirmOccasion = true;
  bool _undertakeConstitution = false;

  @override
  void initState() {
    super.initState();
    _letterController = TextEditingController(text: widget.data?.letterOfUndertaking ?? '');
  }

  @override
  void dispose() {
    _letterController.dispose();
    super.dispose();
  }

  void _continue() {
    final letterValid = _formKey.currentState!.validate();
    if (!letterValid) return;
    if (!_undertakeConstitution) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You must undertake to abide by the Constitution to continue.')),
      );
      return;
    }
    final data = widget.data ?? SignupData();
    data.letterOfUndertaking = _letterController.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SignupFourPage(data: data)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                _buildBackButton(),
                const SizedBox(height: 16),
                _buildStepIndicator(3, "MOTIVATION & UNDERTAKING"),
              const SizedBox(height: 8),
              _buildProgressBar(3),
              const SizedBox(height: 24),
              Text(
                "Your letter of application",
                style: GoogleFonts.bitter(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Tell the General Assembly why you'd like to join and confirm your undertaking.",
                style: GoogleFonts.bitter(
                  fontSize: 13,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              _buildLabel("LETTER OF APPLICATION"),
              const SizedBox(height: 6),
              TextFormField(
                controller: _letterController,
                maxLines: 4,
                validator: Validators.letter,
                style: GoogleFonts.bitter(fontSize: 13),
                decoration: InputDecoration(
                  hintText: "Why do you want to join One Love Int'l Club,\nWhat will you bring to the club?",
                  hintStyle: GoogleFonts.bitter(color: Colors.black26, fontSize: 13),
                  filled: true,
                  fillColor: Colors.white,
                  errorStyle: GoogleFonts.bitter(fontSize: 10, color: const Color(0xFFC62828)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFF8B2F2F), width: 1.5),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFC62828)),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(color: Color(0xFFC62828), width: 1.5),
                  ),
                  contentPadding: const EdgeInsets.all(14),
                ),
              ),
              const SizedBox(height: 24),
              _buildCheckbox(
                value: _confirmOccasion,
                onChanged: (val) => setState(() => _confirmOccasion = val ?? false),
                text: "I confirm I am not joining in anticipation of a personal occasion - such as a wedding, house opening, or birthday - as my reason for membership.",
              ),
              const SizedBox(height: 16),
              _buildCheckbox(
                value: _undertakeConstitution,
                onChanged: (val) => setState(() => _undertakeConstitution = val ?? false),
                text: "I undertake to abide by the Constitution, rules, and regulations of One Love Int'l Noble Club if accepted.",
              ),
              const SizedBox(height: 32),
              _buildContinueButton(),
              const SizedBox(height: 32),
            ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: const Center(
          child: Icon(Icons.arrow_back, size: 18, color: Colors.black54),
        ),
      ),
    );
  }

  Widget _buildStepIndicator(int step, String label) {
    return Text(
      "STEP $step of 5  ·  $label",
      style: GoogleFonts.bitter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: const Color(0xFF8B2F2F),
        letterSpacing: 1,
      ),
    );
  }

  Widget _buildProgressBar(int currentStep) {
    return Row(
      children: List.generate(5, (index) {
        return Expanded(
          child: Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: index < currentStep ? const Color(0xFF8B2F2F) : Colors.grey.shade300,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
    );
  }

  Widget _buildCheckbox({
    required bool value,
    required ValueChanged<bool?> onChanged,
    required String text,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF8B2F2F),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.bitter(fontSize: 13, color: Colors.black87, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContinueButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: _continue,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF8B2F2F),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Text(
          "Continue",
          style: GoogleFonts.bitter(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
