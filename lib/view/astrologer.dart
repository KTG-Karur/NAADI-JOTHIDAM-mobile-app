// view/astrologer.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';

class Astrologer extends StatefulWidget {
  const Astrologer({super.key});

  @override
  State<Astrologer> createState() => _AstrologerState();
}

class _AstrologerState extends State<Astrologer> {
  bool _isExpanded1 = false;
  bool _isExpanded2 = false;

  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Translations
  String _getAppBarTitle() => _isEnglish ? "Naadi Astrologer" : "நாடி ஜோதிடர்";

  String _getWhatIsNadiTitle() =>
      _isEnglish ? "What is Nadi Astrology?" : "நாடி ஜோதிடம் என்றால் என்ன?";

  String _getWhatIsNadiContent() => _isEnglish
      ? "Nadi Astrology is an ancient Indian astrological system traditionally practiced and preserved in Karur district, Tamil Nadu. This sacred science was created thousands of years ago by great sages and Siddhars, who possessed extraordinary spiritual vision and divine knowledge.\n\n"
            "These enlightened sages wrote detailed life predictions on palm leaves, using poetic verses in ancient Tamil. Each palm leaf contains information about a specific individual who would be born in the future. These writings include details such as name, parents' names, place of birth, zodiac sign, physical characteristics, profession, major life events, and future outcomes.\n\n"
            "Nadi Astrology is believed to be more than 2,000 years old, with some traditions suggesting an even older origin. The sages wrote these predictions for the benefit of future generations, ensuring that people could receive divine guidance when needed.\n\n"
            "The process of Nadi Astrology begins by recording a person's thumb impression, as fingerprints are considered unique indicators of identity. Using this thumb impression, trained Nadi astrologers in Karur district search for the matching palm leaf from thousands of preserved manuscripts. Once the correct leaf is identified, its contents are carefully read and explained in detail.\n\n"
            "Nadi Astrology reveals a person's past life karma, present life challenges, and future possibilities with remarkable accuracy. It provides spiritual awareness, self-understanding, and a deeper connection to one's destiny. Through this ancient wisdom, individuals gain not only predictions but also a meaningful understanding of their life journey."
      : "நாடி ஜோதிடம் என்பது தமிழ்நாட்டின் கரூர் மாவட்டத்தில் பாரம்பரியமாக பயிற்சி மற்றும் பாதுகாக்கப்பட்ட ஒரு பண்டைய இந்திய ஜோதிட முறையாகும். இந்த புனித அறிவியல் ஆயிரக்கணக்கான ஆண்டுகளுக்கு முன்பு மகத்தான ஆன்மீக பார்வை மற்றும் தெய்வீக அறிவைக் கொண்ட பெரிய முனிவர்கள் மற்றும் சித்தர்களால் உருவாக்கப்பட்டது.\n\n"
            "இந்த ஞானிகள் பண்டைய தமிழில் கவிதை வசனங்களைப் பயன்படுத்தி பனை ஓலைகளில் விரிவான வாழ்க்கை கணிப்புகளை எழுதினார்கள். ஒவ்வொரு பனை ஓலையும் எதிர்காலத்தில் பிறக்கப்போகும் ஒரு குறிப்பிட்ட நபரைப் பற்றிய தகவல்களைக் கொண்டுள்ளது. இந்த எழுத்துக்களில் பெயர், பெற்றோரின் பெயர்கள், பிறந்த இடம், ராசி, உடல் பண்புகள், தொழில், முக்கிய வாழ்க்கை நிகழ்வுகள் மற்றும் எதிர்கால முடிவுகள் போன்ற விவரங்கள் அடங்கும்.\n\n"
            "நாடி ஜோதிடம் 2,000 ஆண்டுகளுக்கும் மேலானது என்று நம்பப்படுகிறது. முனிவர்கள் தேவையான போது மக்கள் தெய்வீக வழிகாட்டுதலைப் பெறுவதை உறுதிசெய்து, எதிர்கால சந்ததியினரின் நன்மைக்காக இந்த கணிப்புகளை எழுதினார்கள்.\n\n"
            "நாடி ஜோதிடத்தின் செயல்முறை ஒரு நபரின் கைரேகையை பதிவு செய்வதன் மூலம் தொடங்குகிறது. இந்த கைரேகையைப் பயன்படுத்தி, பயிற்சி பெற்ற நாடி ஜோதிடர்கள் ஆயிரக்கணக்கான பாதுகாக்கப்பட்ட கையெழுத்துப் பிரதிகளிலிருந்து பொருந்தக்கூடிய பனை ஓலையைத் தேடுகிறார்கள். சரியான ஓலை அடையாளம் காணப்பட்டவுடன், அதன் உள்ளடக்கங்கள் கவனமாக வாசிக்கப்பட்டு விரிவாக விளக்கப்படுகின்றன.\n\n"
            "நாடி ஜோதிடம் ஒரு நபரின் கடந்தகால வாழ்க்கை கர்மா, நிகழ்கால வாழ்க்கை சவால்கள் மற்றும் எதிர்கால சாத்தியக்கூறுகளை குறிப்பிடத்தக்க துல்லியத்துடன் வெளிப்படுத்துகிறது. இது ஆன்மீக விழிப்புணர்வு, சுய புரிதல் மற்றும் ஒருவரின் விதியுடன் ஆழமான தொடர்பை வழங்குகிறது. இந்த பண்டைய ஞானத்தின் மூலம், தனிநபர்கள் கணிப்புகளை மட்டுமல்ல, தங்கள் வாழ்க்கைப் பயணத்தின் அர்த்தமுள்ள புரிதலையும் பெறுகிறார்கள்.";

  String _getWhyNadiTitle() =>
      _isEnglish ? "Why Naadi Astrology?" : "நாடி ஜோதிடம் ஏன்?";

  String _getWhyNadiContent() => _isEnglish
      ? "Nadi Astrology is a divine science that helps individuals understand their life's true purpose and karmic path. It offers deep spiritual insight into personal challenges, opportunities, and future possibilities, guiding people toward a life filled with peace, harmony, and happiness.\n\n"
            "What makes Nadi Astrology unique is its highly personalized approach. Your Nadi reading begins with your thumb impression, which is believed to be a divine identifier linked to your soul. Based on this thumb impression, the specific palm leaf written exclusively for you is identified from ancient collections preserved over centuries.\n\n"
            "Nadi Astrology not only predicts future events but also helps you understand why certain situations occur in your life. It sheds light on karmic influences from past lives and explains their impact on your present circumstances. Through this knowledge, individuals gain clarity, emotional strength, and confidence to face life's challenges.\n\n"
            "Many people turn to Nadi Astrology for guidance on important aspects such as career, marriage, health, finances, family life, and spiritual growth. The predictions often include remedial measures like homams, poojas, and charitable acts, which are believed to reduce negative karmic effects and bring positive transformation.\n\n"
            "By following the wisdom revealed through Nadi Astrology, individuals can make informed decisions, align themselves with divine energies, and move forward with hope, faith, and inner balance."
      : "நாடி ஜோதிடம் என்பது ஒரு தெய்வீக அறிவியல் ஆகும், இது தனிநபர்கள் தங்கள் வாழ்க்கையின் உண்மையான நோக்கம் மற்றும் கர்ம பாதையைப் புரிந்துகொள்ள உதவுகிறது. இது தனிப்பட்ட சவால்கள், வாய்ப்புகள் மற்றும் எதிர்கால சாத்தியக்கூறுகள் பற்றிய ஆழ்ந்த ஆன்மீக நுண்ணறிவை வழங்குகிறது, மக்களை அமைதி, நல்லிணக்கம் மற்றும் மகிழ்ச்சி நிறைந்த வாழ்க்கையை நோக்கி வழிநடத்துகிறது.\n\n"
            "நாடி ஜோதிடத்தை தனித்துவமாக்குவது அதன் மிகவும் தனிப்பயனாக்கப்பட்ட அணுகுமுறையாகும். உங்கள் நாடி வாசிப்பு உங்கள் கைரேகையுடன் தொடங்குகிறது, இது உங்கள் ஆன்மாவுடன் இணைக்கப்பட்ட தெய்வீக அடையாளமாக நம்பப்படுகிறது. இந்த கைரேகையின் அடிப்படையில், பல நூற்றாண்டுகளாக பாதுகாக்கப்பட்ட பண்டைய சேகரிப்புகளில் இருந்து உங்களுக்காக பிரத்தியேகமாக எழுதப்பட்ட குறிப்பிட்ட பனை ஓலை அடையாளம் காணப்படுகிறது.\n\n"
            "நாடி ஜோதிடம் எதிர்கால நிகழ்வுகளை கணிப்பது மட்டுமல்லாமல், சில சூழ்நிலைகள் ஏன் உங்கள் வாழ்க்கையில் நிகழ்கின்றன என்பதைப் புரிந்துகொள்ளவும் உதவுகிறது. இது கடந்தகால வாழ்க்கையின் கர்ம தாக்கங்களை வெளிச்சம் போட்டுக் காட்டுகிறது மற்றும் உங்கள் தற்போதைய சூழ்நிலைகளில் அவற்றின் தாக்கத்தை விளக்குகிறது. இந்த அறிவின் மூலம், தனிநபர்கள் தெளிவு, உணர்ச்சி வலிமை மற்றும் வாழ்க்கையின் சவால்களை எதிர்கொள்ள நம்பிக்கையைப் பெறுகிறார்கள்.\n\n"
            "பலர் தொழில், திருமணம், உடல்நலம், நிதி, குடும்ப வாழ்க்கை மற்றும் ஆன்மீக வளர்ச்சி போன்ற முக்கிய அம்சங்களுக்கான வழிகாட்டுதலுக்காக நாடி ஜோதிடத்தை நாடுகிறார்கள். கணிப்புகளில் பெரும்பாலும் ஹோமங்கள், பூஜைகள் மற்றும் தொண்டு செயல்கள் போன்ற பரிகார நடவடிக்கைகள் அடங்கும், அவை எதிர்மறையான கர்ம விளைவுகளைக் குறைத்து நேர்மறையான மாற்றத்தைக் கொண்டுவரும் என்று நம்பப்படுகிறது.\n\n"
            "நாடி ஜோதிடத்தின் மூலம் வெளிப்படுத்தப்பட்ட ஞானத்தைப் பின்பற்றுவதன் மூலம், தனிநபர்கள் தகவலறிந்த முடிவுகளை எடுக்கலாம், தங்களை தெய்வீக சக்திகளுடன் சீரமைத்துக் கொள்ளலாம், மேலும் நம்பிக்கை, நம்பிக்கை மற்றும் உள் சமநிலையுடன் முன்னேறலாம்.";

  String _getNadiReadingTitle() => _isEnglish
      ? "Naadi Reading and Procedure"
      : "நாடி வாசிப்பு மற்றும் செயல்முறை";

  String _getNadiReadingIntro() => _isEnglish
      ? "Nadi Reading Procedure involves the native's careful attention during the session, answering questions (only YES/NO) accurately to obtain the first Nadi. The process starts with selecting the specific original palm-leaf manuscript (Olai Chuvadi) relating to an individual, which may take 2–3 hours or even days. Customers may need reference to 5–6 palm leaves to locate the correct one."
      : "நாடி வாசிப்பு செயல்முறையானது, அமர்வின் போது பூர்வீகத்தின் கவனமான கவனத்தை உள்ளடக்கியது, முதல் நாடியைப் பெற கேள்விகளுக்கு (ஆம்/இல்லை மட்டும்) துல்லியமாக பதிலளிக்க வேண்டும். செயல்முறை ஒரு நபருடன் தொடர்புடைய குறிப்பிட்ட அசல் பனை-இலை கையெழுத்துப் பிரதியை (ஓலை சுவடி) தேர்ந்தெடுப்பதில் தொடங்குகிறது, இதற்கு 2-3 மணிநேரம் அல்லது நாட்கள் கூட ஆகலாம். வாடிக்கையாளர்கள் சரியானதைக் கண்டறிய 5-6 பனை ஓலைகளைப் பார்க்க வேண்டியிருக்கலாம்.";

  String _getKarmaTitle() => _isEnglish ? "KARMA" : "கர்மா";

  String _getKarmaContent() => _isEnglish
      ? "Each leaf contains facts about the person such as their name, spouse's name, parents' names, number of siblings, birth order, and other specific details called Sakshis or witnesses. The customer confirms or denies these facts without revealing them in advance. If a leaf does not match, the next one is examined until the correct palm leaf with complete information is found.\n\n"
            "In some cases, a person may not get their palm leaf, meaning their time for reading hasn't arrived. Periodically, new bundles arrive from the Head Office, so individuals may get their Nadi in subsequent attempts. No fees are charged if the palm leaf is not found, although considerable time is spent in tracing it."
      : "ஒவ்வொரு ஓலையும் நபரின் பெயர், மனைவியின் பெயர், பெற்றோரின் பெயர்கள், உடன்பிறப்புகளின் எண்ணிக்கை, பிறப்பு வரிசை மற்றும் சாட்சிகள் என்று அழைக்கப்படும் பிற குறிப்பிட்ட விவரங்கள் போன்ற உண்மைகளைக் கொண்டுள்ளது. வாடிக்கையாளர் இந்த உண்மைகளை முன்கூட்டியே வெளிப்படுத்தாமல் உறுதிப்படுத்துகிறார் அல்லது மறுக்கிறார். ஒரு ஓலை பொருந்தவில்லை என்றால், முழுமையான தகவல்களுடன் சரியான பனை ஓலை கண்டுபிடிக்கும் வரை அடுத்தது பரிசோதிக்கப்படுகிறது.\n\n"
            "சில சந்தர்ப்பங்களில், ஒரு நபர் தனது பனை ஓலையைப் பெறாமல் போகலாம், அதாவது அவர்களின் வாசிப்புக்கான நேரம் வரவில்லை. அவ்வப்போது, புதிய மூட்டைகள் தலைமை அலுவலகத்திலிருந்து வருகின்றன, எனவே தனிநபர்கள் அடுத்தடுத்த முயற்சிகளில் தங்கள் நாடியைப் பெறலாம். பனை ஓலையைக் கண்டுபிடிக்க முடியாவிட்டால், அதைக் கண்டுபிடிக்க கணிசமான நேரம் செலவிடப்பட்டாலும், எந்த கட்டணமும் வசூலிக்கப்படாது.";

  String _getStep1Title() => _isEnglish
      ? "Step 1: Search for Palm Leaf Bundles"
      : "படி 1: பனை ஓலை மூட்டைகளைத் தேடுதல்";

  String _getStep1Content() => _isEnglish
      ? "Expert Nadi readers in India physically search for your palm leaf bundle(s) using your thumbprint (right for men, left for women) and country of birth. Thumb impressions are categorized into 108 types to identify potential bundles. 1–3 bundles are selected that may contain your individual leaf."
      : "இந்தியாவில் நிபுணர் நாடி வாசிப்பாளர்கள் உங்கள் கைரேகை (ஆண்களுக்கு வலது, பெண்களுக்கு இடது) மற்றும் பிறந்த நாட்டைப் பயன்படுத்தி உங்கள் பனை ஓலை மூட்டையை(களை) உடல் ரீதியாகத் தேடுகிறார்கள். சாத்தியமான மூட்டைகளை அடையாளம் காண கைரேகைகள் 108 வகைகளாக வகைப்படுத்தப்படுகின்றன. உங்கள் தனிப்பட்ட ஓலையைக் கொண்டிருக்கக்கூடிய 1-3 மூட்டைகள் தேர்ந்தெடுக்கப்படுகின்றன.";

  String _getStep2Title() => _isEnglish
      ? "Step 2: Matching Your Palm Leaf (Indexing)"
      : "படி 2: உங்கள் பனை ஓலையைப் பொருத்துதல் (அட்டவணைப்படுத்தல்)";

  String _getStep2Content() => _isEnglish
      ? "Once a bundle is found, the matching process begins via a live video call with an interpreter. Each palm leaf represents a life; statements like 'you are married' are read. If correct, reading continues; if not, the next leaf is used. Matching continues until your name, parents' names, and date of birth are confirmed, identifying your individual palm leaf, written by a Maharishi 3,000 years ago."
      : "ஒரு மூட்டை கண்டுபிடிக்கப்பட்டவுடன், ஒரு மொழிபெயர்ப்பாளருடன் நேரடி வீடியோ அழைப்பின் மூலம் பொருத்தும் செயல்முறை தொடங்குகிறது. ஒவ்வொரு பனை ஓலையும் ஒரு வாழ்க்கையைக் குறிக்கிறது; 'நீங்கள் திருமணமானவர்' போன்ற அறிக்கைகள் வாசிக்கப்படுகின்றன. சரியாக இருந்தால், வாசிப்பு தொடர்கிறது; இல்லையென்றால், அடுத்த ஓலை பயன்படுத்தப்படுகிறது. உங்கள் பெயர், பெற்றோரின் பெயர்கள் மற்றும் பிறந்த தேதி உறுதிப்படுத்தப்படும் வரை பொருத்துதல் தொடர்கிறது, 3,000 ஆண்டுகளுக்கு முன்பு ஒரு மகரிஷியால் எழுதப்பட்ட உங்கள் தனிப்பட்ட பனை ஓலையை அடையாளம் காட்டுகிறது.";

  String _getStep3Title() => _isEnglish
      ? "Step 3: Reading Predictions of the Palm Leaf"
      : "படி 3: பனை ஓலையின் கணிப்புகளை வாசித்தல்";

  String _getStep3Content() => _isEnglish
      ? "Based on your identified leaf, the Nadi reading provides insights into your life, including health, relationships, family, career, finances, past life experiences, karma, and remedies. The reading is conducted via live video call with the same reader and interpreter and is recorded so you can revisit it anytime."
      : "உங்கள் அடையாளம் காணப்பட்ட ஓலையின் அடிப்படையில், நாடி வாசிப்பு உங்கள் வாழ்க்கையைப் பற்றிய நுண்ணறிவுகளை வழங்குகிறது, இதில் ஆரோக்கியம், உறவுகள், குடும்பம், தொழில், நிதி, கடந்தகால வாழ்க்கை அனுபவங்கள், கர்மா மற்றும் பரிகாரங்கள் ஆகியவை அடங்கும். வாசிப்பு அதே வாசிப்பாளர் மற்றும் மொழிபெயர்ப்பாளருடன் நேரடி வீடியோ அழைப்பின் மூலம் நடத்தப்படுகிறது மற்றும் பதிவு செய்யப்படுகிறது, எனவே நீங்கள் எப்போது வேண்டுமானாலும் அதை மீண்டும் பார்க்கலாம்.";

  String _getHomamTitle() =>
      _isEnglish ? "Homam & Remedies" : "ஹோமம் & பரிகாரங்கள்";

  String _getHomamIntro() => _isEnglish
      ? "Homam is a sacred ritual discovered by sages (Maharishis) and Siddhas through their profound spiritual wisdom. The purpose of performing a Homam is to remove obstacles in a person's life, including family issues, career problems, marital and love difficulties, domestic struggles, and other challenges. It provides guidance, blessings, and removes karmic obstacles, ensuring health, wealth, and happiness."
      : "ஹோமம் என்பது முனிவர்கள் (மகரிஷிகள்) மற்றும் சித்தர்களால் அவர்களின் ஆழ்ந்த ஆன்மீக ஞானத்தின் மூலம் கண்டுபிடிக்கப்பட்ட ஒரு புனித சடங்கு ஆகும். ஹோமம் செய்வதன் நோக்கம் ஒரு நபரின் வாழ்க்கையில் உள்ள தடைகளை அகற்றுவதாகும், இதில் குடும்ப பிரச்சினைகள், தொழில் சிக்கல்கள், திருமண மற்றும் காதல் சிரமங்கள், உள்நாட்டு போராட்டங்கள் மற்றும் பிற சவால்கள் அடங்கும். இது வழிகாட்டுதல், ஆசீர்வாதங்களை வழங்குகிறது மற்றும் கர்ம தடைகளை நீக்குகிறது, ஆரோக்கியம், செல்வம் மற்றும் மகிழ்ச்சியை உறுதி செய்கிறது.";

  String _getHomamRitualTitle() => _isEnglish ? "Homam Ritual" : "ஹோமம் சடங்கு";

  String _getHomamRitualContent() => _isEnglish
      ? "The ritual involves creating Yaga Kundams (sacrificial fires) and performing offerings through nine types of sacred procedures. Only trained Brahmins skilled in Saptarishi traditions and mantras can conduct these rituals. Homams are categorized into Siddha Homam and Human Homam, with Siddha Homam yielding the greatest results."
      : "இந்த சடங்கு யாக குண்டங்களை (தியாக நெருப்புகள்) உருவாக்கி, ஒன்பது வகையான புனித நடைமுறைகள் மூலம் படையல்களைச் செய்வதை உள்ளடக்கியது. சப்தரிஷி மரபுகள் மற்றும் மந்திரங்களில் திறமையான பயிற்சி பெற்ற பிராமணர்கள் மட்டுமே இந்த சடங்குகளை நடத்த முடியும். ஹோமங்கள் சித்த ஹோமம் மற்றும் மனித ஹோமம் என வகைப்படுத்தப்படுகின்றன, சித்த ஹோமம் மிகப்பெரிய முடிவுகளை அளிக்கிறது.";

  String _getSudarshanaTitle() =>
      _isEnglish ? "Sudarshana Homam" : "சுதர்சன ஹோமம்";
  String _getSudarshanaContent() => _isEnglish
      ? "Performed to overcome adharma and uphold dharma. Protects against evil intentions, jealousy, the evil eye, negative actions, secret malefic influences, and curses."
      : "அதர்மத்தை வெல்லவும் தர்மத்தை நிலைநாட்டவும் செய்யப்படுகிறது. தீய நோக்கங்கள், பொறாமை, தீய கண், எதிர்மறையான செயல்கள், இரகசிய தீய செல்வாக்குகள் மற்றும் சாபங்களிலிருந்து பாதுகாக்கிறது.";

  String _getShaktiTitle() =>
      _isEnglish ? "Shakti Narayana Pooja" : "சக்தி நாராயண பூஜை";
  String _getShaktiContent() => _isEnglish
      ? "Helps remove career stagnation, lack of progress, low confidence, debts, and business obstacles, enabling wealth and success."
      : "வாழ்க்கை தேக்க நிலை, முன்னேற்றமின்மை, குறைந்த நம்பிக்கை, கடன்கள் மற்றும் வணிக தடைகளை நீக்க உதவுகிறது, செல்வம் மற்றும் வெற்றியை செயல்படுத்துகிறது.";

  String _getDhanvanthiriTitle() =>
      _isEnglish ? "Dhanvanthiri Yagam" : "தன்வந்திரி யாகம்";
  String _getDhanvanthiriContent() => _isEnglish
      ? "Performed to remove ailments and ensure long life, health, and prosperity, worshipping Lord Dhanvanthiri and chanting mantras."
      : "நோய்களை நீக்கி நீண்ட ஆயுள், ஆரோக்கியம் மற்றும் செழிப்பை உறுதி செய்ய, தன்வந்திரி பகவானை வணங்கி மந்திரங்களை உச்சரித்து செய்யப்படுகிறது.";

  String _getMahalakshmiTitle() =>
      _isEnglish ? "Mahalakshmi Pooja" : "மகாலட்சுமி பூஜை";
  String _getMahalakshmiContent() => _isEnglish
      ? "Helps individuals gain wealth, prosperity, and abundance, especially if hard work is not yielding financial results."
      : "தனிநபர்கள் செல்வம், செழிப்பு மற்றும் மிகுதியைப் பெற உதவுகிறது, குறிப்பாக கடின உழைப்பு நிதி முடிவுகளைத் தரவில்லை என்றால்.";

  String _getSiddharTitle() => _isEnglish ? "Siddhar Pooja" : "சித்தர் பூஜை";
  String _getSiddharContent() => _isEnglish
      ? "Usually performed on Pournami (full moon) days for removing obstacles, receiving blessings from the Ashtama Shaktis, and achieving prosperity."
      : "பொதுவாக பௌர்ணமி (முழு நிலவு) நாட்களில் தடைகளை நீக்குவதற்கும், அஷ்டம சக்திகளிடமிருந்து ஆசீர்வாதங்களைப் பெறுவதற்கும், செழிப்பை அடைவதற்கும் செய்யப்படுகிறது.";

  String _getNadiRemediesTitle() =>
      _isEnglish ? "Nadi Remedies (Parikaram)" : "நாடி பரிகாரங்கள் (பரிகாரம்)";
  String _getNadiRemediesContent() => _isEnglish
      ? "Parikaram refers to remedies that remove life problems, obstacles, and sufferings. These remedies are based on past-life karma and are documented in ancient palm-leaf manuscripts (Olai Suvadis) by Siddhas and Maharishis."
      : "பரிகாரம் என்பது வாழ்க்கை பிரச்சினைகள், தடைகள் மற்றும் துன்பங்களை நீக்கும் பரிகாரங்களைக் குறிக்கிறது. இந்த பரிகாரங்கள் கடந்தகால வாழ்க்கை கர்மாவின் அடிப்படையில் அமைந்தவை மற்றும் சித்தர்கள் மற்றும் மகரிஷிகளால் பண்டைய பனை-இலை கையெழுத்துப் பிரதிகளில் (ஓலை சுவடிகள்) ஆவணப்படுத்தப்பட்டுள்ளன.";

  String _getCommonRemediesTitle() => _isEnglish
      ? "Common Remedies Include:"
      : "பொதுவான பரிகாரங்கள் பின்வருமாறு:";

  List<String> _getCommonRemedies() => _isEnglish
      ? [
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
        ]
      : [
          "குடும்ப உறுப்பினர்களுக்கான மருத்துவ செலவுகள்",
          "நாள்பட்ட நோய்கள்",
          "வணிக இழப்புகள்",
          "குடும்ப தகராறுகள்",
          "சட்ட சிக்கல்கள் மற்றும் சொத்து தகராறுகள்",
          "அடிக்கடி விபத்துக்கள் அல்லது நிதி சிக்கல்கள்",
          "தற்கொலை எண்ணங்கள்",
          "புத்திர தோஷம் (குழந்தை தொடர்பான தோஷம்)",
          "குழந்தைகள் தொடர்பான பிரச்சினைகள்",
          "திருமண தடைகள்",
          "விவாகரத்து தொடர்பான பிரச்சினைகள்",
          "அடிக்கடி இடமாற்றங்கள்",
          "வருமான தடைகள்",
          "குடும்ப தொடர்பான துயரம்",
        ];

  String _getMethodsTitle() => _isEnglish
      ? "Methods of Remedies (Parikaram)"
      : "பரிகார முறைகள் (பரிகாரம்)";

  String _getMethodsContent() => _isEnglish
      ? "• Agamas: Following prescribed rituals and procedures according to sacred scriptures.\n"
            "• Visiting Parikaram Sites: Performing remedies at holy or designated locations.\n"
            "• Gemology (Ratna Sastras): Using gemstones according to astrological guidance.\n\n"
            "The remedies mentioned in these texts are highly effective and bring positive results to humanity. Any offerings or expenses done in devotion to God will never go in vain and will surely yield benefits."
      : "• ஆகமங்கள்: புனித வேதங்களின்படி பரிந்துரைக்கப்பட்ட சடங்குகள் மற்றும் நடைமுறைகளைப் பின்பற்றுதல்.\n"
            "• பரிகார தளங்களைப் பார்வையிடுதல்: புனிதமான அல்லது நியமிக்கப்பட்ட இடங்களில் பரிகாரங்களைச் செய்தல்.\n"
            "• ரத்தின சாஸ்திரம்: ஜோதிட வழிகாட்டுதலின்படி இரத்தினக்கற்களைப் பயன்படுத்துதல்.\n\n"
            "இந்த நூல்களில் குறிப்பிடப்பட்டுள்ள பரிகாரங்கள் மிகவும் பயனுள்ளதாக இருக்கும் மற்றும் மனிதகுலத்திற்கு நேர்மறையான முடிவுகளைத் தருகின்றன. கடவுளிடம் பக்தியுடன் செய்யப்படும் எந்தப் படையல்களும் செலவுகளும் வீண் போகாது, நிச்சயமாக பலன்களைத் தரும்.";

  String _getBookConsultationText() =>
      _isEnglish ? "Book Consultation Now" : "இப்போது ஆலோசனை பதிவு செய்யுங்கள்";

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
              /// What is Nadi Astrology Section
              _buildMainCard(
                title: _getWhatIsNadiTitle(),
                icon: Icons.auto_awesome,
                content: _getWhatIsNadiContent(),
              ),

              SizedBox(height: 12.h),

              /// Why Nadi Astrology Section
              _buildMainCard(
                title: _getWhyNadiTitle(),
                icon: Icons.question_mark,
                content: _getWhyNadiContent(),
              ),

              SizedBox(height: 12.h),

              /// Naadi Reading and Procedure Section
              _buildExpandableCard(
                title: _getNadiReadingTitle(),
                icon: Icons.menu_book,
                isExpanded: _isExpanded1,
                onTap: () {
                  setState(() {
                    _isExpanded1 = !_isExpanded1;
                  });
                },
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getNadiReadingIntro(),
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getKarmaTitle(),
                      content: _getKarmaContent(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getStep1Title(),
                      content: _getStep1Content(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getStep2Title(),
                      content: _getStep2Content(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getStep3Title(),
                      content: _getStep3Content(),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              /// Homam & Remedies Section
              _buildExpandableCard(
                title: _getHomamTitle(),
                icon: Icons.local_fire_department,
                isExpanded: _isExpanded2,
                onTap: () {
                  setState(() {
                    _isExpanded2 = !_isExpanded2;
                  });
                },
                content: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSubSection(
                      title: _getHomamTitle(),
                      content: _getHomamIntro(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getHomamRitualTitle(),
                      content: _getHomamRitualContent(),
                    ),
                    SizedBox(height: 12.h),
                    _buildHighlightCard(
                      title: _getSudarshanaTitle(),
                      content: _getSudarshanaContent(),
                    ),
                    _buildHighlightCard(
                      title: _getShaktiTitle(),
                      content: _getShaktiContent(),
                    ),
                    _buildHighlightCard(
                      title: _getDhanvanthiriTitle(),
                      content: _getDhanvanthiriContent(),
                    ),
                    _buildHighlightCard(
                      title: _getMahalakshmiTitle(),
                      content: _getMahalakshmiContent(),
                    ),
                    _buildHighlightCard(
                      title: _getSiddharTitle(),
                      content: _getSiddharContent(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getNadiRemediesTitle(),
                      content: _getNadiRemediesContent(),
                    ),
                    SizedBox(height: 12.h),
                    Text(
                      _getCommonRemediesTitle(),
                      style: GoogleFonts.poppins(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        color: Colors.red.shade700,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Wrap(
                      spacing: 8.w,
                      runSpacing: 8.h,
                      children: _getCommonRemedies().map((item) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.w,
                            vertical: 5.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Text(
                            item,
                            style: GoogleFonts.poppins(
                              fontSize: 10.sp,
                              color: Colors.grey.shade700,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 12.h),
                    _buildSubSection(
                      title: _getMethodsTitle(),
                      content: _getMethodsContent(),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 12.h),

              /// Book Consultation Button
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

  Widget _buildMainCard({
    required String title,
    required IconData icon,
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
          SizedBox(height: 10.h),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableCard({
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

  Widget _buildSubSection({required String title, required String content}) {
    return Column(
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
        SizedBox(height: 5.h),
        Text(
          content,
          style: GoogleFonts.poppins(
            fontSize: 12.sp,
            color: Colors.grey.shade700,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildHighlightCard({required String title, required String content}) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(10.w),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.red.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.bold,
              color: Colors.red.shade700,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            content,
            style: GoogleFonts.poppins(
              fontSize: 11.sp,
              color: Colors.grey.shade700,
            ),
          ),
        ],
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
            _getBookConsultationText(),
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
              Text(
                _isEnglish
                    ? "Call us to book your consultation"
                    : "உங்கள் ஆலோசனையை பதிவு செய்ய எங்களை அழைக்கவும்",
                style: GoogleFonts.poppins(),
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
                          ? "Consultation request sent!"
                          : "ஆலோசனை கோரிக்கை அனுப்பப்பட்டது!",
                    ),
                    backgroundColor: Colors.green,
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(
                _isEnglish ? "Call Now" : "இப்போது அழைக்கவும்",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
