import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:one_love/models/signup_data.dart';
import 'package:one_love/utils/image_utils.dart';
import 'package:one_love/utils/validators.dart';
import 'signup_two.dart';

class SignupOnePage extends StatefulWidget {
  const SignupOnePage({super.key, this.data});

  final SignupData? data;

  @override
  State<SignupOnePage> createState() => _SignupOnePageState();
}

class _SignupOnePageState extends State<SignupOnePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _otherNameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _dobController;

  String? _title;
  String? _gender;
  String? _maritalStatus;
  XFile? _profileImage;

  @override
  void initState() {
    super.initState();
    final data = widget.data;
    _firstNameController = TextEditingController(text: data?.firstName ?? '');
    _lastNameController = TextEditingController(text: data?.lastName ?? '');
    _otherNameController = TextEditingController(text: data?.otherName ?? '');
    _emailController = TextEditingController(text: data?.email ?? '');
    _phoneController = TextEditingController(text: data?.phoneNumber ?? '');
    _dobController = TextEditingController(text: data?.dateOfBirth ?? '');
    _title = data?.title.isNotEmpty == true ? data!.title : null;
    _gender = data?.gender.isNotEmpty == true ? data!.gender : null;
    _maritalStatus = data?.maritalStatus.isNotEmpty == true ? data!.maritalStatus : null;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _otherNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    if (_formKey.currentState!.validate()) {
      final data = widget.data ?? SignupData();
      data
        ..firstName = _firstNameController.text.trim()
        ..lastName = _lastNameController.text.trim()
        ..otherName = _otherNameController.text.trim()
        ..title = _title ?? ''
        ..gender = _gender ?? ''
        ..maritalStatus = _maritalStatus ?? ''
        ..email = _emailController.text.trim()
        ..phoneNumber = _phoneController.text.trim()
        ..dateOfBirth = _dobController.text.trim();
      final image = _profileImage;
      if (image != null) {
        try {
          data.profilePic = await ImageUtils.toBase64Url(image);
        } catch (_) {
          data.profilePic = '';
        }
      }
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => SignupTwoPage(data: data)),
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
                _buildStepIndicator(1, "BASIC INFO"),
                const SizedBox(height: 8),
                _buildProgressBar(1),
                const SizedBox(height: 24),
                Text(
                  "Let's Start with you",
                  style: GoogleFonts.bitter(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Basic contact details for your application.",
                  style: GoogleFonts.bitter(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _buildField(
                        "FIRST NAME",
                        _firstNameController,
                        "First name",
                        validator: (v) => Validators.name(v, field: "First name"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildField(
                        "LAST NAME",
                        _lastNameController,
                        "Last name",
                        validator: (v) => Validators.name(v, field: "Last name"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildField("OTHER NAME", _otherNameController, "Optional"),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDropdown(
                        "TITLE",
                        _title,
                        ["Chief", "Dr", "Mr", "Mrs", "Miss", "Prof", "Sir", "Rev"],
                        (val) => setState(() => _title = val),
                        validator: (v) => Validators.dropdown(v, field: "a title"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _buildDropdown(
                        "GENDER",
                        _gender,
                        ["Male", "Female"],
                        (val) => setState(() => _gender = val),
                        validator: (v) => Validators.dropdown(v, field: "a gender"),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildDropdown(
                        "MARITAL STATUS",
                        _maritalStatus,
                        ["Single", "Married", "Divorced", "Widowed"],
                        (val) => setState(() => _maritalStatus = val),
                        validator: (v) => Validators.dropdown(v, field: "marital status"),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildField(
                  "EMAIL ADDRESS",
                  _emailController,
                  "you@example.com",
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 16),
                _buildField(
                  "PHONE NUMBER",
                  _phoneController,
                  "+234 8XXX XXX XXXX",
                  keyboardType: TextInputType.phone,
                  validator: Validators.phone,
                ),
                const SizedBox(height: 16),
                _buildDateField(),
                const SizedBox(height: 4),
                Text(
                  "Membership is open to applicants 30 years and above.",
                  style: GoogleFonts.bitter(fontSize: 11, color: Colors.black45),
                ),
                const SizedBox(height: 16),
                _buildProfilePhotoField(),
                const SizedBox(height: 24),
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

  Future<String?> _pickDate() async {
    final initial = _dobController.text.isNotEmpty
        ? DateTime.tryParse(_dobController.text) ?? DateTime.now().subtract(const Duration(days: 365 * 30))
        : DateTime.now().subtract(const Duration(days: 365 * 30));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      helpText: "Select date of birth",
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: const Color(0xFF8B2F2F),
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final formatted = _formatDate(picked);
      setState(() {
        _dobController.text = formatted;
      });
      return formatted;
    }
    return null;
  }

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "DATE OF BIRTH",
          style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        FormField<String>(
          initialValue: _dobController.text,
          validator: Validators.date,
          builder: (field) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () async {
                    final picked = await _pickDate();
                    if (picked != null) {
                      field.didChange(picked);
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: field.hasError ? const Color(0xFFC62828) : Colors.grey.shade300,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            field.value!.isNotEmpty ? field.value! : "Select date",
                            style: GoogleFonts.bitter(
                              fontSize: 13,
                              color: field.value!.isNotEmpty ? Colors.black87 : Colors.black26,
                            ),
                          ),
                        ),
                        const Icon(Icons.calendar_today_outlined, size: 18, color: Colors.black38),
                      ],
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
        ),
      ],
    );
  }

  Widget _buildProfilePhotoField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "PROFILE PHOTO",
          style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          onTap: _pickImage,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _profileImage != null ? _profileImage!.name : "Upload photo",
                    style: GoogleFonts.bitter(
                      fontSize: 13,
                      color: _profileImage != null ? Colors.black87 : Colors.black26,
                    ),
                  ),
                ),
                const Icon(Icons.upload_outlined, size: 18, color: Colors.black38),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() => _profileImage = picked);
    }
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    String hint, {
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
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
    String label,
    String? value,
    List<String> items,
    ValueChanged<String?> onChanged, {
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.bitter(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.black45, letterSpacing: 1.5),
        ),
        const SizedBox(height: 6),
        FormField<String>(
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
        ),
      ],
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
