import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/config/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

/// Tombol utama Deaflypedia. Menggantikan CustomButton, CustomButtonOff,
/// CustomButtonCheck(Off), CustomButtonNextQuiz & CustomButtonNextVocabulary V1.
///
/// - `onPressed == null` → tampil disabled (warna hijau pudar).
/// - `showArrow` → bulatan panah di kanan (gaya tombol onboarding).
/// - `color` → warna custom (mis. merah saat jawaban salah di quiz).
class DfButton extends StatelessWidget {
  const DfButton({
    required this.label,
    required this.onPressed,
    this.showArrow = false,
    this.color,
    this.isLoading = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool showArrow;
  final Color? color;
  final bool isLoading;

  bool get _enabled => onPressed != null && !isLoading;

  @override
  Widget build(BuildContext context) {
    final background = _enabled
        ? (color ?? AppColors.primary)
        : AppColors.primaryDisabled;
    final foreground = _enabled ? AppColors.white : AppColors.offWhite;
    final circle = _enabled
        ? AppColors.primaryDark
        : AppColors.primaryDisabledDark;

    return Semantics(
      button: true,
      enabled: _enabled,
      label: label,
      child: GestureDetector(
        onTap: _enabled ? onPressed : null,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 50,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(50),
          ),
          child: isLoading
              ? const Center(
                  child: SizedBox.square(
                    dimension: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      color: AppColors.white,
                    ),
                  ),
                )
              : showArrow
              ? Row(
                  children: [
                    const SizedBox(width: 15),
                    Expanded(
                      child: Text(
                        label,
                        style: AppTextStyles.button.copyWith(color: foreground),
                      ),
                    ),
                    Container(
                      width: 35,
                      height: 35,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: circle,
                      ),
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18,
                        color: foreground,
                      ),
                    ),
                  ],
                )
              : Center(
                  child: Text(
                    label,
                    style: AppTextStyles.button.copyWith(color: foreground),
                  ),
                ),
        ),
      ),
    );
  }
}
