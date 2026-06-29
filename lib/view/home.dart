// view/home.dart
// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors

// view/home.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';
import 'contact.dart';
import 'what_is_nadi_astrology.dart';
import 'why_naadi_astrology.dart';
import 'naadi_reading_and_procedure.dart';
import 'our_services.dart';
import 'homam.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  int _currentCarouselIndex = 0;

  // Search related variables
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";
  bool _isSearching = false;
  final FocusNode _searchFocusNode = FocusNode();

  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Text translations
  String _getAppBarTitle() {
    return _isEnglish ? "Nadi Jothidam" : "நாடி ஜோதிடம்";
  }

  String _getContactTooltip() {
    return _isEnglish ? "Contact" : "தொடர்பு";
  }

  String _getSearchHint() {
    return _isEnglish ? "Search services..." : "சேவைகளைத் தேடுங்கள்...";
  }

  String _getSearchTitle() {
    return _isEnglish ? "Search Services" : "சேவைகளைத் தேடு";
  }

  String _getPopularSearches() {
    return _isEnglish ? "Popular Searches:" : "பிரபலமான தேடல்கள்:";
  }

  String _getBannerTitle(int index) {
    if (index == 0) return _isEnglish ? "Nadi Astrology" : "நாடி ஜோதிடம்";
    if (index == 1)
      return _isEnglish ? "Common Life Issues" : "வாழ்க்கை பிரச்சினைகள்";
    return _isEnglish ? "Remedies & Homam" : "பரிகாரங்கள் & ஹோமம்";
  }

  String _getBannerSubtitle(int index) {
    if (index == 0)
      return _isEnglish ? "Your Destiny Awaits" : "உங்கள் விதி காத்திருக்கிறது";
    if (index == 1)
      return _isEnglish ? "Get Solutions" : "தீர்வுகளைப் பெறுங்கள்";
    return _isEnglish ? "Spiritual Healing" : "ஆன்மீக சிகிச்சை";
  }

  String _getBannerDescription(int index) {
    if (index == 0) {
      return _isEnglish
          ? "Your destiny is pre-written on palm leaves thousands of years ago. Discover your life path through ancient Nadi readings."
          : "ஆயிரக்கணக்கான ஆண்டுகளுக்கு முன்பு பனை ஓலைகளில் உங்கள் விதி முன்கூட்டியே எழுதப்பட்டுள்ளது. பண்டைய நாடி வாசிப்புகள் மூலம் உங்கள் வாழ்க்கை பாதையைக் கண்டறியுங்கள்.";
    }
    if (index == 1) {
      return _isEnglish
          ? "• Marriage Delay\n• Childlessness\n• Job & Career Problems\n• Business Issues\n• Family Problems"
          : "• திருமண தாமதம்\n• குழந்தையின்மை\n• வேலை & தொழில் பிரச்சினைகள்\n• தொழில் சிக்கல்கள்\n• குடும்ப பிரச்சினைகள்";
    }
    return _isEnglish
        ? "Special poojas, homam and remedies to remove doshas and improve your life energy."
        : "தோஷங்களை நீக்கி உங்கள் வாழ்க்கை ஆற்றலை மேம்படுத்த சிறப்பு பூஜைகள், ஹோமம் மற்றும் பரிகாரங்கள்.";
  }

  String _getServicesHeader() {
    return _isEnglish ? "Our Services" : "எங்கள் சேவைகள்";
  }

  String _getServicesSubheader() {
    return _isEnglish
        ? "Explore our ancient astrological services"
        : "எங்கள் பண்டைய ஜோதிட சேவைகளை ஆராயுங்கள்";
  }

  String _getViewAllText() {
    return _isEnglish ? "View All" : "அனைத்தையும் காண்க";
  }

  String _getServiceName(int index) {
    const englishNames = [
      "Why Nadi Astrology",
      "What is Nadi Astrology",
      "Nadi Reading Procedure",
      "Our Services",
      "Homam & Remedies",
      "Consultation",
    ];
    const tamilNames = [
      "நாடி ஜோதிடம் ஏன்?",
      "நாடி ஜோதிடம் என்றால் என்ன?",
      "நாடி வாசிப்பு முறை",
      "எங்கள் சேவைகள்",
      "ஹோமம் & பரிகாரங்கள்",
      "ஆலோசனை",
    ];
    return _isEnglish ? englishNames[index] : tamilNames[index];
  }

  String _getServicePrice() {
    return _isEnglish ? "LEARN MORE" : "மேலும் அறிக";
  }

  String _getConsultationPrice() {
    return _isEnglish ? "BOOK NOW" : "இப்போது பதிவு செய்யுங்கள்";
  }

  String _getRemediesTitle() {
    return _isEnglish ? "Spiritual Remedies" : "ஆன்மீக பரிகாரங்கள்";
  }

  String _getHomamPoojasText() {
    return _isEnglish ? "Homam & Poojas" : "ஹோமம் & பூஜைகள்";
  }

  String _getRemediesDescription() {
    return _isEnglish
        ? "Remove planetary doshas and negative energies"
        : "கிரக தோஷங்கள் மற்றும் எதிர்மறை ஆற்றல்களை நீக்குதல்";
  }

  String _getLearnMoreText() {
    return _isEnglish ? "Learn More" : "மேலும் அறிக";
  }

  String _getLearnMoreButtonText() {
    return _isEnglish ? "Learn More →" : "மேலும் அறிக →";
  }

  String _getNoResultsFound() {
    return _isEnglish ? "No services found" : "சேவைகள் எதுவும் கிடைக்கவில்லை";
  }

  String _getTryDifferentSearch() {
    return _isEnglish
        ? "Try searching with different keywords"
        : "வேறு முக்கிய வார்த்தைகளுடன் முயற்சிக்கவும்";
  }

  String _getClearSearch() {
    return _isEnglish ? "Clear Search" : "தேடலை அழி";
  }

  // Drawer menu text methods
  String _getDrawerHomeText() {
    return _isEnglish ? "Home" : "முகப்பு";
  }

  String _getDrawerWhatIsNadiText() {
    return _isEnglish
        ? "What is Nadi Astrology?"
        : "நாடி ஜோதிடம் என்றால் என்ன?";
  }

  String _getDrawerWhyNadiText() {
    return _isEnglish ? "Why Nadi Astrology?" : "நாடி ஜோதிடம் ஏன்?";
  }

  String _getDrawerReadingProcedureText() {
    return _isEnglish ? "Reading Procedure" : "வாசிப்பு முறை";
  }

  String _getDrawerOurServicesText() {
    return _isEnglish ? "Our Services" : "எங்கள் சேவைகள்";
  }

  String _getDrawerHomamText() {
    return _isEnglish ? "Homam & Remedies" : "ஹோமம் & பரிகாரங்கள்";
  }

  String _getDrawerContactText() {
    return _isEnglish ? "Contact Us" : "தொடர்பு கொள்ள";
  }

  String _getDrawerAboutText() {
    return _isEnglish ? "About Us" : "எங்களை பற்றி";
  }

  String _getDrawerLanguageText() {
    return _isEnglish ? "Switch to தமிழ்" : "Switch to English";
  }

  String _getDrawerVersionText() {
    return _isEnglish ? "Version" : "பதிப்பு";
  }

  // Get filtered services based on search query
  List<int> get _filteredServiceIndices {
    if (_searchQuery.isEmpty) {
      return List.generate(6, (index) => index);
    }

    List<int> filtered = [];
    for (int i = 0; i < 6; i++) {
      String serviceName = _getServiceName(i).toLowerCase();
      if (serviceName.contains(_searchQuery.toLowerCase())) {
        filtered.add(i);
      }
    }
    return filtered;
  }

  // Clear search
  void _clearSearch() {
    setState(() {
      _searchQuery = "";
      _searchController.clear();
      _isSearching = false;
      _searchFocusNode.unfocus();
    });
  }

  // Toggle search
  void _toggleSearch() {
    setState(() {
      if (_isSearching) {
        _clearSearch();
      } else {
        _isSearching = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _searchFocusNode.requestFocus();
        });
      }
    });
  }

  // Popular search chips
  List<String> get _popularSearchTerms {
    return _isEnglish
        ? ["Why Nadi", "What is Nadi", "Homam", "Consultation", "Reading"]
        : ["நாடி ஏன்", "நாடி என்றால்", "ஹோமம்", "ஆலோசனை", "வாசிப்பு"];
  }

  void _performSearch(String query) {
    setState(() {
      _searchQuery = query;
      _searchController.text = query;
      _isSearching = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.h),
        child: AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.red.shade700, Colors.red.shade900],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: AppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  leading: Builder(
                    builder: (context) => IconButton(
                      icon: Icon(
                        Icons.menu_sharp,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                      onPressed: () => Scaffold.of(context).openDrawer(),
                    ),
                  ),
                  title: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(width: 8.w),
                      Obx(
                        () => Text(
                          _getAppBarTitle(),
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.3),
                                blurRadius: 4,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  centerTitle: true,
                  actions: [
                    // Search Button
                    _buildAppBarIcon(
                      icon: _isSearching ? Icons.close : Icons.search,
                      tooltip: _isSearching ? "Close Search" : "Search",
                      onPressed: _toggleSearch,
                    ),
                    // Contact Button
                    _buildAppBarIcon(
                      icon: Icons.support_agent,
                      tooltip: _getContactTooltip(),
                      onPressed: () {
                        Get.to(() => const Contact());
                      },
                    ),
                    SizedBox(width: 4.w),
                  ],
                ),
              ),
            );
          },
        ),
      ),
      drawer: _buildDrawer(),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: AnimatedBuilder(
                animation: _fadeAnimation,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: Obx(
                      () => Column(
                        children: [
                          // Search Bar Section - Shows in body when searching
                          if (_isSearching)
                            Container(
                              padding: EdgeInsets.all(16.w),
                              decoration: BoxDecoration(
                                color: Colors.white,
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
                                  // Search Title
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.search,
                                        color: Colors.red.shade700,
                                        size: 22.sp,
                                      ),
                                      SizedBox(width: 8.w),
                                      Text(
                                        _getSearchTitle(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey.shade800,
                                        ),
                                      ),
                                      const Spacer(),
                                      if (_searchQuery.isNotEmpty)
                                        TextButton(
                                          onPressed: _clearSearch,
                                          style: TextButton.styleFrom(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                            ),
                                            minimumSize: Size(0, 0),
                                          ),
                                          child: Text(
                                            _getClearSearch(),
                                            style: GoogleFonts.poppins(
                                              fontSize: 12.sp,
                                              color: Colors.red.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  SizedBox(height: 12.h),

                                  // Search Input Field
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade50,
                                      borderRadius: BorderRadius.circular(30.r),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                    child: TextField(
                                      controller: _searchController,
                                      focusNode: _searchFocusNode,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14.sp,
                                        color: Colors.grey.shade800,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: _getSearchHint(),
                                        hintStyle: GoogleFonts.poppins(
                                          fontSize: 13.sp,
                                          color: Colors.grey.shade400,
                                        ),
                                        prefixIcon: Icon(
                                          Icons.search,
                                          color: Colors.red.shade400,
                                          size: 20.sp,
                                        ),
                                        suffixIcon:
                                            _searchController.text.isNotEmpty
                                            ? IconButton(
                                                icon: Icon(
                                                  Icons.clear,
                                                  color: Colors.grey.shade500,
                                                  size: 18.sp,
                                                ),
                                                onPressed: () {
                                                  setState(() {
                                                    _searchController.clear();
                                                    _searchQuery = "";
                                                  });
                                                },
                                              )
                                            : null,
                                        border: InputBorder.none,
                                        contentPadding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                          vertical: 14.h,
                                        ),
                                      ),
                                      onChanged: (value) {
                                        setState(() {
                                          _searchQuery = value;
                                        });
                                      },
                                    ),
                                  ),

                                  // Popular Searches
                                  if (_searchQuery.isEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(top: 12.h),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _getPopularSearches(),
                                            style: GoogleFonts.poppins(
                                              fontSize: 11.sp,
                                              color: Colors.grey.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 8.h),
                                          Wrap(
                                            spacing: 8.w,
                                            runSpacing: 8.h,
                                            children: _popularSearchTerms.map((
                                              term,
                                            ) {
                                              return ActionChip(
                                                label: Text(
                                                  term,
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 11.sp,
                                                    color: Colors.red.shade700,
                                                  ),
                                                ),
                                                onPressed: () =>
                                                    _performSearch(term),
                                                backgroundColor:
                                                    Colors.red.shade50,
                                                elevation: 0,
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: 8.w,
                                                  vertical: 4.h,
                                                ),
                                              );
                                            }).toList(),
                                          ),
                                        ],
                                      ),
                                    ),

                                  // Search Results Count
                                  if (_searchQuery.isNotEmpty)
                                    Padding(
                                      padding: EdgeInsets.only(top: 8.h),
                                      child: Align(
                                        alignment: Alignment.centerRight,
                                        child: Text(
                                          "${_filteredServiceIndices.length} ${_isEnglish ? "results found" : "முடிவுகள் கிடைத்தன"}",
                                          style: GoogleFonts.poppins(
                                            fontSize: 11.sp,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),

                          // Only show banner if not searching
                          if (!_isSearching) ...[
                            SizedBox(height: 15.h),

                            /// BANNER SLIDER WITH ENHANCED ANIMATION
                            TweenAnimationBuilder(
                              duration: const Duration(milliseconds: 600),
                              tween: Tween<double>(begin: 0.9, end: 1.0),
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value,
                                  child: child,
                                );
                              },
                              child: CarouselSlider(
                                options: CarouselOptions(
                                  height: 180.h,
                                  autoPlay: true,
                                  enlargeCenterPage: true,
                                  enlargeFactor: 0.25,
                                  autoPlayInterval: const Duration(seconds: 4),
                                  viewportFraction: 0.92,
                                  onPageChanged: (index, reason) {
                                    setState(() {
                                      _currentCarouselIndex = index;
                                    });
                                  },
                                ),
                                items: [
                                  _buildBannerCard(
                                    title: _getBannerTitle(0),
                                    subtitle: _getBannerSubtitle(0),
                                    description: _getBannerDescription(0),
                                    imageUrl:
                                        "https://naadiastrologyonline.com/wp-content/uploads/2023/08/008.jpg",
                                    onTap: () {
                                      Get.to(() => const WhatIsNadiAstrology());
                                    },
                                    learnMoreText: _getLearnMoreButtonText(),
                                  ),
                                  _buildBannerCard(
                                    title: _getBannerTitle(1),
                                    subtitle: _getBannerSubtitle(1),
                                    description: _getBannerDescription(1),
                                    imageUrl:
                                        "https://5.imimg.com/data5/SELLER/Default/2021/4/SU/XD/XM/6014753/3g4a2610-size-33cm-x-20cm-x-43cm-weight-10-940kg-prize-46-800-500x500.JPG",
                                    onTap: () {
                                      Get.to(() => const OurServices());
                                    },
                                    learnMoreText: _getLearnMoreButtonText(),
                                  ),
                                  _buildBannerCard(
                                    title: _getBannerTitle(2),
                                    subtitle: _getBannerSubtitle(2),
                                    description: _getBannerDescription(2),
                                    imageUrl:
                                        "https://m.media-amazon.com/images/I/71tJGTm+RLL._AC_UF894,1000_QL80_.jpg",
                                    onTap: () {
                                      Get.to(() => const Homam());
                                    },
                                    learnMoreText: _getLearnMoreButtonText(),
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 8.h),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                for (int i = 0; i < 3; i++)
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 300),
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 4.w,
                                    ),
                                    height: 6.h,
                                    width: _currentCarouselIndex == i
                                        ? 20.w
                                        : 6.w,
                                    decoration: BoxDecoration(
                                      color: _currentCarouselIndex == i
                                          ? Colors.red
                                          : Colors.grey.shade400,
                                      borderRadius: BorderRadius.circular(3.r),
                                    ),
                                  ),
                              ],
                            ),

                            SizedBox(height: 15.h),
                          ],

                          /// SECTION HEADER: Services
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _getServicesHeader(),
                                        style: GoogleFonts.poppins(
                                          fontSize: 18.sp,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.grey.shade800,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                      ),
                                      Container(
                                        width: 40.w,
                                        height: 3.h,
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(
                                            2.r,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (!_isSearching)
                                  TextButton(
                                    onPressed: () {
                                      Get.to(() => const OurServices());
                                    },
                                    style: TextButton.styleFrom(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 0,
                                      ),
                                      minimumSize: Size(0, 0),
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    child: Text(
                                      _getViewAllText(),
                                      style: GoogleFonts.poppins(
                                        color: Colors.red,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          if (!_isSearching)
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  _getServicesSubheader(),
                                  style: GoogleFonts.poppins(
                                    fontSize: 12.sp,
                                    color: Colors.grey.shade600,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),

                          SizedBox(height: 15.h),

                          /// SERVICE GRID WITH SEARCH RESULTS
                          if (_isSearching && _filteredServiceIndices.isEmpty)
                            Container(
                              padding: EdgeInsets.symmetric(
                                vertical: 50.h,
                                horizontal: 20.w,
                              ),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 60.sp,
                                    color: Colors.grey.shade400,
                                  ),
                                  SizedBox(height: 16.h),
                                  Text(
                                    _getNoResultsFound(),
                                    style: GoogleFonts.poppins(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                  SizedBox(height: 8.h),
                                  Text(
                                    _getTryDifferentSearch(),
                                    style: GoogleFonts.poppins(
                                      fontSize: 12.sp,
                                      color: Colors.grey.shade500,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 20.h),
                                  ElevatedButton.icon(
                                    onPressed: _clearSearch,
                                    icon: Icon(Icons.clear, size: 18.sp),
                                    label: Text(_getClearSearch()),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red,
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          20.r,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          else
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _filteredServiceIndices.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 12.w,
                                      mainAxisSpacing: 12.h,
                                      childAspectRatio: 0.7,
                                    ),
                                itemBuilder: (context, index) {
                                  final originalIndex =
                                      _filteredServiceIndices[index];
                                  final price = (originalIndex == 5)
                                      ? _getConsultationPrice()
                                      : _getServicePrice();

                                  return TweenAnimationBuilder(
                                    duration: Duration(
                                      milliseconds: 400 + (index * 80),
                                    ),
                                    tween: Tween<double>(begin: 0.0, end: 1.0),
                                    builder: (context, value, child) {
                                      return Transform.scale(
                                        scale: 0.8 + (value * 0.2),
                                        child: Opacity(
                                          opacity: value,
                                          child: child,
                                        ),
                                      );
                                    },
                                    child: _buildServiceCard(
                                      name: _getServiceName(originalIndex),
                                      price: price,
                                      imageUrl: _getServiceImageUrl(
                                        originalIndex,
                                      ),
                                      onTap: () {
                                        switch (originalIndex) {
                                          case 0:
                                            Get.to(
                                              () => const WhyNaadiAstrology(),
                                            );
                                            break;
                                          case 1:
                                            Get.to(
                                              () => const WhatIsNadiAstrology(),
                                            );
                                            break;
                                          case 2:
                                            Get.to(
                                              () =>
                                                  const NaadiReadingAndProcedure(),
                                            );
                                            break;
                                          case 3:
                                            Get.to(() => const OurServices());
                                            break;
                                          case 4:
                                            Get.to(() => const Homam());
                                            break;
                                          case 5:
                                            Get.to(() => const Contact());
                                            break;
                                        }
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),

                          SizedBox(height: 20.h),

                          /// REMEDIES SECTION (only show when not searching)
                          if (!_isSearching)
                            TweenAnimationBuilder(
                              duration: const Duration(milliseconds: 700),
                              tween: Tween<double>(begin: 0.0, end: 1.0),
                              builder: (context, value, child) {
                                return Transform.translate(
                                  offset: Offset(0, 30 * (1 - value)),
                                  child: Opacity(opacity: value, child: child),
                                );
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                                padding: EdgeInsets.all(16.w),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      const Color(0xFFFFF3E0),
                                      const Color(0xFFFFE0B2),
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(20.r),
                                  border: Border.all(
                                    color: Colors.red.shade100,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            _getRemediesTitle(),
                                            style: GoogleFonts.poppins(
                                              fontSize: 18.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.red.shade800,
                                            ),
                                          ),
                                          SizedBox(height: 5.h),
                                          Text(
                                            _getHomamPoojasText(),
                                            style: GoogleFonts.poppins(
                                              fontSize: 14.sp,
                                              color: Colors.red.shade600,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 5.h),
                                          Text(
                                            _getRemediesDescription(),
                                            style: GoogleFonts.poppins(
                                              fontSize: 11.sp,
                                              color: Colors.grey.shade700,
                                            ),
                                          ),
                                          SizedBox(height: 10.h),
                                          ElevatedButton(
                                            onPressed: () {
                                              Get.to(() => const Homam());
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(25.r),
                                              ),
                                              minimumSize: Size(100.w, 35.h),
                                              elevation: 3,
                                            ),
                                            child: Text(
                                              _getLearnMoreText(),
                                              style: GoogleFonts.poppins(
                                                fontSize: 12.sp,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12.r),
                                      child: Image.network(
                                        "https://m.media-amazon.com/images/I/71tJGTm+RLL._AC_UF894,1000_QL80_.jpg",
                                        height: 100.h,
                                        width: 100.w,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                          SizedBox(height: 30.h),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.red.shade50, Colors.white],
          ),
        ),
        child: Column(
          children: [
            // Drawer Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 40.h,
                bottom: 20.h,
                left: 20.w,
                right: 20.w,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.red.shade700, Colors.red.shade900],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(50.r),
                    ),
                    child: Icon(Icons.spa, color: Colors.white, size: 32.sp),
                  ),
                  SizedBox(height: 12.h),
                  Obx(
                    () => Text(
                      _getAppBarTitle(),
                      style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 18.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    _isEnglish
                        ? "Ancient Nadi Astrology"
                        : "பண்டைய நாடி ஜோதிடம்",
                    style: GoogleFonts.poppins(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              ),
            ),
            // Drawer Items
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(
                    icon: Icons.home,
                    title: _getDrawerHomeText(),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    icon: Icons.help_outline,
                    title: _getDrawerWhatIsNadiText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const WhatIsNadiAstrology());
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.question_answer,
                    title: _getDrawerWhyNadiText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const WhyNaadiAstrology());
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.menu_book,
                    title: _getDrawerReadingProcedureText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const NaadiReadingAndProcedure());
                    },
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    icon: Icons.work,
                    title: _getDrawerOurServicesText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const OurServices());
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.auto_awesome,
                    title: _getDrawerHomamText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const Homam());
                    },
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    icon: Icons.contact_support,
                    title: _getDrawerContactText(),
                    onTap: () {
                      Navigator.pop(context);
                      Get.to(() => const Contact());
                    },
                  ),
                  _buildDrawerItem(
                    icon: Icons.info_outline,
                    title: _getDrawerAboutText(),
                    onTap: () {
                      Navigator.pop(context);
                      _showAboutDialog();
                    },
                  ),
                  _buildDivider(),
                  _buildDrawerItem(
                    icon: Icons.language,
                    title: _getDrawerLanguageText(),
                    onTap: () {
                      Navigator.pop(context);
                      languageController.toggleLanguage();
                    },
                  ),
                  SizedBox(height: 20.h),
                  // Version info
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      children: [
                        Divider(color: Colors.grey.shade300),
                        SizedBox(height: 8.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.info,
                              size: 12.sp,
                              color: Colors.grey.shade500,
                            ),
                            SizedBox(width: 4.w),
                            Text(
                              "${_getDrawerVersionText()} 1.0.0",
                              style: GoogleFonts.poppins(
                                fontSize: 10.sp,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.red.shade700, size: 22.sp),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14.sp,
          fontWeight: FontWeight.w500,
          color: Colors.grey.shade800,
        ),
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        size: 14.sp,
        color: Colors.grey.shade400,
      ),
      onTap: onTap,
      hoverColor: Colors.red.shade50,
      splashColor: Colors.red.shade100,
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Divider(color: Colors.grey.shade200, thickness: 1),
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        title: Obx(
          () => Text(
            _isEnglish ? "About Us" : "எங்களை பற்றி",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.bold,
              color: Colors.red.shade700,
            ),
          ),
        ),
        content: Obx(
          () => Text(
            _isEnglish
                ? "Nadi Astrology is an ancient form of Indian astrology that provides insights into your past, present, and future through ancient palm leaf manuscripts. Our mission is to preserve and share this sacred knowledge to help people find solutions to life's challenges."
                : "நாடி ஜோதிடம் என்பது பண்டைய இந்திய ஜோதிடத்தின் ஒரு வடிவமாகும், இது பண்டைய பனை ஓலை கையெழுத்துப் பிரதிகள் மூலம் உங்கள் கடந்த காலம், நிகழ்காலம் மற்றும் எதிர்காலம் பற்றிய நுண்ணறிவுகளை வழங்குகிறது. வாழ்க்கையின் சவால்களுக்கு தீர்வுகளைக் கண்டறிய மக்களுக்கு உதவும் இந்த புனித அறிவைப் பாதுகாத்து பகிர்ந்து கொள்வதே எங்கள் நோக்கமாகும்.",
            style: GoogleFonts.poppins(fontSize: 13.sp),
            textAlign: TextAlign.justify,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: Text(
              _isEnglish ? "Close" : "மூடு",
              style: GoogleFonts.poppins(),
            ),
          ),
        ],
      ),
    );
  }

  String _getServiceImageUrl(int index) {
    const images = [
      "https://karurnaadijothidam.com/images/23.jpg",
      "https://karurnaadijothidam.com/images/26.jpg",
      "https://karurnaadijothidam.com/images/24.jpg",
      "https://m.media-amazon.com/images/I/81qZD99IHgL._AC_UF894,1000_QL80_.jpg",
      "https://i.pinimg.com/236x/c6/ae/2e/c6ae2e1330dad7b72174a7fa8eb885d6.jpg",
      "https://i.ytimg.com/vi/8AHiM4PBh-Q/hq720_2.jpg?sqp=-oaymwEYCI4CEOADSFryq4qpAwoIARUAAIhC0AEB&rs=AOn4CLDjQf1_GM8iBNOhxiMv1mDvIFJNdQ",
    ];
    return images[index];
  }

  Widget _buildAppBarIcon({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(30.r),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          padding: EdgeInsets.all(8.w),
          child: Icon(icon, color: Colors.white, size: 22.sp),
        ),
      ),
    );
  }

  /// Enhanced Banner Card with hover effect
  Widget _buildBannerCard({
    required String title,
    required String subtitle,
    required String description,
    required String imageUrl,
    required VoidCallback onTap,
    required String learnMoreText,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 300),
        tween: Tween<double>(begin: 1.0, end: 1.0),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 5.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20.r),
                child: Row(
                  children: [
                    Expanded(
                      flex: 6,
                      child: Padding(
                        padding: EdgeInsets.all(12.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              title,
                              style: GoogleFonts.poppins(
                                fontSize: 14.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.red.shade700,
                              ),
                            ),
                            SizedBox(height: 2.h),
                            Text(
                              subtitle,
                              style: GoogleFonts.poppins(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey.shade800,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Flexible(
                              child: Text(
                                description,
                                style: GoogleFonts.poppins(
                                  fontSize: 9.sp,
                                  color: Colors.grey.shade600,
                                ),
                                maxLines: 5,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 5.h,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(15.r),
                              ),
                              child: Text(
                                learnMoreText,
                                style: GoogleFonts.poppins(
                                  fontSize: 9.sp,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 5,
                      child: Container(
                        height: double.infinity,
                        color: Colors.grey.shade50,
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.fill,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey.shade200,
                              child: Icon(
                                Icons.image_not_supported,
                                size: 40.sp,
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// Enhanced Service Card with hover scale animation
  Widget _buildServiceCard({
    required String name,
    required String price,
    required String imageUrl,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: TweenAnimationBuilder(
        duration: const Duration(milliseconds: 200),
        tween: Tween<double>(begin: 1.0, end: 1.0),
        builder: (context, value, child) {
          return Transform.scale(
            scale: value,
            child: MouseRegion(
              onEnter: (_) {
                setState(() {});
              },
              onExit: (_) {
                setState(() {});
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16.r),
                      ),
                      child: Stack(
                        children: [
                          Image.network(
                            imageUrl,
                            height: 110.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 110.h,
                                width: double.infinity,
                                color: Colors.red.shade50,
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 30.sp,
                                  color: Colors.red.shade300,
                                ),
                              );
                            },
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.black.withOpacity(0.3),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            name,
                            style: GoogleFonts.poppins(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade800,
                              height: 1.3,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 6.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.w,
                              vertical: 4.h,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Text(
                              price,
                              style: GoogleFonts.poppins(
                                fontSize: 10.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.red.shade700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
