
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StudentApp());
}

// ===============================
// STUDENT MODEL
// ===============================

class Student {
  final String id;
  final String phoneNumber;
  final String fullName;
  final String studentId;
  final String course;
  final String yearLevel;

  Student({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
    required this.studentId,
    required this.course,
    required this.yearLevel,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phoneNumber': phoneNumber,
      'fullName': fullName,
      'studentId': studentId,
      'course': course,
      'yearLevel': yearLevel,
    };
  }

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      studentId: json['studentId']?.toString() ?? '',
      course: json['course']?.toString() ?? '',
      yearLevel: json['yearLevel']?.toString() ?? '',
    );
  }
}

// ===============================
// MAIN APPLICATION
// ===============================

class StudentApp extends StatelessWidget {
  const StudentApp({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF236B45);
    const darkGreen = Color(0xFF174B32);
    const lightGreen = Color(0xFFEAF4ED);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Information Manager',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: primaryGreen,
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F8F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: darkGreen,
          foregroundColor: Colors.white,
          centerTitle: false,
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF7FAF7),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 17,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFDCE8DF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFDCE8DF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: primaryGreen,
              width: 1.8,
            ),
          ),
          prefixIconColor: primaryGreen,
        ),
        dialogTheme: DialogThemeData(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          surfaceTintColor: Colors.white,
          elevation: 1,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE7EEE8)),
          ),
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
        ),
      ),
      home: const StudentHomePage(),
    );
  }
}

// ===============================
// STUDENT FORM DIALOG
// ===============================

class StudentFormDialog extends StatefulWidget {
  final Student? student;

  const StudentFormDialog({
    super.key,
    this.student,
  });

  @override
  State<StudentFormDialog> createState() =>
      _StudentFormDialogState();
}

class _StudentFormDialogState extends State<StudentFormDialog> {
  final formKey = GlobalKey<FormState>();

  late TextEditingController phoneController;
  late TextEditingController nameController;
  late TextEditingController idController;
  late TextEditingController courseController;
  late TextEditingController yearController;

  bool get isEditing => widget.student != null;

  @override
  void initState() {
    super.initState();

    phoneController = TextEditingController(
      text: widget.student?.phoneNumber ?? '',
    );

    nameController = TextEditingController(
      text: widget.student?.fullName ?? '',
    );

    idController = TextEditingController(
      text: widget.student?.studentId ?? '',
    );

    courseController = TextEditingController(
      text: widget.student?.course ?? '',
    );

    yearController = TextEditingController(
      text: widget.student?.yearLevel ?? '',
    );
  }

  @override
  void dispose() {
    phoneController.dispose();
    nameController.dispose();
    idController.dispose();
    courseController.dispose();
    yearController.dispose();

    super.dispose();
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'Please enter $label.';
        }

        return null;
      },
    );
  }

  void saveStudent() {
    if (!formKey.currentState!.validate()) {
      return;
    }

    final student = Student(
      id: widget.student?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      phoneNumber: phoneController.text.trim(),
      fullName: nameController.text.trim(),
      studentId: idController.text.trim(),
      course: courseController.text.trim(),
      yearLevel: yearController.text.trim(),
    );

    Navigator.of(context).pop(student);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      contentPadding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
      actionsPadding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFEAF4ED),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isEditing ? Icons.edit_outlined : Icons.person_add_alt_1,
              color: const Color(0xFF236B45),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              isEditing ? 'Edit Student' : 'Add Student',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 21,
                color: Color(0xFF174B32),
              ),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 400,
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // PHONE NUMBER - FIRST FIELD
                buildTextField(
                  controller: phoneController,
                  label: 'Phone Number',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),

                const SizedBox(height: 15),

                // FULL NAME
                buildTextField(
                  controller: nameController,
                  label: 'Full Name',
                  icon: Icons.person_outline,
                ),

                const SizedBox(height: 15),

                // STUDENT ID
                buildTextField(
                  controller: idController,
                  label: 'Student ID',
                  icon: Icons.badge_outlined,
                ),

                const SizedBox(height: 15),

                // COURSE
                buildTextField(
                  controller: courseController,
                  label: 'Course',
                  icon: Icons.school_outlined,
                ),

                const SizedBox(height: 15),

                // YEAR LEVEL
                buildTextField(
                  controller: yearController,
                  label: 'Year Level',
                  icon: Icons.calendar_today_outlined,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF236B45),
            side: const BorderSide(color: Color(0xFF236B45)),
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: saveStudent,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF236B45),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(isEditing ? 'Update' : 'Save'),
        ),
      ],
    );
  }
}

// ===============================
// HOME PAGE
// ===============================

class StudentHomePage extends StatefulWidget {
  const StudentHomePage({super.key});

  @override
  State<StudentHomePage> createState() =>
      _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  static const String storageKey = 'saved_students';

  List<Student> students = [];

  bool isLoading = true;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    loadStudents();
  }

  // ===============================
  // LOAD STUDENTS
  // ===============================

  Future<void> loadStudents() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedData = prefs.getString(storageKey);

      List<Student> loadedStudents = [];

      if (savedData != null && savedData.isNotEmpty) {
        final List<dynamic> decodedData = jsonDecode(savedData);

        loadedStudents = decodedData.map((item) {
          return Student.fromJson(
            Map<String, dynamic>.from(item),
          );
        }).toList();
      }

      if (!mounted) return;

      setState(() {
        students = loadedStudents;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Loading error: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      showMessage('Unable to load student records.');
    }
  }

  // ===============================
  // SAVE STUDENTS
  // ===============================

  Future<bool> saveStudents(List<Student> records) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final encodedData = jsonEncode(
        records.map((student) => student.toJson()).toList(),
      );

      return await prefs.setString(
        storageKey,
        encodedData,
      );
    } catch (e) {
      debugPrint('Saving error: $e');
      return false;
    }
  }

  // ===============================
  // SHOW MESSAGE
  // ===============================

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF236B45),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
        ),
      );
  }

  // ===============================
  // ADD OR EDIT STUDENT
  // ===============================

  Future<void> showStudentForm({Student? student}) async {
    if (isSaving) return;

    final result = await showDialog<Student>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return StudentFormDialog(
          student: student,
        );
      },
    );

    if (result == null || !mounted) return;

    // CHECK DUPLICATE STUDENT ID

    final duplicate = students.any(
      (item) =>
          item.studentId.toLowerCase() ==
              result.studentId.toLowerCase() &&
          item.id != result.id,
    );

    if (duplicate) {
      showMessage('Student ID already exists!');
      return;
    }

    final previousStudents = List<Student>.from(students);

    List<Student> updatedStudents;

    if (student == null) {
      updatedStudents = [
        ...students,
        result,
      ];
    } else {
      updatedStudents = students.map((item) {
        return item.id == result.id ? result : item;
      }).toList();
    }

    setState(() {
      isSaving = true;
      students = updatedStudents;
    });

    final success = await saveStudents(updatedStudents);

    if (!mounted) return;

    setState(() {
      isSaving = false;

      if (!success) {
        students = previousStudents;
      }
    });

    if (success) {
      showMessage(
        student == null
            ? 'Student information added successfully!'
            : 'Student information updated successfully!',
      );
    } else {
      showMessage('Failed to save student information.');
    }
  }

  // ===============================
  // DELETE STUDENT
  // ===============================

  Future<void> deleteStudent(Student student) async {
    if (isSaving) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(
            'Delete Student',
            style: TextStyle(
              color: Color(0xFF174B32),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete ${student.fullName}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red.shade700,
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirm != true || !mounted) return;

    final previousStudents = List<Student>.from(students);

    final updatedStudents = students
        .where((item) => item.id != student.id)
        .toList();

    setState(() {
      isSaving = true;
      students = updatedStudents;
    });

    final success = await saveStudents(updatedStudents);

    if (!mounted) return;

    setState(() {
      isSaving = false;

      if (!success) {
        students = previousStudents;
      }
    });

    if (success) {
      showMessage('Student deleted successfully!');
    } else {
      showMessage('Failed to delete student.');
    }
  }

  // ===============================
  // STUDENT CARD
  // ===============================

  Widget buildStudentCard(Student student) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFE4ECE5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: const Color(0xFFE5F1E8),
                  child: Text(
                    student.fullName.isNotEmpty
                        ? student.fullName[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      color: Color(0xFF236B45),
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        student.fullName,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF183D2A),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Student ID: ${student.studentId}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),

                PopupMenuButton<String>(
                  enabled: !isSaving,
                  icon: const Icon(
                    Icons.more_vert,
                    color: Color(0xFF52715D),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  onSelected: (value) {
                    if (value == 'edit') {
                      showStudentForm(student: student);
                    } else if (value == 'delete') {
                      deleteStudent(student);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(
                            Icons.edit_outlined,
                            color: Color(0xFF236B45),
                          ),
                          SizedBox(width: 10),
                          Text('Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(
                            Icons.delete_outline,
                            color: Colors.red,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Delete',
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 15),
              child: Divider(
                height: 1,
                color: Color(0xFFE8EEE9),
              ),
            ),

            // PHONE NUMBER
            if (student.phoneNumber.isNotEmpty) ...[
              Row(
                children: [
                  const Icon(
                    Icons.phone_outlined,
                    size: 19,
                    color: Color(0xFF43845D),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      student.phoneNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF425449),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],

            // COURSE
            Row(
              children: [
                const Icon(
                  Icons.school_outlined,
                  size: 19,
                  color: Color(0xFF43845D),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    student.course,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF425449),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // YEAR LEVEL
            Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  size: 19,
                  color: Color(0xFF43845D),
                ),
                const SizedBox(width: 10),
                Text(
                  student.yearLevel,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF425449),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ===============================
  // MAIN INTERFACE
  // ===============================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        title: const Row(
          children: [
            Icon(
              Icons.school_rounded,
              size: 27,
            ),
            SizedBox(width: 12),
            Text(
              'Student Manager',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: isLoading || isSaving ? null : loadStudents,
            icon: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF236B45),
              ),
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 850),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 26,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Dashboard',
                        style: TextStyle(
                          fontSize: 27,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF183D2A),
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        'Manage and organize your student information.',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      const SizedBox(height: 25),

                      // TOTAL STUDENTS

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF236B45),
                              Color(0xFF174B32),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF236B45)
                                  .withValues(alpha: 0.15),
                              blurRadius: 15,
                              offset: const Offset(0, 7),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: const Icon(
                                Icons.groups_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),

                            const SizedBox(width: 18),

                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'TOTAL STUDENTS',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 1.2,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  '${students.length}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 34,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                Text(
                                  students.length == 1
                                      ? 'Registered student'
                                      : 'Registered students',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.8),
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 30),

                      // ALL STUDENTS HEADER

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Student Records',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF183D2A),
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE5F1E8),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              '${students.length} records',
                              style: const TextStyle(
                                color: Color(0xFF236B45),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // DYNAMIC LIST

                      Expanded(
                        child: students.isEmpty
                            ? Center(
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(35),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(
                                      color: const Color(0xFFE4ECE5),
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(20),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFEAF4ED),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.folder_open_outlined,
                                          size: 42,
                                          color: Color(0xFF43845D),
                                        ),
                                      ),

                                      const SizedBox(height: 18),

                                      const Text(
                                        'No student records yet',
                                        style: TextStyle(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF183D2A),
                                        ),
                                      ),

                                      const SizedBox(height: 7),

                                      Text(
                                        'Start by adding your first student.',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.grey.shade600,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                            : ListView.builder(
                                itemCount: students.length,
                                itemBuilder: (context, index) {
                                  return buildStudentCard(
                                    students[index],
                                  );
                                },
                              ),
                      ),

                      if (isSaving) ...[
                        const SizedBox(height: 10),
                        const LinearProgressIndicator(
                          color: Color(0xFF236B45),
                          backgroundColor: Color(0xFFE5F1E8),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

      // ADD STUDENT BUTTON

      floatingActionButton: FloatingActionButton.extended(
        onPressed: isLoading || isSaving
            ? null
            : () => showStudentForm(),
        elevation: 3,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Add Student',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
