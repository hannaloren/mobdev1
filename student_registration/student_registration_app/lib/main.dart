
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentRegistrationApp());
}

const peach = Color(0xFFFCE8D5);
const peachBorder = Color(0xFFF3C9A6);
const peachAccent = Color(0xFFE7A16D);
const ink = Color(0xFF45352D);
const muted = Color(0xFF958477);
const cream = Color(0xFFFFFCF8);

class StudentRegistrationApp extends StatefulWidget {
  const StudentRegistrationApp({super.key});

  @override
  State<StudentRegistrationApp> createState() =>
      _StudentRegistrationAppState();
}

class _StudentRegistrationAppState
    extends State<StudentRegistrationApp> {
  ThemeMode mode = ThemeMode.light;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Registration',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: makeTheme(false),
      darkTheme: makeTheme(true),
      home: RegistrationPage(
        isDark: mode == ThemeMode.dark,
        onThemeChanged: () {
          setState(() {
            mode = mode == ThemeMode.light
                ? ThemeMode.dark
                : ThemeMode.light;
          });
        },
      ),
    );
  }

  ThemeData makeTheme(bool dark) {
    final background =
        dark ? const Color(0xFF191715) : const Color(0xFFF7F4F0);

    final foreground =
        dark ? const Color(0xFFF8F0E9) : ink;

    return ThemeData(
      useMaterial3: true,
      brightness: dark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: peachAccent,
        brightness: dark ? Brightness.dark : Brightness.light,
        primary: peachAccent,
        surface: dark
            ? const Color(0xFF25221F)
            : Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: foreground,
        elevation: 0,
      ),
      textTheme: ThemeData(
        brightness: dark ? Brightness.dark : Brightness.light,
      ).textTheme.apply(
        bodyColor: foreground,
        displayColor: foreground,
      ),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  final bool isDark;
  final VoidCallback onThemeChanged;

  @override
  State<RegistrationPage> createState() =>
      _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final formKey = GlobalKey<FormState>();

  final firstName = TextEditingController();
  final lastName = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final studentId = TextEditingController();
  final street = TextEditingController();
  final street2 = TextEditingController();
  final city = TextEditingController();
  final region = TextEditingController();

  DateTime? birthDate;
  String? gender;
  String? course;
  String? yearLevel;
  bool consent = false;

  final courses = const [
    'BS Computer Science',
    'BS Information Technology',
    'BS Information Systems',
    'BS Computer Engineering',
    'BS Business Administration',
    'BS Accountancy',
  ];

  final years = const [
    '1st Year',
    '2nd Year',
    '3rd Year',
    '4th Year',
    '5th Year',
  ];

  bool get dark => widget.isDark;

  Color get foreground => dark
      ? const Color(0xFFF6EEE7)
      : ink;

  Color get surface => dark
      ? const Color(0xFF25221F)
      : Colors.white;

  Color get subtleText => dark
      ? const Color(0xFFB8AAA0)
      : muted;

  @override
  void dispose() {
    firstName.dispose();
    lastName.dispose();
    email.dispose();
    phone.dispose();
    studentId.dispose();
    street.dispose();
    street2.dispose();
    city.dispose();
    region.dispose();
    super.dispose();
  }

  String? requiredValue(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return '$label is required.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Email address is required.';
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
        .hasMatch(value.trim())) {
      return 'Please enter a valid email address.';
    }

    return null;
  }

  String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required.';
    }

    final digits = value.replaceAll(RegExp(r'\D'), '');

    if (digits.length < 10 || digits.length > 13) {
      return 'Enter a phone number with 10–13 digits.';
    }

    return null;
  }

  String formatDate(DateTime date) {
    return '${date.month.toString().padLeft(2, '0')}/'
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  Future<void> chooseDate() async {
    final today = DateTime.now();

    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime(
        today.year - 18,
        today.month,
        today.day,
      ),
      firstDate: DateTime(1900),
      lastDate: today,
    );

    if (selected != null) {
      setState(() => birthDate = selected);
    }
  }

  Widget header() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFE9D7),
            Color(0xFFF5D2B6),
            Color(0xFFECC3A2),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -5,
            top: -10,
            child: Icon(
              Icons.auto_awesome,
              size: 100,
              color: Colors.white.withValues(alpha: 0.35),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.school_outlined,
                      size: 15,
                      color: ink,
                    ),
                    SizedBox(width: 6),
                    Text(
                      'STUDENT PORTAL',
                      style: TextStyle(
                        color: ink,
                        fontSize: 10,
                        letterSpacing: 1.3,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'Your future\nstarts here.',
                style: TextStyle(
                  color: ink,
                  fontSize: 32,
                  height: 1.12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Take the first step toward your goals. '
                'Complete your student registration below.',
                style: TextStyle(
                  color: Color(0xFF725A4A),
                  height: 1.6,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const Icon(
                    Icons.verified_user_outlined,
                    size: 16,
                    color: ink,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    'Simple, secure and student-friendly',
                    style: TextStyle(
                      color: ink.withValues(alpha: 0.85),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget sectionCard({
    required String number,
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(
          color: dark
              ? const Color(0xFF39322D)
              : const Color(0xFFECE3DB),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: dark ? 0.08 : 0.025,
            ),
            blurRadius: 16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 43,
                width: 43,
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF9B6542),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: foreground,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: subtleText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                number,
                style: const TextStyle(
                  color: peachAccent,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          ...children,
        ],
      ),
    );
  }

  Widget label(String text, {bool required = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Text(
            text,
            style: TextStyle(
              color: foreground,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (required) ...[
            const SizedBox(width: 3),
            const Text(
              '*',
              style: TextStyle(
                color: Color(0xFFBD7044),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget input({
    required TextEditingController controller,
    required String hint,
    required String fieldName,
    TextInputType keyboard = TextInputType.text,
    String? Function(String?)? validator,
    IconData? icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator ??
          (value) => requiredValue(value, fieldName),
      style: const TextStyle(
        color: Color(0xFF594437),
        fontSize: 13,
      ),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon == null
            ? null
            : Icon(
                icon,
                size: 18,
                color: const Color(0xFF9B806A),
              ),
        filled: true,
        fillColor: peach,
        hintStyle: const TextStyle(
          color: Color(0xFFAA9585),
          fontSize: 12,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 15,
        ),
        errorMaxLines: 2,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: peachBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: peachBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: peachAccent,
            width: 1.7,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.redAccent,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  Widget twoColumns(Widget first, Widget second) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        const SizedBox(width: 12),
        Expanded(child: second),
      ],
    );
  }

  Widget dateField() {
    return FormField<DateTime>(
      validator: (_) =>
          birthDate == null ? 'Date of birth is required.' : null,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () async {
                await chooseDate();
                state.didChange(birthDate);
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: peach,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: state.hasError
                        ? Colors.redAccent
                        : peachBorder,
                  ),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        birthDate == null
                            ? 'MM / DD / YYYY'
                            : formatDate(birthDate!),
                        style: TextStyle(
                          color: birthDate == null
                              ? const Color(0xFFAA9585)
                              : const Color(0xFF594437),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.calendar_month_outlined,
                      color: Color(0xFF9B806A),
                      size: 19,
                    ),
                  ],
                ),
              ),
            ),
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 10),
                child: Text(
                  state.errorText!,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget genderChoices() {
    return FormField<String>(
      validator: (_) =>
          gender == null ? 'Please select your gender.' : null,
      builder: (state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: ['Male', 'Female'].map((item) {
                final selected = gender == item;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      onTap: () {
                        setState(() => gender = item);
                        state.didChange(item);
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 13,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? peach
                              : (dark
                                  ? const Color(0xFF302A25)
                                  : const Color(0xFFFFFBF7)),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: selected
                                ? peachAccent
                                : (dark
                                    ? const Color(0xFF494039)
                                    : const Color(0xFFECE3DB)),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              selected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              size: 17,
                              color: selected
                                  ? const Color(0xFF9B6542)
                                  : subtleText,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Text(
                                item,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: selected
                                      ? const Color(0xFF594437)
                                      : foreground,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            if (state.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 4),
                child: Text(
                  state.errorText!,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 12,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget dropdown({
    required String hint,
    required String? value,
    required List<String> options,
    required String error,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      value: value,
      isExpanded: true,
      validator: (value) => value == null ? error : null,
      dropdownColor: surface,
      style: TextStyle(color: foreground, fontSize: 13),
      decoration: InputDecoration(
        filled: true,
        fillColor: dark
            ? const Color(0xFF302A25)
            : const Color(0xFFFFFBF7),
        hintText: hint,
        hintStyle: TextStyle(color: subtleText, fontSize: 12),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: dark
                ? const Color(0xFF494039)
                : const Color(0xFFECE3DB),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: dark
                ? const Color(0xFF494039)
                : const Color(0xFFECE3DB),
          ),
        ),
      ),
      items: options.map((item) {
        return DropdownMenuItem(
          value: item,
          child: Text(
            item,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

  void clearForm() {
    formKey.currentState?.reset();

    for (final controller in [
      firstName,
      lastName,
      email,
      phone,
      studentId,
      street,
      street2,
      city,
      region,
    ]) {
      controller.clear();
    }

    setState(() {
      birthDate = null;
      gender = null;
      course = null;
      yearLevel = null;
      consent = false;
    });

    FocusScope.of(context).unfocus();
  }

  void submitForm() {
    final valid = formKey.currentState!.validate();

    if (!consent) {
      setState(() {});
    }

    if (!valid || !consent) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            !consent
                ? 'Please confirm your information before continuing.'
                : 'Please correct the highlighted fields.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final details = <String, String>{
      'First Name': firstName.text.trim(),
      'Last Name': lastName.text.trim(),
      'Date of Birth': formatDate(birthDate!),
      'Gender': gender!,
      'Email': email.text.trim(),
      'Phone Number': phone.text.trim(),
      'Student ID': studentId.text.trim(),
      'Street Address': street.text.trim(),
      'Address Line 2': street2.text.trim().isEmpty
          ? 'Not provided'
          : street2.text.trim(),
      'City': city.text.trim(),
      'Region': region.text.trim(),
      'Course': course!,
      'Year Level': yearLevel!,
    };

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SummaryPage(details: details),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.school_rounded,
              color: peachAccent,
              size: 22,
            ),
            const SizedBox(width: 9),
            Text(
              'enroll.',
              style: TextStyle(
                color: foreground,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: dark ? 'Switch to light mode' : 'Switch to dark mode',
            onPressed: widget.onThemeChanged,
            icon: Icon(
              dark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Form(
              key: formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 36),
                children: [
                  header(),
                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Text(
                        'Registration form',
                        style: TextStyle(
                          color: foreground,
                          fontSize: 21,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: peach,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '* Required',
                          style: TextStyle(
                            color: Color(0xFF956344),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Please provide accurate information in each section.',
                    style: TextStyle(
                      color: subtleText,
                      fontSize: 12,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 20),

                  sectionCard(
                    number: '01',
                    title: 'Personal details',
                    subtitle: 'Your basic information',
                    icon: Icons.person_outline_rounded,
                    children: [
                      label('Student name'),
                      twoColumns(
                        input(
                          controller: firstName,
                          hint: 'First name',
                          fieldName: 'First name',
                        ),
                        input(
                          controller: lastName,
                          hint: 'Last name',
                          fieldName: 'Last name',
                        ),
                      ),
                      const SizedBox(height: 17),

                      label('Date of birth'),
                      dateField(),
                      const SizedBox(height: 17),

                      label('Gender'),
                      genderChoices(),
                      const SizedBox(height: 17),

                      label('Email address'),
                      input(
                        controller: email,
                        hint: 'you@example.com',
                        fieldName: 'Email',
                        keyboard: TextInputType.emailAddress,
                        validator: validateEmail,
                        icon: Icons.mail_outline_rounded,
                      ),
                      const SizedBox(height: 17),

                      label('Phone number'),
                      input(
                        controller: phone,
                        hint: '09XX XXX XXXX',
                        fieldName: 'Phone number',
                        keyboard: TextInputType.phone,
                        validator: validatePhone,
                        icon: Icons.phone_outlined,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  sectionCard(
                    number: '02',
                    title: 'Home address',
                    subtitle: 'Where you currently reside',
                    icon: Icons.location_on_outlined,
                    children: [
                      label('Street address'),
                      input(
                        controller: street,
                        hint: 'House number and street name',
                        fieldName: 'Street address',
                      ),
                      const SizedBox(height: 15),

                      label('Address line 2', required: false),
                      TextFormField(
                        controller: street2,
                        style: const TextStyle(
                          color: Color(0xFF594437),
                          fontSize: 13,
                        ),
                        decoration: const InputDecoration(
                          filled: true,
                          fillColor: peach,
                          hintText: 'Apartment, unit, etc. (optional)',
                          hintStyle: TextStyle(
                            color: Color(0xFFAA9585),
                            fontSize: 12,
                          ),
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 13,
                            vertical: 15,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            borderSide: BorderSide(
                              color: peachBorder,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(10),
                            ),
                            borderSide: BorderSide(
                              color: peachBorder,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),

                      twoColumns(
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label('City'),
                            input(
                              controller: city,
                              hint: 'Your city',
                              fieldName: 'City',
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label('Region'),
                            input(
                              controller: region,
                              hint: 'Your region',
                              fieldName: 'Region',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  sectionCard(
                    number: '03',
                    title: 'Academic details',
                    subtitle: 'Your school information',
                    icon: Icons.menu_book_rounded,
                    children: [
                      label('Student ID'),
                      input(
                        controller: studentId,
                        hint: 'Enter your student ID',
                        fieldName: 'Student ID',
                        icon: Icons.badge_outlined,
                      ),
                      const SizedBox(height: 17),

                      label('Course / program'),
                      dropdown(
                        hint: 'Choose your course',
                        value: course,
                        options: courses,
                        error: 'Please select a course.',
                        onChanged: (value) {
                          setState(() => course = value);
                        },
                      ),
                      const SizedBox(height: 17),

                      label('Year level'),
                      dropdown(
                        hint: 'Choose your year level',
                        value: yearLevel,
                        options: years,
                        error: 'Please select your year level.',
                        onChanged: (value) {
                          setState(() => yearLevel = value);
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: dark
                            ? const Color(0xFF39322D)
                            : const Color(0xFFECE3DB),
                      ),
                    ),
                    child: CheckboxListTile(
                      value: consent,
                      onChanged: (value) {
                        setState(() => consent = value ?? false);
                      },
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: const Color(0xFFB97C50),
                      title: Text(
                        'Confirmation of information',
                        style: TextStyle(
                          color: foreground,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                      subtitle: Text(
                        'I confirm that the information I provided is accurate.',
                        style: TextStyle(
                          color: subtleText,
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),

                  if (!consent)
                    const Padding(
                      padding: EdgeInsets.only(top: 7, left: 4),
                      child: Text(
                        'Please confirm before submitting.',
                        style: TextStyle(
                          color: Colors.redAccent,
                          fontSize: 11,
                        ),
                      ),
                    ),

                  const SizedBox(height: 22),

                  SizedBox(
                    height: 54,
                    child: FilledButton(
                      onPressed: submitForm,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFE7A16D),
                        foregroundColor: const Color(0xFF382619),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Complete Registration',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(width: 9),
                          Icon(Icons.arrow_forward_rounded, size: 18),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 11),

                  OutlinedButton.icon(
                    onPressed: clearForm,
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Clear all fields'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: foreground,
                      side: BorderSide(
                        color: dark
                            ? const Color(0xFF51463E)
                            : const Color(0xFFE4D5C8),
                      ),
                      minimumSize: const Size.fromHeight(48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Center(
                    child: Text(
                      'STUDENT REGISTRATION PORTAL',
                      style: TextStyle(
                        color: subtleText,
                        fontSize: 9,
                        letterSpacing: 2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SummaryPage extends StatelessWidget {
  const SummaryPage({
    super.key,
    required this.details,
  });

  final Map<String, String> details;

  @override
  Widget build(BuildContext context) {
    final dark =
        Theme.of(context).brightness == Brightness.dark;

    final foreground =
        Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Registration summary',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFFFFE9D7),
                  Color(0xFFECC3A2),
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                  radius: 31,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.check_rounded,
                    size: 37,
                    color: Color(0xFFB97C50),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'You did it!',
                  style: TextStyle(
                    color: ink,
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Your registration details are ready for review.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF725A4A),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: dark
                  ? const Color(0xFF25221F)
                  : Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: dark
                    ? const Color(0xFF39322D)
                    : const Color(0xFFECE3DB),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your information',
                  style: TextStyle(
                    color: foreground,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                const Divider(),
                ...details.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 11,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Text(
                            entry.key,
                            style: TextStyle(
                              color: foreground.withValues(alpha: 0.65),
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 6,
                          child: Text(
                            entry.value,
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: foreground,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

          const SizedBox(height: 20),

          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.edit_outlined),
            label: const Text('Back to edit'),
            style: FilledButton.styleFrom(
              backgroundColor: peachAccent,
              foregroundColor: const Color(0xFF382619),
              minimumSize: const Size.fromHeight(50),
            ),
          ),

          const SizedBox(height: 10),

          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
            ),
            child: const Text('Finish'),
          ),

          const SizedBox(height: 12),

          Text(
            'Note: This demonstration displays your details but does not save them to a database.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: foreground.withValues(alpha: 0.6),
              fontSize: 11,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
