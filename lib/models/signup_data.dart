class SignupData {
  // Step 1 - Basic Info
  String firstName;
  String lastName;
  String otherName;
  String title;
  String gender;
  String maritalStatus;
  String email;
  String phoneNumber;
  String dateOfBirth;
  String profilePic;

  // Step 2 - Eligibility
  String guarantor;
  String occupation;
  String employer;
  String currentAddress;
  String permanentAddress;

  // Step 3 - Motivation & Undertaking
  String letterOfUndertaking;

  // Step 4 - Form Fee
  String registrationFeeUrl;

  SignupData({
    this.firstName = '',
    this.lastName = '',
    this.otherName = '',
    this.title = '',
    this.gender = '',
    this.maritalStatus = '',
    this.email = '',
    this.phoneNumber = '',
    this.dateOfBirth = '',
    this.profilePic = '',
    this.guarantor = '',
    this.occupation = '',
    this.employer = '',
    this.currentAddress = '',
    this.permanentAddress = '',
    this.letterOfUndertaking = '',
    this.registrationFeeUrl = '',
  });

  Map<String, dynamic> toRegisterPayload({required String password}) {
    return {
      'firstName': firstName,
      'lastName': lastName,
      'otherName': otherName,
      'title': title.isEmpty ? null : title.toUpperCase(),
      'currentAddress': currentAddress,
      'permanentAddress': permanentAddress,
      'dateOfBirth': dateOfBirth,
      'gender': _toEnum(gender),
      'maritalStatus': _toEnum(maritalStatus),
      'occupation': occupation,
      'email': email,
      'password': password,
      'phoneNumber': phoneNumber,
      'profilePic': profilePic.isEmpty ? null : profilePic,
      'isRootAdmin': false,
      'guarantor': {
        'firstName': guarantor,
      },
      'letterOfUndertaking': letterOfUndertaking,
      'registrationFeeUrl': registrationFeeUrl.isEmpty ? null : registrationFeeUrl,
      'registrationFormUrl': null,
      'bankAccountName': null,
      'bankAccountNumber': null,
    };
  }

  String _toEnum(String value) {
    switch (value.toLowerCase()) {
      case 'male':
        return 'MALE';
      case 'female':
        return 'FEMALE';
      case 'single':
        return 'SINGLE';
      case 'married':
        return 'MARRIED';
      case 'divorced':
        return 'DIVORCED';
      case 'widowed':
        return 'WIDOWED';
      default:
        return value.toUpperCase();
    }
  }
}
