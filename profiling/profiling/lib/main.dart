import 'package:flutter/material.dart';

void main() {
  runApp(const StudentProfileApp());
}

class StudentProfileApp extends StatelessWidget {
  const StudentProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Profile',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const StudentProfileScreen(),
    );
  }
}


// ============================================================
// STUDENT PROFILE DATA
// ============================================================

class StudentProfileData {
  String name;
  String course;
  String description;
  String studentId;
  String yearLevel;
  String email;
  String program;

  String collegeYear;
  String collegeSchool;
  String collegeCourse;

  String seniorHighYear;
  String seniorHighSchool;
  String seniorHighCourse;

  String juniorHighYear;
  String juniorHighSchool;
  String juniorHighCourse;

  String elementaryYear;
  String elementarySchool;
  String elementaryCourse;

  StudentProfileData({
    required this.name,
    required this.course,
    required this.description,
    required this.studentId,
    required this.yearLevel,
    required this.email,
    required this.program,

    required this.collegeYear,
    required this.collegeSchool,
    required this.collegeCourse,

    required this.seniorHighYear,
    required this.seniorHighSchool,
    required this.seniorHighCourse,

    required this.juniorHighYear,
    required this.juniorHighSchool,
    required this.juniorHighCourse,

    required this.elementaryYear,
    required this.elementarySchool,
    required this.elementaryCourse,
  });
}


// ============================================================
// MAIN PROFILE SCREEN
// ============================================================

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() =>
      _StudentProfileScreenState();
}

class _StudentProfileScreenState
    extends State<StudentProfileScreen> {

  StudentProfileData profile = StudentProfileData(
    name: 'HANNA LOREN OBRA',
    course: 'BS COMPUTER SCIENCE',
    description: 'Computer Science Student',
    studentId: '2510739',
    yearLevel: '2nd Year',
    email: 'hannaloren.obra@lorma.edu',
    program: 'BSCS',

    collegeYear: '2025 - PRESENT',
    collegeSchool: 'LORMA COLLEGES',
    collegeCourse: 'BS Computer Science',

    seniorHighYear: '2023 - 2025',
    seniorHighSchool:
        'DMMMSU NLUC - Laboratory High School',
    seniorHighCourse: 'STEM Strand',

    juniorHighYear: '2019 - 2023',
    juniorHighSchool: 'Bacnotan NHS',
    juniorHighCourse: 'Special Science Class',

    elementaryYear: '2013 - 2019',
    elementarySchool: 'Bacnotan Elementary School',
    elementaryCourse: 'Elementary Education',
  );

  // ==========================================================
  // OPEN EDIT PAGE
  // ==========================================================

  Future<void> openEditProfile() async {

    final updatedProfile = await Navigator.push(
      context,

      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          profile: profile,
        ),
      ),
    );

    // ========================================================
    // RECEIVE UPDATED INFORMATION
    // ========================================================

    if (updatedProfile != null &&
        updatedProfile is StudentProfileData) {

      setState(() {
        profile = updatedProfile;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0B0B),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),

              child: Container(
                width: 430,

                decoration: BoxDecoration(
                  color: const Color(0xFF111111),

                  borderRadius:
                      BorderRadius.circular(18),

                  border: Border.all(
                    color: const Color(0xFFD4AF37),
                    width: 1,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black.withOpacity(0.5),
                      blurRadius: 30,
                      offset: const Offset(0, 15),
                    ),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(28),

                  child: Column(
                    mainAxisSize: MainAxisSize.min,

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      // ======================================
                      // HEADER
                      // ======================================

                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        crossAxisAlignment:
                            CrossAxisAlignment.center,

                        children: [

                          const Text(
                            'H.',
                            style: TextStyle(
                              color:
                                  Color(0xFFD4AF37),
                              fontSize: 25,
                              fontWeight:
                                  FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),

                          Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.end,

                            children: const [

                              Text(
                                'STUDENT PROFILE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight:
                                      FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                'LORMA COLLEGES',
                                style: TextStyle(
                                  color:
                                      Color(0xFFD4AF37),
                                  fontSize: 8,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      Container(
                        width: double.infinity,
                        height: 1,
                        color:
                            const Color(0xFFD4AF37),
                      ),

                      const SizedBox(height: 28),

                      // ======================================
                      // PROFILE HEADER
                      // ======================================

                      Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.center,

                        children: [

                          Stack(
                            alignment:
                                Alignment.bottomRight,

                            children: [

                              Container(
                                width: 105,
                                height: 105,

                                decoration:
                                    BoxDecoration(
                                  borderRadius:
                                      BorderRadius
                                          .circular(12),

                                  border: Border.all(
                                    color:
                                        const Color(
                                            0xFFD4AF37),
                                    width: 2,
                                  ),
                                ),

                                padding:
                                    const EdgeInsets
                                        .all(3),

                                child: ClipRRect(
                                  borderRadius:
                                      BorderRadius
                                          .circular(9),

                                  child: Image.asset(
                                    'assets/profile.jpg',
                                    fit: BoxFit.cover,

                                    errorBuilder:
                                        (
                                      context,
                                      error,
                                      stackTrace,
                                    ) {
                                      return const Icon(
                                        Icons
                                            .person_outline,
                                        color:
                                            Color(
                                                0xFFD4AF37),
                                        size: 50,
                                      );
                                    },
                                  ),
                                ),
                              ),

                              Container(
                                width: 28,
                                height: 28,

                                decoration:
                                    BoxDecoration(
                                  color:
                                      const Color(
                                          0xFFD4AF37),

                                  borderRadius:
                                      BorderRadius
                                          .circular(7),

                                  border: Border.all(
                                    color:
                                        const Color(
                                            0xFF111111),
                                    width: 2,
                                  ),
                                ),

                                child: const Icon(
                                  Icons
                                      .verified_outlined,
                                  color: Colors.black,
                                  size: 15,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(width: 20),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  profile.name,

                                  style:
                                      const TextStyle(
                                    color: Colors.white,
                                    fontSize: 21,
                                    fontWeight:
                                        FontWeight.bold,
                                    letterSpacing: 0.7,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Container(
                                  width: 40,
                                  height: 2,
                                  color:
                                      const Color(
                                          0xFFD4AF37),
                                ),

                                const SizedBox(height: 9),

                                Text(
                                  profile.course,

                                  style:
                                      const TextStyle(
                                    color:
                                        Color(
                                            0xFFD4AF37),
                                    fontSize: 10,
                                    fontWeight:
                                        FontWeight.bold,
                                    letterSpacing: 1.5,
                                  ),
                                ),

                                const SizedBox(height: 5),

                                Text(
                                  profile.description,

                                  style:
                                      const TextStyle(
                                    color:
                                        Colors.white54,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),

                      // ======================================
                      // STUDENT INFORMATION
                      // ======================================

                      const Text(
                        'STUDENT INFORMATION',
                        style: TextStyle(
                          color: Color(0xFFD4AF37),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        width: double.infinity,

                        padding:
                            const EdgeInsets.all(10),

                        decoration:
                            BoxDecoration(
                          color:
                              const Color(0xFF181818),

                          borderRadius:
                              BorderRadius.circular(12),

                          border: Border.all(
                            color: Colors.white12,
                          ),
                        ),

                        child: Column(
                          children: [

                            Row(
                              children: [

                                Expanded(
                                  child: ProfileInfo(
                                    icon:
                                        Icons
                                            .badge_outlined,
                                    label:
                                        'STUDENT ID',
                                    value:
                                        profile.studentId,
                                  ),
                                ),

                                Expanded(
                                  child: ProfileInfo(
                                    icon:
                                        Icons
                                            .school_outlined,
                                    label:
                                        'YEAR LEVEL',
                                    value:
                                        profile.yearLevel,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                              height: 18,
                            ),

                            Container(
                              height: 1,
                              color: Colors.white10,
                            ),

                            const SizedBox(
                              height: 18,
                            ),

                            Row(
                              children: [

                                Expanded(
                                  child: ProfileInfo(
                                    icon:
                                        Icons
                                            .email_outlined,
                                    label: 'EMAIL',
                                    value:
                                        profile.email,
                                  ),
                                ),

                                Expanded(
                                  child: ProfileInfo(
                                    icon: Icons
                                        .account_balance_outlined,
                                    label: 'PROGRAM',
                                    value:
                                        profile.program,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ======================================
                      // HISTORY
                      // ======================================

                      const Text(
                        'HISTORY',
                        style: TextStyle(
                          color: Color(0xFFD4AF37),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        width: double.infinity,

                        padding:
                            const EdgeInsets.fromLTRB(
                          14,
                          16,
                          14,
                          10,
                        ),

                        decoration:
                            BoxDecoration(
                          color:
                              const Color(0xFF181818),

                          borderRadius:
                              BorderRadius.circular(12),

                          border: Border.all(
                            color: Colors.white12,
                          ),
                        ),

                        child: Column(
                          children: [

                            EducationHistoryItem(
                              year:
                                  profile.collegeYear,
                              school:
                                  profile.collegeSchool,
                              course:
                                  profile.collegeCourse,
                              icon:
                                  Icons.school_outlined,
                              isFirst: true,
                            ),

                            EducationHistoryItem(
                              year:
                                  profile.seniorHighYear,
                              school:
                                  profile.seniorHighSchool,
                              course:
                                  profile.seniorHighCourse,
                              icon:
                                  Icons
                                      .menu_book_outlined,
                            ),

                            EducationHistoryItem(
                              year:
                                  profile.juniorHighYear,
                              school:
                                  profile.juniorHighSchool,
                              course:
                                  profile.juniorHighCourse,
                              icon:
                                  Icons
                                      .auto_stories_outlined,
                            ),

                            EducationHistoryItem(
                              year:
                                  profile.elementaryYear,
                              school:
                                  profile
                                      .elementarySchool,
                              course:
                                  profile
                                      .elementaryCourse,
                              icon:
                                  Icons
                                      .child_care_outlined,
                              isLast: true,
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ======================================
                      // EDIT PROFILE BUTTON
                      // ======================================

                      SizedBox(
                        width: double.infinity,
                        height: 45,

                        child: ElevatedButton.icon(
                          onPressed:
                              openEditProfile,

                          icon: const Icon(
                            Icons.edit_outlined,
                            size: 17,
                          ),

                          label: const Text(
                            'EDIT PROFILE',

                            style: TextStyle(
                              fontSize: 11,
                              fontWeight:
                                  FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(
                                    0xFFD4AF37),

                            foregroundColor:
                                Colors.black,

                            elevation: 0,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(9),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Center(
                        child: Text(
                          'LORMA COLLEGES • COMPUTER SCIENCE',

                          style: TextStyle(
                            color: Colors.white
                                .withOpacity(0.3),
                            fontSize: 8,
                            letterSpacing: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// ============================================================
// EDIT PROFILE SCREEN
// ============================================================

class EditProfileScreen extends StatefulWidget {
  final StudentProfileData profile;

  const EditProfileScreen({
    super.key,
    required this.profile,
  });

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  late TextEditingController nameController;
  late TextEditingController courseController;
  late TextEditingController descriptionController;

  late TextEditingController studentIdController;
  late TextEditingController yearLevelController;
  late TextEditingController emailController;
  late TextEditingController programController;

  late TextEditingController collegeYearController;
  late TextEditingController collegeSchoolController;
  late TextEditingController collegeCourseController;

  late TextEditingController seniorHighYearController;
  late TextEditingController seniorHighSchoolController;
  late TextEditingController seniorHighCourseController;

  late TextEditingController juniorHighYearController;
  late TextEditingController juniorHighSchoolController;
  late TextEditingController juniorHighCourseController;

  late TextEditingController elementaryYearController;
  late TextEditingController elementarySchoolController;
  late TextEditingController elementaryCourseController;


  @override
  void initState() {
    super.initState();

    nameController =
        TextEditingController(
      text: widget.profile.name,
    );

    courseController =
        TextEditingController(
      text: widget.profile.course,
    );

    descriptionController =
        TextEditingController(
      text: widget.profile.description,
    );

    studentIdController =
        TextEditingController(
      text: widget.profile.studentId,
    );

    yearLevelController =
        TextEditingController(
      text: widget.profile.yearLevel,
    );

    emailController =
        TextEditingController(
      text: widget.profile.email,
    );

    programController =
        TextEditingController(
      text: widget.profile.program,
    );

    collegeYearController =
        TextEditingController(
      text: widget.profile.collegeYear,
    );

    collegeSchoolController =
        TextEditingController(
      text: widget.profile.collegeSchool,
    );

    collegeCourseController =
        TextEditingController(
      text: widget.profile.collegeCourse,
    );

    seniorHighYearController =
        TextEditingController(
      text: widget.profile.seniorHighYear,
    );

    seniorHighSchoolController =
        TextEditingController(
      text: widget.profile.seniorHighSchool,
    );

    seniorHighCourseController =
        TextEditingController(
      text: widget.profile.seniorHighCourse,
    );

    juniorHighYearController =
        TextEditingController(
      text: widget.profile.juniorHighYear,
    );

    juniorHighSchoolController =
        TextEditingController(
      text: widget.profile.juniorHighSchool,
    );

    juniorHighCourseController =
        TextEditingController(
      text: widget.profile.juniorHighCourse,
    );

    elementaryYearController =
        TextEditingController(
      text: widget.profile.elementaryYear,
    );

    elementarySchoolController =
        TextEditingController(
      text: widget.profile.elementarySchool,
    );

    elementaryCourseController =
        TextEditingController(
      text: widget.profile.elementaryCourse,
    );
  }


  @override
  void dispose() {

    nameController.dispose();
    courseController.dispose();
    descriptionController.dispose();

    studentIdController.dispose();
    yearLevelController.dispose();
    emailController.dispose();
    programController.dispose();

    collegeYearController.dispose();
    collegeSchoolController.dispose();
    collegeCourseController.dispose();

    seniorHighYearController.dispose();
    seniorHighSchoolController.dispose();
    seniorHighCourseController.dispose();

    juniorHighYearController.dispose();
    juniorHighSchoolController.dispose();
    juniorHighCourseController.dispose();

    elementaryYearController.dispose();
    elementarySchoolController.dispose();
    elementaryCourseController.dispose();

    super.dispose();
  }


  // ==========================================================
  // SAVE PROFILE
  // ==========================================================

  void saveProfile() {

    final updatedProfile = StudentProfileData(

      name: nameController.text,
      course: courseController.text,
      description:
          descriptionController.text,

      studentId:
          studentIdController.text,

      yearLevel:
          yearLevelController.text,

      email:
          emailController.text,

      program:
          programController.text,

      collegeYear:
          collegeYearController.text,

      collegeSchool:
          collegeSchoolController.text,

      collegeCourse:
          collegeCourseController.text,

      seniorHighYear:
          seniorHighYearController.text,

      seniorHighSchool:
          seniorHighSchoolController.text,

      seniorHighCourse:
          seniorHighCourseController.text,

      juniorHighYear:
          juniorHighYearController.text,

      juniorHighSchool:
          juniorHighSchoolController.text,

      juniorHighCourse:
          juniorHighCourseController.text,

      elementaryYear:
          elementaryYearController.text,

      elementarySchool:
          elementarySchoolController.text,

      elementaryCourse:
          elementaryCourseController.text,
    );

    Navigator.pop(
      context,
      updatedProfile,
    );
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          const Color(0xFF0B0B0B),

      appBar: AppBar(
        backgroundColor:
            const Color(0xFF111111),

        foregroundColor:
            Colors.white,

        elevation: 0,

        title: const Text(
          'EDIT PROFILE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),

        iconTheme: const IconThemeData(
          color: Color(0xFFD4AF37),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(

          child: Center(
            child: Padding(
              padding:
                  const EdgeInsets.all(24),

              child: Container(
                width: 430,

                padding:
                    const EdgeInsets.all(24),

                decoration:
                    BoxDecoration(
                  color:
                      const Color(0xFF111111),

                  borderRadius:
                      BorderRadius.circular(18),

                  border: Border.all(
                    color:
                        const Color(0xFFD4AF37),
                    width: 1,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color:
                          Colors.black
                              .withOpacity(0.5),
                      blurRadius: 30,
                      offset:
                          const Offset(0, 15),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,

                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    const Text(
                      'PROFILE DETAILS',
                      style: TextStyle(
                        color:
                            Color(0xFFD4AF37),
                        fontSize: 10,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 16),

                    EditField(
                      label: 'FULL NAME',
                      controller:
                          nameController,
                      icon:
                          Icons.person_outline,
                    ),

                    EditField(
                      label: 'COURSE',
                      controller:
                          courseController,
                      icon:
                          Icons.school_outlined,
                    ),

                    EditField(
                      label: 'DESCRIPTION',
                      controller:
                          descriptionController,
                      icon:
                          Icons
                              .description_outlined,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'STUDENT INFORMATION',
                      style: TextStyle(
                        color:
                            Color(0xFFD4AF37),
                        fontSize: 10,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 16),

                    EditField(
                      label: 'STUDENT ID',
                      controller:
                          studentIdController,
                      icon:
                          Icons.badge_outlined,
                    ),

                    EditField(
                      label: 'YEAR LEVEL',
                      controller:
                          yearLevelController,
                      icon:
                          Icons
                              .calendar_today_outlined,
                    ),

                    EditField(
                      label: 'EMAIL',
                      controller:
                          emailController,
                      icon:
                          Icons.email_outlined,
                    ),

                    EditField(
                      label: 'PROGRAM',
                      controller:
                          programController,
                      icon:
                          Icons
                              .account_balance_outlined,
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'EDUCATIONAL HISTORY',
                      style: TextStyle(
                        color:
                            Color(0xFFD4AF37),
                        fontSize: 10,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'COLLEGE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    EditField(
                      label: 'YEAR',
                      controller:
                          collegeYearController,
                      icon:
                          Icons
                              .calendar_today_outlined,
                    ),

                    EditField(
                      label: 'SCHOOL',
                      controller:
                          collegeSchoolController,
                      icon:
                          Icons.school_outlined,
                    ),

                    EditField(
                      label: 'COURSE',
                      controller:
                          collegeCourseController,
                      icon:
                          Icons.menu_book_outlined,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'SENIOR HIGH SCHOOL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    EditField(
                      label: 'YEAR',
                      controller:
                          seniorHighYearController,
                      icon:
                          Icons
                              .calendar_today_outlined,
                    ),

                    EditField(
                      label: 'SCHOOL',
                      controller:
                          seniorHighSchoolController,
                      icon:
                          Icons.school_outlined,
                    ),

                    EditField(
                      label: 'STRAND / COURSE',
                      controller:
                          seniorHighCourseController,
                      icon:
                          Icons.menu_book_outlined,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'JUNIOR HIGH SCHOOL',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    EditField(
                      label: 'YEAR',
                      controller:
                          juniorHighYearController,
                      icon:
                          Icons
                              .calendar_today_outlined,
                    ),

                    EditField(
                      label: 'SCHOOL',
                      controller:
                          juniorHighSchoolController,
                      icon:
                          Icons.school_outlined,
                    ),

                    EditField(
                      label: 'PROGRAM / CLASS',
                      controller:
                          juniorHighCourseController,
                      icon:
                          Icons.menu_book_outlined,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'ELEMENTARY',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.bold,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    EditField(
                      label: 'YEAR',
                      controller:
                          elementaryYearController,
                      icon:
                          Icons
                              .calendar_today_outlined,
                    ),

                    EditField(
                      label: 'SCHOOL',
                      controller:
                          elementarySchoolController,
                      icon:
                          Icons.school_outlined,
                    ),

                    EditField(
                      label: 'PROGRAM',
                      controller:
                          elementaryCourseController,
                      icon:
                          Icons.menu_book_outlined,
                    ),

                    const SizedBox(height: 24),

                    // ======================================
                    // SAVE BUTTON
                    // ======================================

                    SizedBox(
                      width:
                          double.infinity,
                      height: 48,

                      child:
                          ElevatedButton.icon(
                        onPressed:
                            saveProfile,

                        icon: const Icon(
                          Icons
                              .save_outlined,
                          size: 18,
                        ),

                        label: const Text(
                          'SAVE CHANGES',

                          style:
                              TextStyle(
                            fontSize: 11,
                            fontWeight:
                                FontWeight.bold,
                            letterSpacing:
                                1.5,
                          ),
                        ),

                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              const Color(
                                  0xFFD4AF37),

                          foregroundColor:
                              Colors.black,

                          elevation: 0,

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(9),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 45,

                      child:
                          OutlinedButton(
                        onPressed: () {
                          Navigator.pop(
                              context);
                        },

                        style:
                            OutlinedButton
                                .styleFrom(
                          foregroundColor:
                              Colors.white,

                          side:
                              const BorderSide(
                            color:
                                Colors.white24,
                          ),

                          shape:
                              RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius
                                    .circular(9),
                          ),
                        ),

                        child: const Text(
                          'CANCEL',
                          style:
                              TextStyle(
                            fontSize: 10,
                            fontWeight:
                                FontWeight.bold,
                            letterSpacing:
                                1.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// ============================================================
// EDIT FIELD
// ============================================================

class EditField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final IconData icon;

  const EditField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:
          const EdgeInsets.only(bottom: 12),

      child: TextField(
        controller: controller,

        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
        ),

        cursorColor:
            const Color(0xFFD4AF37),

        decoration: InputDecoration(
          labelText: label,

          labelStyle:
              const TextStyle(
            color: Colors.white38,
            fontSize: 9,
          ),

          prefixIcon: Icon(
            icon,
            color:
                const Color(0xFFD4AF37),
            size: 17,
          ),

          filled: true,

          fillColor:
              const Color(0xFF181818),

          enabledBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(9),

            borderSide:
                const BorderSide(
              color: Colors.white12,
            ),
          ),

          focusedBorder:
              OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(9),

            borderSide:
                const BorderSide(
              color:
                  Color(0xFFD4AF37),
            ),
          ),
        ),
      ),
    );
  }
}


// ============================================================
// PROFILE INFORMATION
// ============================================================

class ProfileInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfileInfo({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        Container(
          width: 30,
          height: 30,

          decoration: BoxDecoration(
            color:
                const Color(0xFFD4AF37)
                    .withOpacity(0.1),

            borderRadius:
                BorderRadius.circular(7),
          ),

          child: Icon(
            icon,
            color:
                const Color(0xFFD4AF37),
            size: 15,
          ),
        ),

        const SizedBox(width: 9),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(
                label,

                style: const TextStyle(
                  color: Colors.white38,
                  fontSize: 7,
                  fontWeight:
                      FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,
                maxLines: 2,
                overflow:
                    TextOverflow.ellipsis,

                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight:
                      FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


// ============================================================
// EDUCATIONAL HISTORY ITEM
// ============================================================

class EducationHistoryItem
    extends StatelessWidget {

  final String year;
  final String school;
  final String course;
  final IconData icon;
  final bool isFirst;
  final bool isLast;

  const EducationHistoryItem({
    super.key,
    required this.year,
    required this.school,
    required this.course,
    required this.icon,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {

    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,

      children: [

        // =====================================
        // TIMELINE
        // =====================================

        SizedBox(
          width: 35,

          child: Column(
            children: [

              Container(
                width: 30,
                height: 30,

                decoration: BoxDecoration(
                  color: isFirst
                      ? const Color(
                          0xFFD4AF37)
                      : const Color(
                          0xFF242424),

                  shape:
                      BoxShape.circle,

                  border: Border.all(
                    color:
                        const Color(
                            0xFFD4AF37),
                    width: 1,
                  ),
                ),

                child: Icon(
                  icon,

                  size: 15,

                  color: isFirst
                      ? Colors.black
                      : const Color(
                          0xFFD4AF37),
                ),
              ),

              if (!isLast)
                Container(
                  width: 1,
                  height: 48,

                  color:
                      const Color(
                          0xFFD4AF37)
                      .withOpacity(0.35),
                ),
            ],
          ),
        ),

        const SizedBox(width: 12),

        // =====================================
        // EDUCATION DETAILS
        // =====================================

        Expanded(
          child: Padding(
            padding:
                const EdgeInsets.only(
              bottom: 12,
            ),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  year,

                  style:
                      const TextStyle(
                    color:
                        Color(0xFFD4AF37),
                    fontSize: 7,
                    fontWeight:
                        FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  school,

                  style:
                      const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight:
                        FontWeight.bold,
                    letterSpacing: 0.4,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  course,

                  style:
                      const TextStyle(
                    color: Colors.white54,
                    fontSize: 8,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}