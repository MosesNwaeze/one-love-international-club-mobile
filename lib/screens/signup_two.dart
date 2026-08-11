import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:one_love/models/signup_data.dart';
import 'package:one_love/utils/validators.dart';
import 'signup_three.dart';

class SignupTwoPage extends StatefulWidget {
  const SignupTwoPage({super.key, this.data});

  final SignupData? data;

  @override
  State<SignupTwoPage> createState() => _SignupTwoPageState();
}

class _SignupTwoPageState extends State<SignupTwoPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _occupationController;
  late final TextEditingController _employerController;
  late final TextEditingController _currentAddressController;
  late final TextEditingController _permanentAddressController;
  String? _guarantor;

  @override
  void initState() {
    super.initState();
    final data = widget.data;
    _occupationController = TextEditingController(text: data?.occupation ?? '');
    _employerController = TextEditingController(text: data?.employer ?? '');
    _currentAddressController = TextEditingController(text: data?.currentAddress ?? '');
    _permanentAddressController = TextEditingController(text: data?.permanentAddress ?? '');
    _guarantor = data?.guarantor.isNotEmpty == true ? data!.guarantor : null;
  }

  @override
  void dispose() {
    _occupationController.dispose();
    _employerController.dispose();
    _currentAddressController.dispose();
    _permanentAddressController.dispose();
    super.dispose();
  }

  void _continue() {
    if (_formKey.currentState!.validate()) {
      final data = widget.data ?? SignupData();
      data
        ..occupation = _occupationController.text.trim()
        ..employer = _employerController.text.trim()
        ..currentAddress = _currentAddressController.text.trim()
        ..permanentAddress = _permanentAddressController.text.trim()
        ..guarantor = _guarantor ?? '';
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SignupThreePage(data: data)),
      );
    }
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
                _buildStepIndicator(2, "ELIGIBILITY"),
                const SizedBox(height: 8),
                _buildProgressBar(2),
                const SizedBox(height: 24),
                Text(
                  "Guarantor & standing",
                  style: GoogleFonts.bitter(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Every applicant needs a guarantor from among existing members.",
                  style: GoogleFonts.bitter(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                _buildLabel("GUARANTOR (EXISTING MEMBER)"),
                const SizedBox(height: 6),
                _buildDropdown(
                  _guarantor,
                  ["Search and select a member", "Fidelis Dike", "Chidi Okonkwo", "Amara Nwosu"],
                  (val) => setState(() => _guarantor = val),
                  validator: (v) => Validators.dropdown(v, field: "a guarantor"),
                ),
                const SizedBox(height: 6),
                Text(
                  "Your guarantor must have been an active member for at least 3 years and will be contacted to confirm.",
                  style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45, height: 1.4),
                ),
                const SizedBox(height: 20),
                _buildField("OCCUPATION / BUSINESS", _occupationController, "e.g Interior Design & Consultant", validator: Validators.occupation),
                const SizedBox(height: 16),
                _buildField("EMPLOYER / BUSINESS NAME", _employerController, "Optional"),
                const SizedBox(height: 16),
                _buildField("CURRENT ADDRESS", _currentAddressController, "Where you live now", validator: (v) => Validators.address(v, field: "current address")),
                const SizedBox(height: 16),
                _buildField("PERMANENT ADDRESS", _permanentAddressController, "Family/Hometown address"),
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

  Widget _buildField(String label, TextEditingController controller, String hint, {String? Function(String?)? validator}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabel(label),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          validator: validator,
          style: GoogleFonts.bitter(fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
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
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(
    String? value,
    List<String> items,
    ValueChanged<String?> onChanged, {
    String? Function(String?)? validator,
  }) {
    return FormField<String>(
      initialValue: value,
      validator: validator,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: field.hasError ? const Color(0xFFC62828) : Colors.grey.shade300,
                ),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: field.value,
                  isExpanded: true,
                  hint: Text(
                    items.first,
                    style: GoogleFonts.bitter(fontSize: 13, color: Colors.black26),
                  ),
                  icon: const Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.black38),
                  items: items.map((item) {
                    return DropdownMenuItem(
                      value: item,
                      child: Text(item, style: GoogleFonts.bitter(fontSize: 13)),
                    );
                  }).toList(),
                  onChanged: (v) {
                    field.didChange(v);
                    onChanged(v);
                  },
                ),
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(left: 4, top: 4),
                child: Text(
                  field.errorText!,
                  style: GoogleFonts.bitter(fontSize: 10, color: const Color(0xFFC62828)),
                ),
              ),
          ],
        );
      },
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
