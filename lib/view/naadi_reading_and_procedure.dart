// view/naadi_reading_and_procedure.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class NaadiReadingAndProcedure extends StatefulWidget {
  const NaadiReadingAndProcedure({super.key});

  @override
  State<NaadiReadingAndProcedure> createState() => _NaadiReadingAndProcedureState();
}

class _NaadiReadingAndProcedureState extends State<NaadiReadingAndProcedure> {
  bool _isKarmaExpanded = true;
  bool _isStep1Expanded = false;
  bool _isStep2Expanded = false;
  bool _isStep3Expanded = false;
  bool _isDetailedProcessExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Naadi Reading & Procedure",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            fontSize: 18.sp,
          ),
        ),
        backgroundColor: Colors.red,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Header Card
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade700, Colors.red.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(Icons.menu_book, size: 40.sp, color: Colors.white),
                  SizedBox(height: 10.h),
                  Text(
                    "NAADI READING",
                    style: GoogleFonts.poppins(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "Ancient Palm Leaf Manuscripts",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            /// Introduction Section
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.red, size: 22.sp),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          "Nadi Reading Procedure",
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Nadi Reading Procedure involves the native's careful attention during the session, answering questions (only YES/NO) accurately to obtain the first Nadi. The process starts with selecting the specific original palm-leaf manuscript (Olai Chuvadi) relating to an individual, which may take 2–3 hours or even days. Customers may need reference to 5–6 palm leaves to locate the correct one.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            /// KARMA Section
            _buildExpandableSection(
              title: "KARMA",
              icon: Icons.psychology,
              isExpanded: _isKarmaExpanded,
              onTap: () {
                setState(() {
                  _isKarmaExpanded = !_isKarmaExpanded;
                });
              },
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Each leaf contains facts about the person such as their name, spouse's name, parents' names, number of siblings, birth order, and other specific details called Sakshis or witnesses. The customer confirms or denies these facts without revealing them in advance. If a leaf does not match, the next one is examined until the correct palm leaf with complete information is found.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Text(
                      "Note: In some cases, a person may not get their palm leaf, meaning their time for reading hasn't arrived. Periodically, new bundles arrive from the Head Office, so individuals may get their Nadi in subsequent attempts. No fees are charged if the palm leaf is not found, although considerable time is spent in tracing it.",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: Colors.orange.shade800,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            /// Step 1 Section
            _buildExpandableSection(
              title: "Step 1: Search for Palm Leaf Bundles",
              icon: Icons.search,
              isExpanded: _isStep1Expanded,
              onTap: () {
                setState(() {
                  _isStep1Expanded = !_isStep1Expanded;
                });
              },
              content: Text(
                "Expert Nadi readers in India physically search for your palm leaf bundle(s) using your thumbprint (right for men, left for women) and country of birth. Thumb impressions are categorized into 108 types to identify potential bundles. 1–3 bundles are selected that may contain your individual leaf.",
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  color: Colors.grey.shade700,
                  height: 1.6,
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// Step 2 Section
            _buildExpandableSection(
              title: "Step 2: Matching Your Palm Leaf (Indexing)",
              icon: Icons.fingerprint,
              isExpanded: _isStep2Expanded,
              onTap: () {
                setState(() {
                  _isStep2Expanded = !_isStep2Expanded;
                });
              },
              content: Text(
                "Once a bundle is found, the matching process begins via a live video call with an interpreter. Each palm leaf represents a life; statements like 'you are married' are read. If correct, reading continues; if not, the next leaf is used. Matching continues until your name, parents' names, and date of birth are confirmed, identifying your individual palm leaf, written by a Maharishi 3,000 years ago.",
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  color: Colors.grey.shade700,
                  height: 1.6,
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// Step 3 Section
            _buildExpandableSection(
              title: "Step 3: Reading Predictions of the Palm Leaf",
              icon: Icons.auto_stories,
              isExpanded: _isStep3Expanded,
              onTap: () {
                setState(() {
                  _isStep3Expanded = !_isStep3Expanded;
                });
              },
              content: Text(
                "Based on your identified leaf, the Nadi reading provides insights into your life, including health, relationships, family, career, finances, past life experiences, karma, and remedies. The reading is conducted via live video call with the same reader and interpreter and is recorded so you can revisit it anytime.",
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  color: Colors.grey.shade700,
                  height: 1.6,
                ),
              ),
            ),

            SizedBox(height: 12.h),

            /// Detailed Process Section
            _buildExpandableSection(
              title: "Detailed Process & Important Information",
              icon: Icons.description,
              isExpanded: _isDetailedProcessExpanded,
              onTap: () {
                setState(() {
                  _isDetailedProcessExpanded = !_isDetailedProcessExpanded;
                });
              },
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoCard(
                    title: "Thumb Impression Analysis",
                    content: "When the thumb impression is identified, it is analyzed by the Naadi reader in the library. Every individual's lines and patterns are unique, making duplication impossible. The vertical lines are classified into 108 types that determine the square measurement. In the palm leaf manuscripts, this square measurement acts as a code that helps locate the correct leaf from the library collections.",
                  ),
                  _buildInfoCard(
                    title: "Bundle & Leaf Structure",
                    content: "Each thumb category generally contains 5 to 6 bundles, and each bundle has about 50 to 100 leaves. A single leaf may belong to an individual; however, identifying that specific leaf is a meticulous and time-consuming process.",
                  ),
                  _buildInfoCard(
                    title: "Verification Process",
                    content: "The reader scans the initial bundle and reads a report to verify its authenticity. If it does not match, a second reading is done for confirmation. If the report does not correspond to the individual, the reader removes those leaves and continues searching through the next bundles. Thus, it becomes clear that the process must continue leaf by leaf, carefully examining every detail until the right leaf is found.",
                  ),
                  _buildInfoCard(
                    title: "Time & Patience Required",
                    content: "To speed up this process, complete cooperation and patience are required from the seeker, as it may take several weeks or even months. This identification leaf, also known as the 'General Kaandam,' serves as the master leaf from which other relevant chapters for the individual are derived.",
                  ),
                  _buildInfoCard(
                    title: "The Final Kaandam",
                    content: "The final Kaandam provides temporary predictions and outlines the twelve houses in the birth chart. It further expands the predictions about the individual's life based on this birth chart, and the remaining eleven leaves are read according to the person's questions and interests.",
                  ),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sage Agasthiya's Wisdom",
                          style: GoogleFonts.poppins(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade700,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          "The great sage Agasthiya emphasizes that one must free themselves from the sins of previous births. He explains the importance of performing remedial measures (Parikarams) and assesses their effectiveness in reducing the intensity of such sins. When these remedies are performed with full dedication and without deviation, the sage assures that the expected outcomes will certainly manifest. The alternate procedures mentioned in separate chapters, called 'Shanti' and 'Deekasha,' further explain these sacred practices. After identifying the correct code, predictions are generally revealed over several months.",
                          style: GoogleFonts.poppins(
                            fontSize: 12.sp,
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.orange.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Text(
                      "Important Note: After a few attempts, if the individual is unable to recognize their own leaf or identification page, it indicates that their code is lost, and they are destined to search for it again in the future stage of their life.",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.orange.shade800,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            /// Book Consultation Button
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Navigate to consultation booking
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25.r),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
                child: Text(
                  "Book Your Nadi Reading Now",
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required IconData icon,
    required bool isExpanded,
    required VoidCallback onTap,
    required Widget content,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16.r),
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Icon(icon, color: Colors.red, size: 22.sp),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 15.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    color: Colors.red,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 16.w),
              child: content,
            ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required String content,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.circle, color: Colors.red, size: 8.sp),
              SizedBox(width: 8.w),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.red.shade700,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              color: Colors.grey.shade700,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}