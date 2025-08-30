import 'dart:async';
import 'package:audioplayers/audioplayers.dart';
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/core/utils/showbottomsheet.dart';
import 'package:malak/features/home_features/contacts/notifier/contact_notifier.dart';
import 'package:malak/features/home_features/home_pages/model/get_feed.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/daily_affiremations.dart';
import 'package:malak/features/home_features/home_pages/notifier/Provider/get_feed.dart';
import 'package:malak/features/home_features/home_pages/notifier/feed_notifier.dart';
import 'package:malak/features/home_features/home_pages/view/prayer_request_detail.dart';
import 'package:malak/features/home_features/messages/model/pagination_response.dart';
import 'package:malak/features/home_features/profile/view/notification_page.dart';
import 'package:malak/features/home_features/profile/view/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;

class HasImportedContactsNotifier extends StateNotifier<bool> {
  HasImportedContactsNotifier() : super(false);

  Future<void> loadImportStatus() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool('has_imported_contacts') ?? false;
  }

  Future<void> markAsImported() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_imported_contacts', true);
    state = true;
  }

  Future<void> resetImportStatus() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_imported_contacts', false);
    state = false;
  }
}

final hasImportedContactsProvider =
    StateNotifierProvider<HasImportedContactsNotifier, bool>(
      (ref) => HasImportedContactsNotifier(),
    );

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  bool _showPrayerRequests = false;
  bool _isImportingContacts = false;
  int currentIndex = 0;
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      final homeFeed = ref.read(homeFeedNotifierProvider.notifier);
      if (homeFeed.canLoadMore()&&scrollController.position.pixels >=
          scrollController.position.maxScrollExtent) {
        homeFeed.loadMore();
      }
    });
    Future.microtask(
      () => ref.read(hasImportedContactsProvider.notifier).loadImportStatus(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final feedProvider = ref.watch(getFeedProvider);
    // final feedProvider = ref.watch(getFeedAndAffirmationProvider);
    final dailyAffirmation = ref.watch(getrDailyAffermationsProvider);
    final hasImportedContacts = ref.watch(hasImportedContactsProvider);

    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(gradient: MalakColors.primaryGradient),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 231.h,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(38),
                ),
                color: MalakColors.white,
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Image.asset(
                      'assets/images/ic_wing_2.png',
                      height: 180,
                      width: 168,
                    ),
                  ),
                  Positioned(
                    top: 85,
                    right: 24,
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            ShowBottomDynamicSheet().showDynamicBottomSheet(
                              context,
                              NotificationPage(),
                            );
                          },
                          child: Image.asset(
                            'assets/images/ic_notification.png',
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                        16.horizontalSpace,
                        InkWell(
                          onTap: () {
                            ShowBottomDynamicSheet().showDynamicBottomSheet(
                              context,
                              SettingsPage(),
                            );
                          },
                          child: Image.asset(
                            'assets/images/ic_setting.png',
                            height: 24.h,
                            width: 24.w,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      75.verticalSpace,
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 24),
                                child: Image.asset(
                                  'assets/images/ic_splash2.png',
                                  height: 70.h,
                                  width: 56.w,
                                ),
                              ),
                              15.verticalSpace,
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(
                                  'Greetings!',
                                  style: TextStyle(
                                    color: const Color(0xFF003D4F),
                                    fontSize: 24.sp,
                                    fontWeight: FontWeight.w700,
                                    height: 1,
                                    letterSpacing: -1.44,
                                  ),
                                ),
                              ),
                              8.verticalSpace,
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Text(
                                  'Sending blessings your way.',
                                  maxLines: 2,
                                  style: TextStyle(
                                    color: const Color(0xFF57767F),
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.w400,
                                    height: 1.30,
                                    letterSpacing: -0.32,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: scrollController,
                physics: AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (_showPrayerRequests || hasImportedContacts) ...[
                        AsyncWidget(
                          value: dailyAffirmation,
                          data: (data) {
                            final affirmationList = data;
                            return Column(
                              children: [
                                if (affirmationList.isNotEmpty) ...[
                                  15.verticalSpace,
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      "Daily Affirmation",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w400,
                                        color: MalakColors.chatContainer,
                                      ),
                                    ),
                                  ),
                                  8.verticalSpace,
                                  // 🧠 Display Affirmation Card
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 150,
                                        child: Swiper(
                                          itemCount: affirmationList.length,
                                          loop: false,
                                          viewportFraction: 0.75,
                                          scale: 0.9,
                                          index: currentIndex,
                                          onIndexChanged:
                                              (i) => setState(
                                                () => currentIndex = i,
                                              ),
                                          itemBuilder: (context, i) {
                                            final item = affirmationList[i];
                                            return Container(
                                              padding: const EdgeInsets.only(
                                                top: 8,
                                                left: 11,
                                                right: 11,
                                                bottom: 8,
                                              ),
                                              decoration: BoxDecoration(
                                                color: MalakColors.white,
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                boxShadow: [
                                                  BoxShadow(
                                                    color: Colors.black12,
                                                    blurRadius: 8,
                                                    offset: Offset(0, 4),
                                                  ),
                                                ],
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    item.content ?? "",
                                                    style: TextStyle(
                                                      color:
                                                          MalakColors.primary,
                                                    ),
                                                    softWrap: true,
                                                    maxLines: 5,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                  Spacer(),
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Text(
                                                      timeago.format(
                                                        item.createdAt != null
                                                            ? DateTime.parse(
                                                              item.createdAt!,
                                                            )
                                                            : DateTime.now(),
                                                      ),
                                                      style: TextStyle(
                                                        fontSize: 9,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                          pagination: SwiperPagination(),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            );
                          },
                        ),
                        25.verticalSpace,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Text(
                            "PRAYER REQUESTS",
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w400,
                              color: MalakColors.chatContainer,
                            ),
                          ),
                        ),
                        8.verticalSpace,
                        PaginationWidgetB<Feed, PaginationResponse<Feed>>(
                          //  scrollController: scrollController,
                          value: ref.watch(homeFeedNotifierProvider),
                          itemBuilder: (int index, Feed data) {
                            return InkWell(
                              onTap: () {
                                context.navigateTo(
                                  PrayerRequestDetail(
                                    showImage2: data.filePath != null,
                                    showprogressBar: data.filePath != null,
                                    feedIndex: data,
                                    audioUrl: data.filePath,
                                  ),
                                );
                              },
                              child: PrayerRequest(item: data),
                            );
                          },
                          onLoadMore:
                              ref
                                  .read(homeFeedNotifierProvider.notifier)
                                  .loadMore,
                          separator: 24.verticalSpace,
                          emptyWidget: const SizedBox(),
                          canLoadMore:
                              ref
                                  .read(homeFeedNotifierProvider.notifier)
                                  .canLoadMore,
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          scrollDirection: Axis.vertical,
                        ),
                      ] else if (!hasImportedContacts) ...[
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 66),
                          child: Image.asset('assets/images/ic_home_image.png'),
                        ),
                        37.verticalSpace,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 47),
                          child: Text(
                            textAlign: TextAlign.center,
                            'Inspire family, friends and groups near or far.',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w400,
                              color: MalakColors.primary,
                              height: 1.20,
                              letterSpacing: -0.96,
                            ),
                          ),
                        ),
                        40.verticalSpace,
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24),
                          child: ElevatedButton(
                            onPressed: () async {
                              // _manualFetchContacts();
                              setState(() => _isImportingContacts = true);
                              await ref
                                  .read(homeNotifierProvider.notifier)
                                  .fetchContact();

                              if (mounted) {
                                setState(() {
                                  _showPrayerRequests = true;
                                  _isImportingContacts = false;
                                });
                              }
                            },
                            child:
                                _isImportingContacts
                                    ? const CircularProgressIndicator()
                                    : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          'assets/images/ic_add.png',
                                          height: 16.h,
                                          width: 16.w,
                                        ),
                                        16.horizontalSpace,
                                        const Text('Import Contact'),
                                      ],
                                    ),
                          ),
                        ),
                      ],

                      124.verticalSpace,
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrayerRequest extends ConsumerStatefulWidget {
  final Feed item;
  PrayerRequest({super.key, required this.item});
  @override
  ConsumerState<PrayerRequest> createState() => _PrayerRequestState();
}

class _PrayerRequestState extends ConsumerState<PrayerRequest> {
  late AudioPlayer _player;
  bool _isPlaying = false;
  bool _isLooping = false;
  bool _isLoading = false;
  Duration _current = Duration.zero;
  Duration _total = Duration.zero;
  bool isLiked = false;
  var totalLikes = 0;
  @override
  void initState() {
    super.initState();
    isLiked = widget.item.isLikedByUser ?? false;
    totalLikes = widget.item.totalLikes ?? 0;
    _player = AudioPlayer();
    _player.onPlayerStateChanged.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state == PlayerState.playing;
          if (state == PlayerState.playing ||
              state == PlayerState.paused ||
              state == PlayerState.stopped) {
            _isLoading = false;
          }
        });
      }
    });

    _player.onPositionChanged.listen((pos) {
      if (mounted) {
        setState(() {
          _current = pos;
        });
      }
    });

    _player.onDurationChanged.listen((dur) {
      if (mounted
      //  && dur != null
      ) {
        setState(() {
          _total = dur;
          _isLoading = false;
        });
      }
    });

    _player.onPlayerComplete.listen((_) {
      if (mounted) {
        if (_isLooping) {
          _player.seek(Duration.zero);
          _player.resume();
          setState(() {
            _current = Duration.zero;
          });
        } else {
          setState(() {
            _isPlaying = false;
            _current = Duration.zero;
          });
          _player.seek(Duration.zero);
        }
      }
    });
  }

  void _togglePlayPause() async {
    if (_isPlaying) {
      await _player.pause();
      return;
    }

    setState(() => _isLoading = true);

    try {
      final fullUrl = "${AppUrls.imageBaseUrl}${widget.item.filePath!}";
      final parsedUri = Uri.tryParse(fullUrl);
      if (parsedUri == null || !parsedUri.isAbsolute) {
        debugPrint("Invalid URL: $fullUrl");
        setState(() => _isLoading = false);
        return;
      }

      await _player
          .setSource(UrlSource(fullUrl))
          .timeout(
            Duration(seconds: 30),
            onTimeout: () {
              throw TimeoutException('Audio load timeout');
            },
          );

      await _player.resume();
    } catch (e) {
      debugPrint("Error playing audio: $e");
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Audio playback failed")));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  String formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60);
    final seconds = d.inSeconds.remainder(60);
    return "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    void toggleLike() {
      final wasLiked = widget.item.isLikedByUser ?? false;

      setState(() {
        if (wasLiked) {
          widget.item.totalLikes = (widget.item.totalLikes ?? 0) - 1;
        } else {
          widget.item.totalLikes = (widget.item.totalLikes ?? 0) + 1;
        }
        widget.item.isLikedByUser = !wasLiked;
      });

      ref
          .read(feedNotifierProvider.notifier)
          .likeDislike(widget.item.id ?? 0, wasLiked ? 0 : 1);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        16.horizontalSpace,
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: MalakColors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.h,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: const EdgeInsets.all(2.0),
                      child:
                          widget.item.user!.profilePicture != null
                              ? NetworkImageWidget(
                                cacheImages: true,
                                imageUrl:
                                    "${AppUrls.imageBaseUrl}${widget.item.user!.profilePicture}",
                              )
                              : Container(
                                height: 48.h,
                                width: 48.w,
                                decoration: BoxDecoration(
                                  color: Colors.black,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: SvgPicture.asset(
                                    "assets/images/dummy_user.svg",
                                    height: 24.h,
                                    width: 24.w,
                                  ),
                                ),
                              ),
                    ),
                  ),
                  10.horizontalSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.item.user!.name ?? '',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                          color: MalakColors.primary,
                        ),
                      ),
                      Text(
                        timeago.format(widget.item.createdAt ?? DateTime.now()),
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w400,
                          color: MalakColors.chatContainer,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  Image.asset(
                    'assets/images/ic_more.png',
                    height: 24,
                    width: 24,
                  ),
                ],
              ),
              20.verticalSpace,
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: MalakColors.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.item.filePath != null) ...[
                          Stack(
                            alignment: Alignment.center,
                            children: [
                              SvgPicture.asset(
                                'assets/images/background.svg',
                                width: 115,
                              ),
                              if (_isLoading) ...[
                                SizedBox(
                                  height: 30,
                                  width: 30,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      MalakColors.white,
                                    ),
                                  ),
                                ),
                              ] else ...[
                                InkWell(
                                  onTap: _togglePlayPause,
                                  child: Image.asset(
                                    _isPlaying
                                        ? 'assets/images/ic_pause.png'
                                        : 'assets/images/ic_play.png',
                                    height: 56.h,
                                    width: 56.w,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          16.horizontalSpace,
                        ],
                        Expanded(
                          child: Text(
                            '${widget.item.text ?? ''}',
                            style: TextStyle(color: MalakColors.primary),
                          ),
                        ),
                      ],
                    ),
                    if (widget.item.filePath != null) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Slider(
                            activeColor: MalakColors.textSecondary,
                            inactiveColor: MalakColors.textSecondary.withValues(
                              alpha: 0.3,
                            ),
                            value:
                                _total.inSeconds > 0
                                    ? _current.inSeconds
                                        .clamp(0, _total.inSeconds)
                                        .toDouble()
                                    : 0.0,
                            max:
                                _total.inSeconds > 0
                                    ? _total.inSeconds.toDouble()
                                    : 1.0,
                            onChanged: (value) {
                              _player.seek(Duration(seconds: value.round()));
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  formatDuration(_current),
                                  style: TextStyle(
                                    color: MalakColors.primary,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  formatDuration(_total),
                                  style: TextStyle(
                                    color: MalakColors.primary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          8.verticalSpace,
                        ],
                      ),
                    ],
                    // 18.verticalSpace,
                  ],
                ),
              ),
              15.verticalSpace,
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 11),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: toggleLike,
                      child: Image.asset(
                        (widget.item.isLikedByUser ?? false)
                            ? 'assets/images/ic_like_2.png'
                            : 'assets/images/ic_like.png',
                        height: 24.h,
                        width: 24.w,
                        color: MalakColors.primary,
                      ),
                    ),
                    6.horizontalSpace,
                    Text(
                      widget.item.totalLikes?.toString() ?? '',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: MalakColors.primary,
                      ),
                    ),
                    14.horizontalSpace,
                    InkWell(
                      onTap: () {
                        context.navigateTo(
                          PrayerRequestDetail(
                            showImage2: widget.item.filePath != null,
                            showprogressBar: widget.item.filePath != null,
                            feedIndex: widget.item,
                            audioUrl: widget.item.filePath,
                          ),
                        );
                      },
                      child: Image.asset(
                        'assets/images/ic_comment.png',
                        height: 24.h,
                        width: 24.w,
                      ),
                    ),
                    6.horizontalSpace,
                    Text(
                      widget.item.totalComments.toString(),
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w400,
                        color: MalakColors.primary,
                      ),
                    ),
                    14.horizontalSpace,
                    // InkWell(
                    //   onTap: () {},
                    //   //  ShareHelper.sharedPressed,
                    //   child: Image.asset(
                    //     'assets/images/ic_share.png',
                    //     height: 24.h,
                    //     width: 24.w,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class ContactPickerNotifier extends Notifier<Contact?> {
  @override
  Contact? build() {
    return null;
  }

  final contactPickerProvider =
      NotifierProvider<ContactPickerNotifier, Contact?>(
        () => ContactPickerNotifier(),
      );
}

final getPhoneContactProvider = StateNotifierProvider(
  (ref) => GetPhoneContactsNotifier(),
);

class GetPhoneContactsNotifier extends StateNotifier<ContactsState> {
  GetPhoneContactsNotifier() : super(ContactsInitial());
  Future<void> pickContact() async {
    try {
      final permission = await FlutterContacts.requestPermission();

      if (!permission) {
        state = ContactsPermissionDenied();
        return;
      }
      state = ContactsLoading();
      final contacts = await FlutterContacts.getContacts(
        withProperties: true,
        withPhoto: true,
      );
      state = ContactsLoaded(contacts);
    } catch (e) {
      state = ContactsError("Failed to load contacts");
    }
  }

  Future<void> addNewContact() async {
    final permission = await FlutterContacts.requestPermission();
    if (!permission) {
      state = ContactsPermissionDenied();
      return;
    }

    try {
      await FlutterContacts.openExternalInsert();
      pickContact();
    } catch (e) {
      state = ContactsError("Failed to open contact UI");
    }
  }
}

abstract class ContactsState {}

class ContactsInitial extends ContactsState {}

class ContactsLoading extends ContactsState {}

class ContactsLoaded extends ContactsState {
  final List<Contact> contacts;
  ContactsLoaded(this.contacts);
}

class ContactsPermissionDenied extends ContactsState {}

class ContactsError extends ContactsState {
  final String message;
  ContactsError(this.message);
}
