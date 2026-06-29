// view/homam.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Homam extends StatefulWidget {
  const Homam({super.key});

  @override
  State<Homam> createState() => _HomamState();
}

class _HomamState extends State<Homam> {
  bool _isHomamExpanded = true;
  bool _isRitualExpanded = false;
  bool _isRemediesExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "Homam & Remedies",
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
                  Icon(Icons.local_fire_department, size: 40.sp, color: Colors.white),
                  SizedBox(height: 10.h),
                  Text(
                    "HOMAM & REMEDIES",
                    style: GoogleFonts.poppins(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "Sacred Rituals for Spiritual Healing",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            /// Homam Section
            _buildExpandableSection(
              title: "Homam",
              icon: Icons.local_fire_department,
              isExpanded: _isHomamExpanded,
              onTap: () {
                setState(() {
                  _isHomamExpanded = !_isHomamExpanded;
                });
              },
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Homam is a sacred ritual discovered by sages (Maharishis) and Siddhas through their profound spiritual wisdom. The purpose of performing a Homam is to remove obstacles in a person's life, including family issues, career problems, marital and love difficulties, domestic struggles, and other challenges. It provides guidance, blessings, and removes karmic obstacles, ensuring health, wealth, and happiness.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Homam Ritual",
                    style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "The ritual involves creating Yaga Kundams (sacrificial fires) and performing offerings through nine types of sacred procedures. Only trained Brahmins skilled in Saptarishi traditions and mantras can conduct these rituals. Homams are categorized into Siddha Homam and Human Homam, with Siddha Homam yielding the greatest results.",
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

            /// Types of Homam Section
            _buildExpandableSection(
              title: "Types of Homam & Poojas",
              icon: Icons.celebration,
              isExpanded: _isRitualExpanded,
              onTap: () {
                setState(() {
                  _isRitualExpanded = !_isRitualExpanded;
                });
              },
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildRitualCard(
                    title: "Sudarshana Homam",
                    description: "Performed to overcome adharma and uphold dharma. Protects against evil intentions, jealousy, the evil eye, negative actions, secret malefic influences, and curses.",
                    icon: Icons.shield,
                  ),
                  _buildRitualCard(
                    title: "Shakti Narayana Pooja",
                    description: "Helps remove career stagnation, lack of progress, low confidence, debts, and business obstacles, enabling wealth and success.",
                    icon: Icons.work,
                  ),
                  _buildRitualCard(
                    title: "Dhanvanthiri Yagam",
                    description: "Performed to remove ailments and ensure long life, health, and prosperity, worshipping Lord Dhanvanthiri and chanting mantras.",
                    icon: Icons.health_and_safety,
                  ),
                  _buildRitualCard(
                    title: "Mahalakshmi Pooja",
                    description: "Helps individuals gain wealth, prosperity, and abundance, especially if hard work is not yielding financial results.",
                    icon: Icons.attach_money,
                  ),
                  _buildRitualCard(
                    title: "Siddhar Pooja",
                    description: "Usually performed on Pournami (full moon) days for removing obstacles, receiving blessings from the Ashtama Shaktis, and achieving prosperity.",
                    icon: Icons.auto_awesome,
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            /// Nadi Remedies Section
            _buildExpandableSection(
              title: "Nadi Remedies (Parikaram)",
              icon: Icons.healing,
              isExpanded: _isRemediesExpanded,
              onTap: () {
                setState(() {
                  _isRemediesExpanded = !_isRemediesExpanded;
                });
              },
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Parikaram refers to remedies that remove life problems, obstacles, and sufferings. These remedies are based on past-life karma and are documented in ancient palm-leaf manuscripts (Olai Suvadis) by Siddhas and Maharishis.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 16.h),

                  /// Common Remedies List
                  Text(
                    "Common Remedies Include:",
                    style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      "Medical expenses for family members",
                      "Chronic illnesses",
                      "Business losses",
                      "Family disputes",
                      "Legal issues and property disputes",
                      "Frequent accidents or financial problems",
                      "Suicidal thoughts",
                      "Puthradosham (child-related dosha)",
                      "Children-related issues",
                      "Marriage obstacles",
                      "Divorce-related issues",
                      "Frequent relocations",
                      "Income obstacles",
                      "Family-related distress",
                    ].map((item) {
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Text(
                          item,
                          style: GoogleFonts.poppins(
                            fontSize: 11.sp,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    "Nadi Remedies",
                    style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    "These remedies prescribed by Siddhas and Maharishis in ancient manuscripts, when performed properly, bring positive results and blessings from the divine. All efforts and expenses offered to God will never go in vain and yield assured benefits.",
                    style: GoogleFonts.poppins(
                      fontSize: 13.sp,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),

                  SizedBox(height: 16.h),

                  Text(
                    "Methods of Remedies (Parikaram)",
                    style: GoogleFonts.poppins(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.red.shade700,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  _buildBulletPoint("Agamas: Following prescribed rituals and procedures according to sacred scriptures."),
                  _buildBulletPoint("Visiting Parikaram Sites: Performing remedies at holy or designated locations."),
                  _buildBulletPoint("Gemology (Ratna Sastras): Using gemstones according to astrological guidance."),

                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Text(
                      "The remedies mentioned in these texts are highly effective and bring positive results to humanity. Any offerings or expenses done in devotion to God will never go in vain and will surely yield benefits.",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.red.shade800,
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
                  "Book Consultation Now",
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
                        fontSize: 16.sp,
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

  Widget _buildRitualCard({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: Colors.white, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 11.sp,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "•",
            style: TextStyle(
              color: Colors.red,
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12.sp,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}