import 'package:deaflypedia_v2/config/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppShimmer extends StatefulWidget {
  const AppShimmer({
    required this.child,
    this.baseColor = AppColors.shimmerBase,
    this.highlightColor = AppColors.shimmerHighlight,
    super.key,
  });

  final Widget child;
  final Color baseColor;
  final Color highlightColor;

  @override
  State<AppShimmer> createState() => _AppShimmerState();
}

class _AppShimmerState extends State<AppShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final shift = _controller.value * 3 - 1.5;
        return ShaderMask(
          blendMode: BlendMode.srcATop,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment(-1 + shift, -0.3),
            end: Alignment(1 + shift, 0.3),
            colors: [widget.baseColor, widget.highlightColor, widget.baseColor],
            stops: const [0.35, 0.5, 0.65],
          ).createShader(bounds),
          child: child,
        );
      },
    );
  }
}

class ShimmerBox extends StatelessWidget {
  const ShimmerBox({
    this.width,
    this.height,
    this.radius = 8,
    this.circle = false,
    super.key,
  });

  final double? width;
  final double? height;
  final double radius;
  final bool circle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        shape: circle ? BoxShape.circle : BoxShape.rectangle,
        borderRadius: circle ? null : BorderRadius.circular(radius),
      ),
    );
  }
}

class ShimmerText extends StatelessWidget {
  const ShimmerText(
    this.text, {
    required this.style,
    this.textAlign = TextAlign.start,
    this.maxLines,
    super.key,
  });

  final String text;
  final TextStyle style;
  final TextAlign textAlign;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final textScaler = MediaQuery.textScalerOf(context);
    final boneHeight = textScaler.scale(style.fontSize ?? 14) * 0.8;
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(text: text, style: style),
          textAlign: textAlign,
          textDirection: Directionality.of(context),
          textScaler: textScaler,
          maxLines: maxLines,
          ellipsis: maxLines == null ? null : '…',
        )..layout(maxWidth: constraints.maxWidth);
        final lines = painter.computeLineMetrics();
        final size = painter.size;
        painter.dispose();

        final bones = <Widget>[];
        var top = 0.0;
        for (final line in lines) {
          bones.add(
            Positioned(
              left: line.left,
              top: top,
              width: line.width,
              height: line.height,
              child: Center(
                child: ShimmerBox(
                  width: line.width,
                  height: boneHeight,
                  radius: 4,
                ),
              ),
            ),
          );
          top += line.height;
        }
        return SizedBox.fromSize(
          size: size,
          child: Stack(children: bones),
        );
      },
    );
  }
}
