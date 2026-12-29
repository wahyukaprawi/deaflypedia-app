import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/df_top_toast.dart';

class BonusToast extends DfTopToast {
  BonusToast()
    : super(
        icon: AppAssets.icParty,
        iconSize: 20,
        message: 'Yeay! Kamu dapat 15 XP hari ini!',
        width: 254,
      );
}
