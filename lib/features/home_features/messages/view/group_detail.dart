import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:malak/core/utils/async_widget.dart';
import 'package:malak/core/utils/colors.dart';
import 'package:malak/core/utils/navigation.dart';
import 'package:malak/features/home_features/messages/model/group_detail.dart';
import 'package:malak/features/home_features/contacts/view/contact_page.dart';

class GroupDetailPage extends ConsumerStatefulWidget {
  final AsyncValue<GroupDetail> groupDetail;
  GroupDetailPage({super.key, required this.groupDetail});
  @override
  ConsumerState<GroupDetailPage> createState() => _GroupDetailPageState();
}

class _GroupDetailPageState extends ConsumerState<GroupDetailPage> {
  TextEditingController searchController = TextEditingController();
  String searchQuery = "";
  final FocusNode _focusNode = FocusNode();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: EdgeInsets.only(left: 24),
          child: GestureDetector(
            onTap: () {
              context.pop();
            },
            child: Image.asset('assets/images/ic_back_arrow.png'),
          ),
        ),
        title: Text(
          'View members detail',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: MalakColors.primary),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
          child: AsyncWidget(
            value: widget.groupDetail,
            data: (data) {
              final members = data.group?.members ?? [];
              final filteredMembers =
                  members.where((member) {
                    final name = member.user?.name ?? '';
                    final number = member.user?.phone ?? '';
                    return name.toLowerCase().contains(searchQuery.toLowerCase()) ||
                        number.toLowerCase().contains(searchQuery.toLowerCase());
                  }).toList();
              return Column(
                children: [
                  16.verticalSpace,
                  TextFormField(
                    onTapOutside: (event) {
                      _focusNode.unfocus();
                    },
                    textInputAction: TextInputAction.done,
                    controller: searchController,
                    cursorColor: MalakColors.primary,
                    style: TextStyle(fontSize: 16, color: MalakColors.primary),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: MalakColors.filledColor,
                      hintText: 'Search',
                      hintStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFAAC4CC),
                      ),
                      prefixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.asset(
                          'assets/images/ic_search_icon.png',
                          height: 16,
                          width: 16,
                          color: const Color(0xFFAAC4CC),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                  10.verticalSpace,
                  const Divider(color: Color(0xFFE2E2E2), thickness: 1),
                  filteredMembers.isEmpty
                      ? Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(
                              vertical: MediaQuery.sizeOf(context).height / 3.5,
                            ),
                            child: Center(child: Text("No User found")),
                          ),
                        ],
                      )
                      : ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: filteredMembers.length,
                        itemBuilder: (context, index) {
                          final memberDetails = filteredMembers[index];
                          return Contact(
                            countryCode: "+${memberDetails.user!.countryCode.toString()}",
                            userId: memberDetails.userId,
                            name: memberDetails.user!.name,
                            profileImage: memberDetails.user!.profilePicture,
                            phone: memberDetails.user!.phone,
                            showCheckbox: false,
                            // block: "block",
                          );
                        },
                        separatorBuilder:
                            (_, __) => const Divider(color: Color(0xFFE2E2E2), thickness: 1),
                      ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
