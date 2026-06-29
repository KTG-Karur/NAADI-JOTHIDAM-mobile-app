// view/videos.dart
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nadi_astrologer/controller/language_controller.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:get/get.dart';

class Videos extends StatefulWidget {
  const Videos({super.key});

  @override
  State<Videos> createState() => _VideosState();
}

class _VideosState extends State<Videos> {
  late final WebViewController _webViewController;
  String _currentVideoId = '';
  bool _isWebViewLoading = true;

  // Get the language controller
  final LanguageController languageController = Get.find<LanguageController>();

  // Get current language
  bool get _isEnglish => languageController.isEnglishValue;

  // Video data with bilingual titles and descriptions
  List<Map<String, String>> get _videos {
    if (_isEnglish) {
      return [
        {
          "title": "Siddhar Pooja Methods - Easan Naadi Jothidam",
          "duration": "15:30",
          "videoId": "jXWytQyb9GU",
          "description":
              "Shri Agathiyar Maha Siva Naadi Jothidam - Learn about Siddhar Pooja methods and procedures.",
        },
        {
          "title": "Introduction to Nadi Astrology",
          "duration": "12:45",
          "videoId": "dQw4w9WgXcQ",
          "description":
              "Basic introduction to Nadi Astrology and its benefits for your life journey.",
        },
        {
          "title": "Nadi Leaf Reading Process",
          "duration": "20:10",
          "videoId": "8AHiM4PBh-Q",
          "description":
              "Complete procedure of Nadi leaf reading and thumb impression identification process.",
        },
        {
          "title": "Benefits of Nadi Astrology",
          "duration": "18:30",
          "videoId": "jXWytQyb9GU",
          "description":
              "Discover how Nadi Astrology can help solve life problems and bring prosperity.",
        },
        {
          "title": "Remedies in Nadi Astrology",
          "duration": "22:15",
          "videoId": "8AHiM4PBh-Q",
          "description":
              "Learn about various remedies and homams suggested in Nadi Astrology.",
        },
      ];
    } else {
      return [
        {
          "title": "சித்தர் பூஜையின் வழிமுறைகள் - ஈசன் நாடி ஜோதிடம்",
          "duration": "15:30",
          "videoId": "jXWytQyb9GU",
          "description":
              "ஸ்ரீ அகத்தியர் மகா சிவ நாடி ஜோதிடம் - சித்தர் பூஜை முறைகள் மற்றும் நடைமுறைகளைப் பற்றி அறிக.",
        },
        {
          "title": "நாடி ஜோதிடத்திற்கு அறிமுகம்",
          "duration": "12:45",
          "videoId": "dQw4w9WgXcQ",
          "description":
              "நாடி ஜோதிடத்தின் அடிப்படை அறிமுகம் மற்றும் உங்கள் வாழ்க்கை பயணத்திற்கான அதன் நன்மைகள்.",
        },
        {
          "title": "நாடி ஓலை வாசிப்பு செயல்முறை",
          "duration": "20:10",
          "videoId": "8AHiM4PBh-Q",
          "description":
              "நாடி ஓலை வாசிப்பு மற்றும் கைரேகை அடையாளம் காணும் செயல்முறையின் முழுமையான நடைமுறை.",
        },
        {
          "title": "நாடி ஜோதிடத்தின் நன்மைகள்",
          "duration": "18:30",
          "videoId": "jXWytQyb9GU",
          "description":
              "நாடி ஜோதிடம் எவ்வாறு வாழ்க்கை பிரச்சினைகளை தீர்க்கவும் செழிப்பைக் கொண்டுவரவும் உதவும் என்பதைக் கண்டறியுங்கள்.",
        },
        {
          "title": "நாடி ஜோதிடத்தில் பரிகாரங்கள்",
          "duration": "22:15",
          "videoId": "8AHiM4PBh-Q",
          "description":
              "நாடி ஜோதிடத்தில் பரிந்துரைக்கப்பட்ட பல்வேறு பரிகாரங்கள் மற்றும் ஹோமங்களைப் பற்றி அறிக.",
        },
      ];
    }
  }

  // Translations
  String _getAppBarTitle() =>
      _isEnglish ? "Nadi Astrology Videos" : "நாடி ஜோதிட வீடியோக்கள்";
  String _getOpenInYouTubeText() =>
      _isEnglish ? "Open in YouTube App" : "YouTube ஆப்ஸில் திறக்க";
  String _getMoreVideosText() =>
      _isEnglish ? "More Videos" : "மேலும் வீடியோக்கள்";
  String _getVideosCountText() => _isEnglish ? "videos" : "வீடியோக்கள்";
  String _getYouTubeText() => _isEnglish ? "YouTube" : "யூடியூப்";

  @override
  void initState() {
    super.initState();
    _currentVideoId = _videos[0]['videoId']!;
    _initializeWebView();
  }

  void _initializeWebView() {
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            debugPrint('WebView progress: $progress%');
          },
          onPageStarted: (String url) {
            setState(() {
              _isWebViewLoading = true;
            });
          },
          onPageFinished: (String url) {
            setState(() {
              _isWebViewLoading = false;
            });
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView error: $error');
          },
        ),
      )
      ..loadRequest(
        Uri.parse(
          'https://www.youtube.com/embed/${_videos[0]['videoId']}?autoplay=0&rel=0',
        ),
      );
  }

  void _playVideo(String videoId) {
    setState(() {
      _currentVideoId = videoId;
      _isWebViewLoading = true;
      _webViewController.loadRequest(
        Uri.parse('https://www.youtube.com/embed/$videoId?autoplay=1&rel=0'),
      );
    });
  }

  Future<void> _launchYouTube(String videoId) async {
    final Uri url = Uri.parse("https://www.youtube.com/watch?v=$videoId");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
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
        () => Column(
          children: [
            /// Featured Video Player
            Container(
              color: Colors.black,
              height: 220.h,
              width: double.infinity,
              child: Stack(
                children: [
                  WebViewWidget(controller: _webViewController),
                  if (_isWebViewLoading)
                    Container(
                      color: Colors.black,
                      child: const Center(
                        child: CircularProgressIndicator(color: Colors.red),
                      ),
                    ),
                ],
              ),
            ),

            /// Video Title
            Container(
              padding: EdgeInsets.all(12.w),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _videos.firstWhere(
                      (v) => v['videoId'] == _currentVideoId,
                      orElse: () => _videos[0],
                    )['title']!,
                    style: GoogleFonts.poppins(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    _videos.firstWhere(
                      (v) => v['videoId'] == _currentVideoId,
                      orElse: () => _videos[0],
                    )['description']!,
                    style: GoogleFonts.poppins(
                      fontSize: 11.sp,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  GestureDetector(
                    onTap: () => _launchYouTube(_currentVideoId),
                    child: Row(
                      children: [
                        Icon(
                          Icons.open_in_browser,
                          size: 16.sp,
                          color: Colors.red,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          _getOpenInYouTubeText(),
                          style: GoogleFonts.poppins(
                            fontSize: 11.sp,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Playlist Header
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _getMoreVideosText(),
                    style: GoogleFonts.poppins(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  Text(
                    "${_videos.length} ${_getVideosCountText()}",
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),

            /// Video List
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: _videos.length,
                itemBuilder: (context, index) {
                  final video = _videos[index];
                  final isPlaying = _currentVideoId == video['videoId'];
                  return Container(
                    margin: EdgeInsets.only(bottom: 12.h),
                    decoration: BoxDecoration(
                      color: isPlaying ? Colors.red.shade50 : Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        color: isPlaying
                            ? Colors.red.shade200
                            : Colors.grey.shade200,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () {
                          _playVideo(video['videoId']!);
                        },
                        borderRadius: BorderRadius.circular(12.r),
                        child: Padding(
                          padding: EdgeInsets.all(12.w),
                          child: Row(
                            children: [
                              /// Thumbnail with Play Button
                              Stack(
                                children: [
                                  Container(
                                    width: 100.w,
                                    height: 70.h,
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: BorderRadius.circular(8.r),
                                      image: DecorationImage(
                                        image: NetworkImage(
                                          "https://img.youtube.com/vi/${video['videoId']}/mqdefault.jpg",
                                        ),
                                        fit: BoxFit.cover,
                                        onError: (exception, stackTrace) {
                                          // Handle image load error
                                        },
                                      ),
                                    ),
                                  ),
                                  Positioned.fill(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          8.r,
                                        ),
                                        color: Colors.black.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: Icon(
                                          Icons.play_circle_filled,
                                          color: Colors.white,
                                          size: 30.sp,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 12.w),

                              /// Video Info
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      video['title']!,
                                      style: GoogleFonts.poppins(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.grey.shade800,
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.schedule,
                                          size: 12.sp,
                                          color: Colors.grey.shade500,
                                        ),
                                        SizedBox(width: 4.w),
                                        Text(
                                          video['duration']!,
                                          style: GoogleFonts.poppins(
                                            fontSize: 10.sp,
                                            color: Colors.grey.shade500,
                                          ),
                                        ),
                                        SizedBox(width: 12.w),
                                        GestureDetector(
                                          onTap: () =>
                                              _launchYouTube(video['videoId']!),
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 8.w,
                                              vertical: 3.h,
                                            ),
                                            decoration: BoxDecoration(
                                              color: Colors.red.shade50,
                                              borderRadius:
                                                  BorderRadius.circular(12.r),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  Icons.open_in_new,
                                                  size: 10.sp,
                                                  color: Colors.red,
                                                ),
                                                SizedBox(width: 4.w),
                                                Text(
                                                  _getYouTubeText(),
                                                  style: GoogleFonts.poppins(
                                                    fontSize: 9.sp,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              /// Play/Open Button
                              IconButton(
                                onPressed: () {
                                  _launchYouTube(video['videoId']!);
                                },
                                icon: Icon(
                                  Icons.play_circle_outline,
                                  color: Colors.red,
                                  size: 28.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
