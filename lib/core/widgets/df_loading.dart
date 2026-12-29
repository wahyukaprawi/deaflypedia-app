import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:material_ui/material_ui.dart';

/// Kartu loading (logo bergoyang + "Mohon tunggu").
class DfLoading extends StatefulWidget {
  const DfLoading({super.key});

  /// Tampilkan sebagai dialog yang tidak bisa ditutup user.
  /// Tutup dengan `Navigator.of(context).pop()`.
  static Future<void> show(BuildContext context) => showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (_) =>
        const PopScope(canPop: false, child: Center(child: DfLoading())),
  );

  @override
  State<DfLoading> createState() => _DfLoadingState();
}

class _DfLoadingState extends State<DfLoading>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 1200),
    vsync: this,
  )..repeat(reverse: true);

  late final Animation<double> _offset = Tween<double>(
    begin: -5,
    end: 5,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 120,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _offset,
            builder: (context, child) => Transform.translate(
              offset: Offset(_offset.value, 0),
              child: child,
            ),
            child: const Image(
              width: 63,
              height: 59,
              image: AssetImage(AppAssets.icLogo),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Mohon tunggu',
            maxLines: 1,
            style: AppTextStyles.bodySmall.copyWith(
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }
}
