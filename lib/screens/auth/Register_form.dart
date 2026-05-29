import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController phonenumberController = TextEditingController();
  final TextEditingController registerPasswordController =
      TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  bool hideRegisterPassword = true;
  bool hideConfirmPassword = true;
  bool isDetectingCountry = false;

  // Fix 1: declare selectedCountryIso properly
  String initialCountryCode = 'KH';
  String selectedCountryIso = 'KH';
  String selectedDialCode = '+855';
  String localPhoneNumber = '';
  String internationalPhoneNumber = '';

  @override
  void initState() {
    super.initState();
    detectCountryFromLocation();
  }

  @override
  void dispose() {
    fullnameController.dispose();
    phonenumberController.dispose();
    registerPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> detectCountryFromLocation() async {
    setState(() {
      isDetectingCountry = true;
    });
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() {
          initialCountryCode = 'KH';
          selectedCountryIso = 'KH';
          selectedDialCode = '+855';
        });
        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        setState(() {
          initialCountryCode = 'KH';
          selectedCountryIso = 'KH';
          selectedDialCode = '+855';
        });
        return;
      }
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.low,
      );
      final placeMarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );
      if (placeMarks.isNotEmpty) {
        final isoCountryCode = placeMarks.first.isoCountryCode;
        if (isoCountryCode != null && isoCountryCode.isNotEmpty) {
          setState(() {
            initialCountryCode = isoCountryCode;
            // Fix 1: use selectedCountryIso consistently
            selectedCountryIso = isoCountryCode;
          });
        }
      }
    } catch (e) {
      setState(() {
        initialCountryCode = 'KH';
        selectedCountryIso = 'KH';
        selectedDialCode = '+855';
      });
    } finally {
      if (mounted) {
        setState(() {
          isDetectingCountry = false;
        });
      }
    }
  }

  String normalizeInternationalPhoneNumber({
    required String dialCode,
    required String localPhoneNumber,
  }) {
    String digits = localPhoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.startsWith('0')) {
      digits = digits.substring(1);
    }
    return '$dialCode$digits';
  }

  String? validatePhoneNumber() {
    // Fix 5: validate against localPhoneNumber, not the controller
    final digits = localPhoneNumber.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) {
      return 'Please enter phone number';
    }

    if (selectedCountryIso == 'KH') {
      if (!digits.startsWith('0')) {
        return 'Cambodia phone number should start with 0';
      }
      if (digits.length < 9 || digits.length > 10) {
        return 'Cambodia phone number must be 9 or 10 digits';
      }
    } else {
      if (digits.length < 6 || digits.length > 15) {
        return 'Phone number must be between 6 and 15 digits';
      }
    }
    return null;
  }

  void register() {
    final fullname = fullnameController.text.trim();

    final registerPassword = registerPasswordController.text.trim();
    final confirmPassword = confirmPasswordController.text.trim();

    // Fix 5: check localPhoneNumber instead of phonenumberController.text
    if (fullname.isEmpty ||
        localPhoneNumber.isEmpty ||
        registerPassword.isEmpty ||
        confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please input all register information'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final phoneError = validatePhoneNumber();
    if (phoneError != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(phoneError)));
      return;
    }

    if (registerPassword != confirmPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password and confirm password do not match'),
        ),
      );
      return;
    }

    internationalPhoneNumber = normalizeInternationalPhoneNumber(
      dialCode: selectedDialCode,
      localPhoneNumber: localPhoneNumber,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Phone Number: $internationalPhoneNumber'),
        backgroundColor: Colors.green,
      ),
    );

    print('Full Name: $fullname');
    print('Country ISO: $selectedCountryIso');
    print('Dial Code: $selectedDialCode');
    print('Local Phone: $localPhoneNumber');
    print('International Phone: $internationalPhoneNumber');
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isDetectingCountry)
            // Fix 4: use EdgeInsets.only instead of EdgeInsetsGeometry.only
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: const Text(
                'Detecting your country...',
                style: TextStyle(
                  color: Color(0xFF7B452A),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          const Text(
            'Full Name',
            style: TextStyle(
              color: Color(0xFF5A3426),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: fullnameController,
            decoration: InputDecoration(
              hintText: 'Enter full name',
              prefixIcon: const Icon(Icons.person_outline),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Phone Number',
            style: TextStyle(
              color: Color(0xFF5A3426),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          IntlPhoneField(
            key: ValueKey(initialCountryCode),
            controller: phonenumberController,
            initialCountryCode: initialCountryCode,
            keyboardType: TextInputType.number,
            disableLengthCheck: true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            dropdownIconPosition: IconPosition.trailing,
            decoration: InputDecoration(
              hintText: selectedCountryIso == 'KH'
                  ? 'Example: 012345678'
                  : 'Enter phone number',
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (phone) {
              setState(() {
                selectedDialCode = phone.countryCode;
                localPhoneNumber = phone.number;
                internationalPhoneNumber = normalizeInternationalPhoneNumber(
                  dialCode: selectedDialCode,
                  localPhoneNumber: localPhoneNumber,
                );
              });
            },
            onCountryChanged: (country) {
              setState(() {
                selectedCountryIso = country.code;
                selectedDialCode = '+${country.dialCode}';
                localPhoneNumber = phonenumberController.text.trim();
                internationalPhoneNumber = normalizeInternationalPhoneNumber(
                  dialCode: selectedDialCode,
                  localPhoneNumber: localPhoneNumber,
                );
              });
            },
          ),
          Text(
            selectedCountryIso == 'KH'
                ? 'Cambodia: input 9 or 10 digits including 0. Example: 0961234567'
                : 'Selected country: $selectedCountryIso',
            style: const TextStyle(color: Color(0xFF7B452A), fontSize: 12),
          ),

          const SizedBox(height: 16),

          const Text(
            'Password',
            style: TextStyle(
              color: Color(0xFF5A3426),
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: registerPasswordController,
            obscureText: hideRegisterPassword,
            decoration: InputDecoration(
              hintText: 'Enter password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    hideRegisterPassword = !hideRegisterPassword;
                  });
                },
                icon: Icon(
                  hideRegisterPassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Confirm Password',
            style: TextStyle(
              color: Color(0xFF5A3426),
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 10),

          TextField(
            controller: confirmPasswordController,
            obscureText: hideConfirmPassword,
            decoration: InputDecoration(
              hintText: 'Enter confirm password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    hideConfirmPassword = !hideConfirmPassword;
                  });
                },
                icon: Icon(
                  hideConfirmPassword ? Icons.visibility_off : Icons.visibility,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: register,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5A3426),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                'Create Account',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
