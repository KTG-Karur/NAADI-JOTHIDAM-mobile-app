// view/what_is_nadi_astrology.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class WhatIsNadiAstrology extends StatefulWidget {
  const WhatIsNadiAstrology({super.key});

  @override
  State<WhatIsNadiAstrology> createState() => _WhatIsNadiAstrologyState();
}

class _WhatIsNadiAstrologyState extends State<WhatIsNadiAstrology> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Text(
          "What is Nadi Astrology?",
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
                  Icon(Icons.auto_awesome, size: 40.sp, color: Colors.white),
                  SizedBox(height: 10.h),
                  Text(
                    "NADI ASTROLOGY",
                    style: GoogleFonts.poppins(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    "Ancient Wisdom for Modern Life",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 16.h),

            /// Origin Section
            _buildInfoCard(
              icon: Icons.history,
              title: "Origin of Nadi Astrology",
              content: "Nadi Astrology is an ancient Indian astrological system traditionally practiced and preserved in Karur district, Tamil Nadu. This sacred science was created thousands of years ago by great sages and Siddhars, who possessed extraordinary spiritual vision and divine knowledge.",
            ),

            SizedBox(height: 12.h),

            /// Palm Leaf Manuscripts Section
            _buildInfoCard(
              icon: Icons.menu_book,
              title: "Palm Leaf Manuscripts",
              content: "These enlightened sages wrote detailed life predictions on palm leaves, using poetic verses in ancient Tamil. Each palm leaf contains information about a specific individual who would be born in the future. These writings include details such as name, parents' names, place of birth, zodiac sign, physical characteristics, profession, major life events, and future outcomes.",
            ),

            SizedBox(height: 12.h),

            /// Age & Authenticity Section
            _buildHighlightCard(
              title: "Age & Authenticity",
              content: "Nadi Astrology is believed to be more than 2,000 years old, with some traditions suggesting an even older origin. The sages wrote these predictions for the benefit of future generations, ensuring that people could receive divine guidance when needed.",
            ),

            SizedBox(height: 12.h),

            /// The Process Section
            _buildInfoCard(
              icon: Icons.fingerprint,
              title: "The Process",
              content: "The process of Nadi Astrology begins by recording a person's thumb impression, as fingerprints are considered unique indicators of identity. Using this thumb impression, trained Nadi astrologers in Karur district search for the matching palm leaf from thousands of preserved manuscripts. Once the correct leaf is identified, its contents are carefully read and explained in detail.",
            ),

            SizedBox(height: 12.h),

            /// What It Reveals Section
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
                      Icon(Icons.visibility, color: Colors.red, size: 22.sp),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          "What Nadi Astrology Reveals",
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    "Nadi Astrology reveals a person's past life karma, present life challenges, and future possibilities with remarkable accuracy. It provides spiritual awareness, self-understanding, and a deeper connection to one's destiny.",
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
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(color: Colors.red.shade200),
                    ),
                    child: Text(
                      "Through this ancient wisdom, individuals gain not only predictions but also a meaningful understanding of their life journey.",
                      style: GoogleFonts.poppins(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.red.shade800,
                        height: 1.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 12.h),

            /// Key Benefits Section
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
                      Icon(Icons.celebration, color: Colors.red, size: 22.sp),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          "Key Benefits",
                          style: GoogleFonts.poppins(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.red.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  _buildBulletPoint("Reveals past life karma and its impact on present"),
                  _buildBulletPoint("Provides clarity about current life challenges"),
                  _buildBulletPoint("Offers insights into future possibilities"),
                  _buildBulletPoint("Helps understand life purpose and destiny"),
                  _buildBulletPoint("Provides spiritual awareness and self-understanding"),
                  _buildBulletPoint("Offers remedies for life problems"),
                  _buildBulletPoint("Guides towards peace, harmony, and happiness"),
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

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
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
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 13.sp,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlightCard({
    required String title,
    required String content,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.red.shade50, Colors.orange.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.timeline, color: Colors.red, size: 22.sp),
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
            ],
          ),
          SizedBox(height: 12.h),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 13.sp,
              color: Colors.grey.shade700,
              height: 1.6,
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