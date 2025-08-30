import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/baseUrl.dart';
import 'package:malak/core/utils/colors.dart' show MalakColors;
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/core/utils/network_image.dart';
import 'package:malak/features/home_features/messages/model/block_users.dart';
import 'package:malak/features/home_features/messages/notifier/chat_notifier.dart';
import 'package:malak/features/home_features/messages/notifier/provider/block_users.dart';

class BlockUsers extends ConsumerStatefulWidget {
  const BlockUsers({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _BlockUsersState();
}

class _BlockUsersState extends ConsumerState<BlockUsers> {
  @override
  Widget build(BuildContext context) {
    final blockedUsers = ref.watch(getBlockUsersProvider);
    return SingleChildScrollView(
      child: AsyncWidget(
        value: blockedUsers,
        data: (data) {
          final blockUsers = data.data;
          return Column(
            children: [
              24.verticalSpace,
              Row(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () {
                        context.pop();
                      },
                      child: Padding(
                        padding: EdgeInsets.only(left: 14),
                        child: Image.asset(
                          'assets/images/ic_back_arrow.png',
                          height: 24.h,
                          width: 24.w,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: Text(
                        textAlign: TextAlign.center,
                        ' Blocked Users',
                        style: TextStyle(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: MalakColors.primary,
                        ),
                      ),
                    ),
                  ),
                  10.horizontalSpace
                  // Align(
                  //   alignment: Alignment.topRight,
                  //   child: InkWell(
                  //     onTap: () {
                  //       context.pop();
                  //     },
                  //     child: Padding(
                  //       padding: EdgeInsets.only(right: 14),
                  //       child: Image.asset(
                  //         'assets/images/ic_add.png',
                  //         height: 14.h,
                  //         width: 14.w,
                  //         color: MalakColors.primary,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
              24.verticalSpace,
              const Divider(color: Color(0xFFE2E2E2), thickness: 1),
              blockUsers!.isEmpty
                  ? Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.sizeOf(context).height / 3.5,
                        ),
                        child: Center(child: Text("No User Found ")),
                      ),
                    ],
                  )
                  : ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemCount: blockUsers.length,
                    itemBuilder: (context, index) {
                      final memberDetails = blockUsers[index];
                      return BlockedWidget(memberDetails: memberDetails);
                    },
                    separatorBuilder:
                        (_, __) => const Divider(color: Color(0xFFE2E2E2), thickness: 1),
                  ),
            ],
          );
        },
      ),
    );
  }
}

class BlockedWidget extends ConsumerWidget {
  final Block memberDetails;
  const BlockedWidget({super.key, required this.memberDetails});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAlias,
            child: Padding( 
              padding: const EdgeInsets.all(2.0),
              child:
                  (memberDetails.blockedUser?.profilePicture != null)
                      ? NetworkImageWidget(
                        cacheImages: true,
                        imageUrl:
                            "${AppUrls.imageBaseUrl}${memberDetails.blockedUser?.profilePicture}",
                      )
                      : Container(
                        height: 48.h,
                        width: 48.w,
                        decoration: BoxDecoration(color: Colors.black, shape: BoxShape.circle),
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
          16.horizontalSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                memberDetails.blockedUser?.name ?? '',
                style: TextStyle(
                  color: const Color(0xFF003D4F),
                  fontSize: 16,
                  fontFamily: 'Josefin Sans',
                  fontWeight: FontWeight.w700,
                  height: 1.50,
                ),
              ),
              Text(
                "+${memberDetails.blockedUser?.countryCode ?? ''}${memberDetails.blockedUser?.phone ?? ''}",
                style: TextStyle(
                  color: const Color(0xFF577680),
                  fontSize: 14,
                  fontFamily: 'Josefin Sans',
                  fontWeight: FontWeight.w500,
                  height: 1,
                ),
              ),
            ],
          ),
          Expanded(
            child: Align(
              alignment: Alignment.topRight,
              child: SizedBox(
                width: 100.w,
                height: 28.h,
                child: ElevatedButton(
                  onPressed: () {
                    ref.read(chatNotifierProvider.notifier).unBlock(memberDetails.blockedUser!.id!);
                  },
                  child: Text(
                    'Unblock',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontFamily: 'Josefin Sans',
                      fontWeight: FontWeight.w600,
                      height: 1.40,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
