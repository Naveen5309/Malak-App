import 'package:share_plus/share_plus.dart';

class ShareHelper {
  static void sharedPressed(String messgae,String audioUrl) {
    String message = "${messgae}\n $audioUrl";
    // Share.share(message);
    SharePlus.instance.share(ShareParams(text: message));
  }
}
