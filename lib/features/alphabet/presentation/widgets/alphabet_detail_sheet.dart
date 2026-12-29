import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:deaflypedia_v2/core/di/injection.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:deaflypedia_v2/core/widgets/sign_video.dart';
import 'package:deaflypedia_v2/features/alphabet/presentation/bloc/alphabet_detail_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AlphabetDetailSheet extends StatelessWidget {
  const AlphabetDetailSheet({required this.letter, super.key});

  static const double height = 340;
  static const double videoHeight = 220;

  final String letter;

  static Future<void> show(BuildContext context, String letter) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => BlocProvider(
        create: (_) => sl<AlphabetDetailCubit>()..load(letter),
        child: SizedBox(
          height: height,
          child: AlphabetDetailSheet(letter: letter),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 8),
              width: 108,
              height: 5,
              decoration: BoxDecoration(
                color: AppColors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Transform.translate(
              offset: const Offset(2.5, 0),
              child: Align(
                alignment: Alignment.centerRight,
                child: InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.sheetClose,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(
                      Icons.close_rounded,
                      size: 24,
                      semanticLabel: 'Tutup',
                    ),
                  ),
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -30),
              child: Semantics(
                header: true,
                child: Text(
                  letter,
                  style: GoogleFonts.poppins(
                    color: AppColors.black,
                    fontSize: 32,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Transform.translate(
              offset: const Offset(0, -20),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  height: videoHeight,
                  width: double.infinity,
                  child: BlocBuilder<AlphabetDetailCubit, AlphabetDetailState>(
                    builder: (context, state) => switch (state.status) {
                      AlphabetDetailStatus.loading => const AppShimmer(
                        child: ShimmerBox(
                          width: double.infinity,
                          height: videoHeight,
                          radius: 0,
                        ),
                      ),
                      AlphabetDetailStatus.ready => SignVideo(
                        url: state.sign!.videoUrl,
                        height: videoHeight,
                        iconSize: 28,
                      ),
                      AlphabetDetailStatus.failure => _SheetError(
                        message: state.errorMessage ?? '',
                        onRetry: () =>
                            context.read<AlphabetDetailCubit>().load(letter),
                      ),
                    },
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

class _SheetError extends StatelessWidget {
  const _SheetError({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.track,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: AppColors.black,
                fontSize: 14,
                fontWeight: FontWeight.w300,
              ),
            ),
            TextButton(
              onPressed: onRetry,
              child: Text(
                'Coba lagi',
                style: GoogleFonts.poppins(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
