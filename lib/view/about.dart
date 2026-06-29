// view/about.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';

class About extends StatefulWidget {
  const About({super.key});

  @override
  State<About> createState() => _AboutState();
}

class _AboutState extends State<About> {
  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Translations
  String _getAppBarTitle() =>
      _isEnglish ? "History of Nadi Astrology" : "நாடி ஜோதிடத்தின் வரலாறு";
  String _getMainTitle() => _isEnglish ? "NADI ASTROLOGY" : "நாடி ஜோதிடம்";
  String _getSubtitle() => _isEnglish
      ? "Ancient Wisdom for Modern Life"
      : "நவீன வாழ்க்கைக்கான பண்டைய ஞானம்";

  String _getHistoryTitle() =>
      _isEnglish ? "History of Nadi Astrology" : "நாடி ஜோதிடத்தின் வரலாறு";
  String _getHistoryContent() => _isEnglish
      ? "Nadi Astrology, originating from Vaitheeswaran Koil, is an ancient science that reveals the past, present, and future of individuals through palm-leaf manuscripts called Nadi Olai Suvadis. Thousands of years ago, sages (Rishis) and enlightened beings (Siddhas) recorded details of humans who would live in the future. These manuscripts contain information such as a person's name, place, parents, appearance, physical attributes, and destiny."
      : "வைத்தீஸ்வரன் கோவிலில் தோன்றிய நாடி ஜோதிடம், நாடி ஓலை சுவடிகள் எனப்படும் பனை-இலை கையெழுத்துப் பிரதிகள் மூலம் தனிநபர்களின் கடந்த காலம், நிகழ்காலம் மற்றும் எதிர்காலத்தை வெளிப்படுத்தும் ஒரு பண்டைய அறிவியலாகும். ஆயிரக்கணக்கான ஆண்டுகளுக்கு முன்பு, முனிவர்கள் (ரிஷிகள்) மற்றும் ஞானிகள் (சித்தர்கள்) எதிர்காலத்தில் வாழப்போகும் மனிதர்களின் விவரங்களை பதிவு செய்தனர். இந்த கையெழுத்துப் பிரதிகளில் ஒரு நபரின் பெயர், இடம், பெற்றோர், தோற்றம், உடல் பண்புகள் மற்றும் விதி போன்ற தகவல்கள் உள்ளன.";

  String _getHistoryContent2() => _isEnglish
      ? "Written in ancient Tamil, these manuscripts can be located using a person's thumb impression or name. Each palm leaf provides insights into one's life, including past events, current circumstances, and future predictions. The Nadi leaves, believed to be over 2000 years old, were authored by the Saptarishis and other sages to guide future generations."
      : "பண்டைய தமிழில் எழுதப்பட்ட இந்த கையெழுத்துப் பிரதிகள், ஒரு நபரின் கைரேகை அல்லது பெயரைப் பயன்படுத்தி அமைந்திருக்கும். ஒவ்வொரு பனை ஓலையும் ஒருவரின் வாழ்க்கையைப் பற்றிய நுண்ணறிவுகளை வழங்குகிறது, இதில் கடந்த கால நிகழ்வுகள், தற்போதைய சூழ்நிலைகள் மற்றும் எதிர்கால கணிப்புகள் அடங்கும். 2000 ஆண்டுகளுக்கும் மேலானதாக நம்பப்படும் நாடி ஓலைகள், எதிர்கால சந்ததியினருக்கு வழிகாட்டுவதற்காக சப்தரிஷிகள் மற்றும் பிற முனிவர்களால் எழுதப்பட்டன.";

  String _getShivaTitle() =>
      _isEnglish ? "Shiva Nadi Jyotisiyam" : "சிவ நாடி ஜோதிடம்";
  String _getShivaContent() => _isEnglish
      ? "Shiva Nadi Jyotisiyam is a sacred form of astrology where the content of palm leaves is considered a divine conversation between Lord Shiva and Goddess Parvathi. Initially, these manuscripts were stored in the Saraswati Mahal Library, Thanjavur. During British rule, some leaves were destroyed, while others were auctioned. Nadi astrology is based on the principles of Karma, considering the effects of both good and bad deeds."
      : "சிவ நாடி ஜோதிடம் என்பது ஒரு புனிதமான ஜோதிட வடிவமாகும், இதில் பனை ஓலைகளின் உள்ளடக்கம் சிவபெருமானுக்கும் பார்வதி தேவிக்கும் இடையிலான தெய்வீக உரையாடலாகக் கருதப்படுகிறது. ஆரம்பத்தில், இந்த கையெழுத்துப் பிரதிகள் தஞ்சாவூரின் சரஸ்வதி மஹால் நூலகத்தில் சேமிக்கப்பட்டிருந்தன. பிரிட்டிஷ் ஆட்சியின் போது, சில ஓலைகள் அழிக்கப்பட்டன, மற்றவை ஏலம் விடப்பட்டன. நாடி ஜோதிடம் நல்ல மற்றும் கெட்ட செயல்களின் விளைவுகளைக் கருத்தில் கொண்டு, கர்மாவின் கொள்கைகளை அடிப்படையாகக் கொண்டது.";

  String _getThumbTitle() =>
      _isEnglish ? "Thumb Impression & Reading" : "கைரேகை & வாசிப்பு";
  String _getThumbContent() => _isEnglish
      ? "The practice involves 108 types of thumb impressions divided into 16 divisions. For centuries, it has been preserved and practiced by generations of astrologers. I, Gurujisri Siva Balaguru, have been providing Nadi astrology services for over 15 years in Karur district at Gandhigram, K.V.B Bank upstairs. I trained under the guidance of my Gurus, M. Thyagarajan and M. Ramakrishnan, at the Vaitheeswaran Temple Gurukulam. With divine blessings, I have helped people across the country benefit from these ancient predictions."
      : "இந்த நடைமுறையில் 16 பிரிவுகளாகப் பிரிக்கப்பட்ட 108 வகையான கைரேகைகள் அடங்கும். பல நூற்றாண்டுகளாக, இது ஜோதிடர்களின் தலைமுறைகளால் பாதுகாக்கப்பட்டு நடைமுறைப்படுத்தப்பட்டு வருகிறது. நான், குருஜிஸ்ரீ சிவ பாலகுரு, கரூர் மாவட்டத்தில் காந்திகிராமில், கே.வி.பி வங்கியின் மேல் மாடியில் 15 ஆண்டுகளுக்கும் மேலாக நாடி ஜோதிட சேவைகளை வழங்கி வருகிறேன். நான் வைத்தீஸ்வரன் கோவில் குருகுலத்தில் எனது குருக்களான எம். தியாகராஜன் மற்றும் எம். ராமகிருஷ்ணன் ஆகியோரின் வழிகாட்டுதலின் கீழ் பயிற்சி பெற்றேன். தெய்வீக ஆசீர்வாதங்களுடன், இந்த பண்டைய கணிப்புகளிலிருந்து நாடு முழுவதும் உள்ள மக்கள் பயனடைய நான் உதவியுள்ளேன்.";

  String _getWhyTitle() =>
      _isEnglish ? "Why Nadi Astrology?" : "நாடி ஜோதிடம் ஏன்?";
  String _getWhyContent() => _isEnglish
      ? "Seek your Nadi Astrology predictions to transform your life in harmony with peace and happiness! It all begins with your thumb impression. Get your online Nadi reading now and discover insights into your past, present, and future."
      : "உங்கள் வாழ்க்கையை அமைதி மற்றும் மகிழ்ச்சியுடன் இணக்கமாக மாற்ற உங்கள் நாடி ஜோதிட கணிப்புகளை நாடுங்கள்! இது அனைத்தும் உங்கள் கைரேகையுடன் தொடங்குகிறது. உங்கள் ஆன்லைன் நாடி வாசிப்பை இப்போது பெறுங்கள் மற்றும் உங்கள் கடந்த காலம், நிகழ்காலம் மற்றும் எதிர்காலம் பற்றிய நுண்ணறிவுகளைக் கண்டறியுங்கள்.";

  String _getBookButtonText() => _isEnglish
      ? "Book Your Reading Now"
      : "உங்கள் வாசிப்பை இப்போது பதிவு செய்யுங்கள்";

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
              /// Main Title Card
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
                      _getMainTitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      _getSubtitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),

              /// History Section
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
                        Icon(Icons.history, color: Colors.red, size: 24.sp),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            _getHistoryTitle(),
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getHistoryContent(),
                      style: GoogleFonts.poppins(
                        fontSize: 13.sp,
                        color: Colors.grey.shade700,
                        height: 1.6,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getHistoryContent2(),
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

              /// Shiva Nadi Section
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
                        Icon(Icons.grass, color: Colors.red, size: 24.sp),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            _getShivaTitle(),
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getShivaContent(),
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

              /// Thumb Impression Section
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
                        Icon(Icons.fingerprint, color: Colors.red, size: 24.sp),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            _getThumbTitle(),
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getThumbContent(),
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

              /// Why Nadi Astrology Section
              Container(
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
                        Icon(
                          Icons.question_mark,
                          color: Colors.red,
                          size: 24.sp,
                        ),
                        SizedBox(width: 8.w),
                        Expanded(
                          child: Text(
                            _getWhyTitle(),
                            style: GoogleFonts.poppins(
                              fontSize: 18.sp,
                              fontWeight: FontWeight.bold,
                              color: Colors.red.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getWhyContent(),
                      style: GoogleFonts.poppins(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w500,
                        color: Colors.red.shade800,
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Center(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          _showBookingDialog();
                        },
                        icon: Icon(Icons.fingerprint, size: 18.sp),
                        label: Text(
                          _getBookButtonText(),
                          style: GoogleFonts.poppins(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25.r),
                          ),
                          padding: EdgeInsets.symmetric(
                            horizontal: 20.w,
                            vertical: 12.h,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 16.h),
            ],
          ),
        ),
      ),
    );
  }

  void _showBookingDialog() {
    showDialog(
      context: context,
      builder: (context) => Obx(
        () => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          title: Text(
            _getBookButtonText(),
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.phone_in_talk, color: Colors.red, size: 50.sp),
              SizedBox(height: 10.h),
              Text(
                _isEnglish
                    ? "Call us to book your Nadi reading session"
                    : "உங்கள் நாடி வாசிப்பு அமர்வை பதிவு செய்ய எங்களை அழைக்கவும்",
                style: GoogleFonts.poppins(),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10.h),
              Text(
                "+91 123 456 7890",
                style: GoogleFonts.poppins(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                _isEnglish
                    ? "Email: info@naadijothidam.com"
                    : "மின்னஞ்சல்: info@naadijothidam.com",
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                _isEnglish ? "Cancel" : "ரத்து செய்",
                style: GoogleFonts.poppins(),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      _isEnglish
                          ? "Booking request sent! We'll contact you soon."
                          : "பதிவு கோரிக்கை அனுப்பப்பட்டது! நாங்கள் உங்களை விரைவில் தொடர்பு கொள்வோம்.",
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(
                _isEnglish ? "Request Booking" : "பதிவை கோருக",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
