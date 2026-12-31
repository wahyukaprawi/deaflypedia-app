import 'package:deaflypedia_v2/core/network/network_cubit.dart';
import 'package:deaflypedia_v2/core/widgets/no_connection_sheet.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class NoConnectionOverlay extends StatelessWidget {
  const NoConnectionOverlay({required this.child, super.key});

  static const Duration duration = Duration(milliseconds: 250);

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final visible = context.select<NetworkCubit, bool>(
      (cubit) => cubit.state.showNoConnection,
    );
    final dismiss = context.read<NetworkCubit>().dismiss;
    return Stack(
      children: [
        child,
        Positioned.fill(
          child: IgnorePointer(
            ignoring: !visible,
            child: AnimatedOpacity(
              opacity: visible ? 1 : 0,
              duration: duration,
              child: GestureDetector(
                onTap: dismiss,
                child: const ColoredBox(color: Colors.black54),
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: IgnorePointer(
            ignoring: !visible,
            child: AnimatedSlide(
              offset: visible ? Offset.zero : const Offset(0, 1),
              duration: duration,
              curve: Curves.easeOutCubic,
              child: ExcludeSemantics(
                excluding: !visible,
                child: NoConnectionSheet(onConfirm: dismiss),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
