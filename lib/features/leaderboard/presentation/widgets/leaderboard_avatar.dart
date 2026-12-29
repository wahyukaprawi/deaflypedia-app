import 'package:deaflypedia_v2/core/constants/app_assets.dart';
import 'package:deaflypedia_v2/core/widgets/shimmer/app_shimmer.dart';
import 'package:material_ui/material_ui.dart';

class LeaderboardAvatar extends StatelessWidget {
  const LeaderboardAvatar({required this.url, required this.size, super.key});

  final String? url;
  final double size;

  Widget get _fallback => Image.asset(
    AppAssets.defaultImage,
    width: size,
    height: size,
    fit: BoxFit.cover,
  );

  @override
  Widget build(BuildContext context) {
    final url = this.url;
    return ClipOval(
      child: url == null
          ? _fallback
          : Image.network(
              url,
              width: size,
              height: size,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) => progress == null
                  ? child
                  : AppShimmer(
                      child: ShimmerBox(
                        width: size,
                        height: size,
                        circle: true,
                      ),
                    ),
              errorBuilder: (context, error, stackTrace) => _fallback,
            ),
    );
  }
}
