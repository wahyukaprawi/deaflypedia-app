import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ChoiceOptionStyle {
  const ChoiceOptionStyle({
    required this.index,
    required this.selected,
    required this.correctIndex,
    required this.answered,
  });

  final int index;
  final int? selected;
  final int correctIndex;
  final bool answered;

  bool get _isSelected => selected == index;
  bool get _isCorrect => index == correctIndex;
  bool get _isWrongPick => answered && _isSelected && !_isCorrect;

  Color get background {
    if (!answered) return AppColors.track;
    if (_isSelected) {
      return _isCorrect ? AppColors.primaryLight : AppColors.error;
    }
    if (_isCorrect) return Colors.transparent;
    return AppColors.track;
  }

  Color get border {
    if (!answered) {
      return _isSelected ? AppColors.primaryLight : Colors.transparent;
    }
    if (_isCorrect) return AppColors.primaryLight;
    if (_isSelected) return AppColors.error;
    return Colors.transparent;
  }

  Color get text => answered && _isSelected ? AppColors.white : AppColors.black;

  Color get badgeFill {
    if (!answered) return Colors.transparent;
    if (_isWrongPick) return AppColors.error;
    if (_isCorrect) return AppColors.primaryLight;
    return Colors.transparent;
  }

  Color get badgeBorder {
    if (!answered) {
      return _isSelected ? AppColors.primaryLight : AppColors.optionBorder;
    }
    if (_isCorrect) return AppColors.primaryLight;
    if (_isWrongPick) return AppColors.error;
    return AppColors.optionBorder;
  }

  IconData? get badgeIcon {
    if (!answered) return null;
    if (_isWrongPick) return Icons.close_rounded;
    if (_isCorrect) return Icons.check_rounded;
    return null;
  }
}

class ChoiceBadge extends StatelessWidget {
  const ChoiceBadge({required this.style, super.key});

  final ChoiceOptionStyle style;

  @override
  Widget build(BuildContext context) {
    final icon = style.badgeIcon;
    return Positioned(
      top: 10,
      right: 10,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: style.badgeFill,
          borderRadius: BorderRadius.circular(50),
          border: Border.all(color: style.badgeBorder, width: 2),
        ),
        child: icon == null
            ? null
            : Icon(icon, size: 18, color: AppColors.white),
      ),
    );
  }
}
