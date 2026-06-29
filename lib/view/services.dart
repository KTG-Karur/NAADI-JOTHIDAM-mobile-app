// view/services.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';

class Services extends StatefulWidget {
  const Services({super.key});

  @override
  State<Services> createState() => _ServicesState();
}

class _ServicesState extends State<Services> {
  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Translations
  String _getAppBarTitle() {
    return _isEnglish ? "Our Services" : "எங்கள் சேவைகள்";
  }

  String _getSivamayamTitle() {
    return _isEnglish ? "Sivamayam" : "சிவமயம்";
  }

  String _getSivamayamSubtitle() {
    return _isEnglish
        ? "You will get solutions to all your problems"
        : "உங்கள் எல்லா பிரச்சினைகளுக்கும் தீர்வு கிடைக்கும்";
  }

  String _getLifeProblemsTitle() {
    return _isEnglish ? "Life Problems" : "வாழ்க்கை பிரச்சினைகள்";
  }

  String _getSolutionsTitle() {
    return _isEnglish
        ? "Solutions for Life Problems"
        : "வாழ்க்கை பிரச்சினைகளுக்கான தீர்வுகள்";
  }

  String _getLoveMarriageTitle() {
    return _isEnglish
        ? "Solutions towards love and marriage related problems"
        : "காதல் மற்றும் திருமணம் சார்ந்த பிரச்சினைகளுக்கான தீர்வுகள்";
  }

  String _getProfessionTitle() {
    return _isEnglish
        ? "Profession & Business Problems"
        : "தொழில் & வணிக பிரச்சினைகள்";
  }

  String _getFamilyProblemsTitle() {
    return _isEnglish ? "Family Problems" : "குடும்ப பிரச்சினைகள்";
  }

  String _getLegalTitle() {
    return _isEnglish ? "Legal Issues Resolution" : "சட்ட பிரச்சினைகள் தீர்வு";
  }

  String _getLifePartnerTitle() {
    return _isEnglish ? "Life Partner Problems" : "வாழ்க்கை துணை பிரச்சினைகள்";
  }

  String _getAllSolutionsTitle() {
    return _isEnglish
        ? "Solutions Towards All Problems"
        : "அனைத்து பிரச்சினைகளுக்கான தீர்வுகள்";
  }

  String _getBestServiceTitle() {
    return _isEnglish ? "Our Best Service" : "எங்கள் சிறந்த சேவை";
  }

  String _getBestServiceSubtitle() {
    return _isEnglish
        ? "Permanent solutions from your Nadi Astrologer"
        : "உங்கள் நாடி ஜோதிடரிடமிருந்து நிரந்தர தீர்வுகள்";
  }

  String _getBookConsultationText() {
    return _isEnglish
        ? "Book Consultation Now"
        : "இப்போது ஆலோசனை பதிவு செய்யுங்கள்";
  }

  String _getCallNowText() {
    return _isEnglish ? "Call Now" : "இப்போது அழைக்கவும்";
  }

  String _getCancelText() {
    return _isEnglish ? "Cancel" : "ரத்து செய்";
  }

  String _getBookConsultationTitle() {
    return _isEnglish ? "Book Consultation" : "ஆலோசனை பதிவு";
  }

  String _getCallUsText() {
    return _isEnglish
        ? "Call us to book your consultation"
        : "உங்கள் ஆலோசனையை பதிவு செய்ய எங்களை அழைக்கவும்";
  }

  String _getConsultationRequestText() {
    return _isEnglish
        ? "Consultation request sent!"
        : "ஆலோசனை கோரிக்கை அனுப்பப்பட்டது!";
  }

  // Life Problems Items
  List<String> _getLifeProblemsItems() {
    const englishItems = [
      "Love",
      "Marriage",
      "Relationships",
      "Business",
      "Work",
      "Family conflict",
      "Childlessness",
      "Property problem",
    ];
    const tamilItems = [
      "காதல்",
      "திருமணம்",
      "உறவுகள்",
      "வணிகம்",
      "வேலை",
      "குடும்ப மோதல்",
      "குழந்தையின்மை",
      "சொத்து பிரச்சனை",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Solutions Items
  List<String> _getSolutionsItems() {
    const englishItems = [
      "For being cheated in love",
      "To get back lost life",
      "Losing trust in each other",
    ];
    const tamilItems = [
      "காதலில் ஏமாற்றப்பட்டதற்கு",
      "இழந்த வாழ்க்கையை மீட்க",
      "ஒருவரையொருவர் நம்பிக்கை இழத்தல்",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Love Marriage Items
  List<String> _getLoveMarriageItems() {
    const englishItems = [
      "Delay in marriage",
      "Marriage with love and parental consent",
      "Inter-caste marriage",
    ];
    const tamilItems = [
      "திருமணத்தில் தாமதம்",
      "காதல் மற்றும் பெற்றோர் சம்மதத்துடன் திருமணம்",
      "இனter-சாதி திருமணம்",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Profession Items
  List<String> _getProfessionItems() {
    const englishItems = [
      "Suitable Job",
      "Promotion delay",
      "Problems at profession",
      "Rejection from Job",
      "Loss in Business",
      "Choosing a Suitable Business",
      "Lack of Business Growth",
    ];
    const tamilItems = [
      "பொருத்தமான வேலை",
      "பதவி உயர்வு தாமதம்",
      "தொழிலில் பிரச்சினைகள்",
      "வேலையில் நிராகரிப்பு",
      "வணிகத்தில் இழப்பு",
      "பொருத்தமான தொழிலைத் தேர்ந்தெடுப்பது",
      "வணிக வளர்ச்சி இல்லாமை",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Family Items
  List<String> _getFamilyItems() {
    const englishItems = [
      "Disputes with relatives",
      "Family separation",
      "Family honor issues",
      "Constant fights",
    ];
    const tamilItems = [
      "உறவினர்களுடன் தகராறுகள்",
      "குடும்பப் பிரிவு",
      "குடும்ப க honor பிரச்சினைகள்",
      "தொடர்ச்சியான சண்டைகள்",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Legal Items
  List<String> _getLegalItems() {
    const englishItems = [
      "Court Case, litigations and disputes Resolution",
      "Court Case litigations and disputes Prediction",
      "Backlog of Court Cases, litigations and disputes",
      "Favorable Case, litigations and disputes Verdict",
    ];
    const tamilItems = [
      "நீதிமன்ற வழக்கு, வழக்குகள் மற்றும் தகராறுகள் தீர்வு",
      "நீதிமன்ற வழக்கு, வழக்குகள் மற்றும் தகராறுகள் கணிப்பு",
      "நீதிமன்ற வழக்குகளின் பின்னடைவு",
      "சாதகமான வழக்கு தீர்ப்பு",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Life Partner Items
  List<String> _getLifePartnerItems() {
    const englishItems = [
      "Is your partner cheating you?",
      "Astrological solutions towards love",
      "Strengthen your bond",
      "Is there a rift and lack of trust in your relationship?",
    ];
    const tamilItems = [
      "உங்கள் துணை உங்களை ஏமாற்றுகிறாரா?",
      "காதலுக்கான ஜோதிட தீர்வுகள்",
      "உங்கள் பந்தத்தை வலுப்படுத்துங்கள்",
      "உங்கள் உறவில் விரிசல் மற்றும் நம்பிக்கை இல்லையா?",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // All Solutions Items
  List<String> _getAllSolutionsItems() {
    const englishItems = [
      "Solutions to love problems",
      "Solutions to family problems",
      "Solutions to financial problems",
      "Solutions to unemployment / work problems",
      "Solutions to health problems",
      "Solutions to career problems",
      "Solutions to infertility problems",
    ];
    const tamilItems = [
      "காதல் பிரச்சினைகளுக்கான தீர்வுகள்",
      "குடும்ப பிரச்சினைகளுக்கான தீர்வுகள்",
      "நிதி பிரச்சினைகளுக்கான தீர்வுகள்",
      "வேலையின்மை / வேலை பிரச்சினைகளுக்கான தீர்வுகள்",
      "உடல்நல பிரச்சினைகளுக்கான தீர்வுகள்",
      "வாழ்க்கை பிரச்சினைகளுக்கான தீர்வுகள்",
      "மலட்டுத்தன்மை பிரச்சினைகளுக்கான தீர்வுகள்",
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Best Service Items
  List<Map<String, String>> _getBestServiceItems() {
    const englishItems = [
      {
        "title": "Husband-wife problems:",
        "desc":
            "The solution in our astrology helps husband and wife live together in peace and harmony.",
      },
      {
        "title": "Love Problems Solved:",
        "desc":
            "Astrology helps protect relationships from love-related issues that create differences between couples.",
      },
      {
        "title": "Solutions towards Marriage Problems:",
        "desc":
            "Marriage-related problems can be resolved before and after marriage through Nadi Astrology.",
      },
      {
        "title": "Divorce Problems:",
        "desc":
            "Divorce and family problems can be resolved, relationships strengthened, and differences settled for a better life.",
      },
      {
        "title": "Work and Business Problems:",
        "desc":
            "For job growth and business progress, approach Nadi Astrology for guidance and solutions.",
      },
      {
        "title": "Problems with Children:",
        "desc":
            "Parents concerned about children's behaviour and future success can consult the Nadi Astrologer.",
      },
    ];
    const tamilItems = [
      {
        "title": "கணவன்-மனைவி பிரச்சினைகள்:",
        "desc":
            "எங்கள் ஜோதிடத்தில் உள்ள தீர்வு கணவன்-மனைவி அமைதியாகவும் இணக்கமாகவும் வாழ உதவுகிறது.",
      },
      {
        "title": "காதல் பிரச்சினைகள் தீர்ந்தன:",
        "desc":
            "ஜோதிடம் தம்பதிகளிடையே வேறுபாடுகளை உருவாக்கும் காதல் தொடர்பான பிரச்சினைகளிலிருந்து உறவுகளைப் பாதுகாக்க உதவுகிறது.",
      },
      {
        "title": "திருமண பிரச்சினைகளுக்கான தீர்வுகள்:",
        "desc":
            "திருமணம் தொடர்பான பிரச்சினைகளை நாடி ஜோதிடம் மூலம் திருமணத்திற்கு முன்னும் பின்னும் தீர்க்க முடியும்.",
      },
      {
        "title": "விவாகரத்து பிரச்சினைகள்:",
        "desc":
            "விவாகரத்து மற்றும் குடும்ப பிரச்சினைகள் தீர்க்கப்படலாம், உறவுகள் வலுப்படுத்தப்படலாம், மேலும் சிறந்த வாழ்க்கைக்கான வேறுபாடுகள் தீர்க்கப்படலாம்.",
      },
      {
        "title": "வேலை மற்றும் வணிக பிரச்சினைகள்:",
        "desc":
            "வேலை வளர்ச்சி மற்றும் வணிக முன்னேற்றத்திற்காக, வழிகாட்டுதல் மற்றும் தீர்வுகளுக்காக நாடி ஜோதிடத்தை அணுகவும்.",
      },
      {
        "title": "குழந்தைகளின் பிரச்சினைகள்:",
        "desc":
            "குழந்தைகளின் நடத்தை மற்றும் எதிர்கால வெற்றியைப் பற்றி கவலைப்படும் பெற்றோர்கள் நாடி ஜோதிடரை அணுகலாம்.",
      },
    ];
    return _isEnglish ? englishItems : tamilItems;
  }

  // Working image URLs (using reliable sources)
  String _getSivamayamImage() {
    return "https://naadiastrologyonline.com/wp-content/uploads/2023/08/008.jpg";
  }

  String _getLifeProblemsImage() {
    return "https://cdn.pixabay.com/photo/2017/08/06/12/06/people-2591874_640.jpg";
  }

  String _getSolutionsImage() {
    return "https://cdn.pixabay.com/photo/2016/11/08/05/12/meditation-1807515_640.jpg";
  }

  String _getLoveMarriageImage() {
    return "https://cdn.pixabay.com/photo/2016/01/19/17/37/couple-1149674_640.jpg";
  }

  String _getProfessionImage() {
    return "https://cdn.pixabay.com/photo/2015/01/08/18/29/entrepreneur-593358_640.jpg";
  }

  String _getFamilyImage() {
    return "https://cdn.pixabay.com/photo/2017/08/01/08/02/family-2562773_640.jpg";
  }

  String _getLegalImage() {
    return "https://cdn.pixabay.com/photo/2014/07/17/17/22/lawyer-395153_640.jpg";
  }

  String _getLifePartnerImage() {
    return "https://cdn.pixabay.com/photo/2016/03/09/09/30/couple-1246045_640.jpg";
  }

  String _getAllSolutionsImage() {
    return "https://cdn.pixabay.com/photo/2017/08/30/17/12/mandala-2698288_640.jpg";
  }

  String _getBestServiceImage() {
    return "https://cdn.pixabay.com/photo/2015/07/17/22/43/astrology-851645_640.jpg";
  }

  String _getNadiBannerImage() {
    return "https://naadiastrologyonline.com/wp-content/uploads/2023/08/008.jpg";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: Obx(
          () => Text(
            _getAppBarTitle(),
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontSize: 18.sp,
            ),
          ),
        ),
        backgroundColor: Colors.red.shade900,
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(
        () => SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Sivamayam Header with Image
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
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Image.network(
                        _getSivamayamImage(),
                        height: 80.h,
                        width: 80.w,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 80.h,
                            width: 80.w,
                            decoration: BoxDecoration(
                              color: Colors.white24,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              Icons.spa,
                              color: Colors.white,
                              size: 40.sp,
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getSivamayamTitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      _getSivamayamSubtitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: Colors.white70,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              /// Life Problems Section
              _buildSectionCard(
                title: _getLifeProblemsTitle(),
                icon: Icons.psychology,
                imageUrl: _getLifeProblemsImage(),
                items: _getLifeProblemsItems(),
              ),

              SizedBox(height: 12.h),

              /// Solutions for Life Problems
              _buildSectionCard(
                title: _getSolutionsTitle(),
                icon: Icons.healing,
                imageUrl: _getSolutionsImage(),
                items: _getSolutionsItems(),
              ),

              SizedBox(height: 12.h),

              /// Solutions towards love and marriage
              _buildSectionCard(
                title: _getLoveMarriageTitle(),
                icon: Icons.favorite,
                imageUrl: _getLoveMarriageImage(),
                items: _getLoveMarriageItems(),
              ),

              SizedBox(height: 12.h),

              /// Profession & Business Problems
              _buildSectionCard(
                title: _getProfessionTitle(),
                icon: Icons.business_center,
                imageUrl: _getProfessionImage(),
                items: _getProfessionItems(),
              ),

              SizedBox(height: 12.h),

              /// Family Problems
              _buildSectionCard(
                title: _getFamilyProblemsTitle(),
                icon: Icons.family_restroom,
                imageUrl: _getFamilyImage(),
                items: _getFamilyItems(),
              ),

              SizedBox(height: 12.h),

              /// Legal Issues Resolution
              _buildSectionCard(
                title: _getLegalTitle(),
                icon: Icons.gavel,
                imageUrl: _getLegalImage(),
                items: _getLegalItems(),
              ),

              SizedBox(height: 12.h),

              /// Life Partner Problems
              _buildSectionCard(
                title: _getLifePartnerTitle(),
                icon: Icons.people,
                imageUrl: _getLifePartnerImage(),
                items: _getLifePartnerItems(),
              ),

              SizedBox(height: 12.h),

              /// Solutions Towards All Problems
              _buildSectionCard(
                title: _getAllSolutionsTitle(),
                icon: Icons.workspace_premium,
                imageUrl: _getAllSolutionsImage(),
                items: _getAllSolutionsItems(),
              ),

              SizedBox(height: 16.h),

              /// Our Best Service - Permanent Solutions
              Container(
                width: double.infinity,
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
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12.r),
                          child: Image.network(
                            _getBestServiceImage(),
                            height: 50.h,
                            width: 50.w,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 50.h,
                                width: 50.w,
                                decoration: BoxDecoration(
                                  color: Colors.red.shade100,
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Icon(
                                  Icons.person,
                                  color: Colors.red,
                                  size: 30.sp,
                                ),
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            _getBestServiceTitle(),
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      _getBestServiceSubtitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 13.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    /// Nadi Jothidam Banner
                    Container(
                      height: 120.h,
                      width: double.infinity,
                      margin: EdgeInsets.only(bottom: 12.h),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12.r),
                        image: DecorationImage(
                          image: NetworkImage(_getNadiBannerImage()),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],
                            begin: Alignment.bottomLeft,
                            end: Alignment.topRight,
                          ),
                        ),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: EdgeInsets.all(8.w),
                            child: Text(
                              _getSivamayamTitle(),
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    ..._getBestServiceItems()
                        .map(
                          (item) => _buildBestServiceItem(
                            item["title"]!,
                            item["desc"]!,
                          ),
                        )
                        .toList(),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              /// Call to Action Button
              Container(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _showBookingDialog();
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
                    _getBookConsultationText(),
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
      ),
    );
  }

  /// Section Card Builder with Image
  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required String imageUrl,
    required List<String> items,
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
          /// Image and Title Row
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.r),
                child: Image.network(
                  imageUrl,
                  height: 50.h,
                  width: 50.w,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 50.h,
                      width: 50.w,
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Icon(icon, color: Colors.red, size: 25.sp),
                    );
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                  softWrap: true,
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: items.map((item) {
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
        ],
      ),
    );
  }

  /// Best Service Item Builder
  Widget _buildBestServiceItem(String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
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
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "$title ",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  TextSpan(
                    text: description,
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Show Booking Dialog
  void _showBookingDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Text(
          _getBookConsultationTitle(),
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.phone, color: Colors.red, size: 50.sp),
            SizedBox(height: 10.h),
            Text(_getCallUsText(), style: GoogleFonts.poppins()),
            SizedBox(height: 10.h),
            Text(
              "+91 123 456 7890",
              style: GoogleFonts.poppins(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(_getCancelText(), style: GoogleFonts.poppins()),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(_getConsultationRequestText()),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text(
              _getCallNowText(),
              style: GoogleFonts.poppins(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
