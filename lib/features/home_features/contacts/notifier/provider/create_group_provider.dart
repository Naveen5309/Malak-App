import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:malak/features/home_features/contacts/model/create_group.dart';
import 'package:malak/features/home_features/contacts/params/create_group_parm.dart';

final createGroupProvider = NotifierProvider<CreateGroupNotifier, CreateGroup>(() {
  return CreateGroupNotifier();
});
