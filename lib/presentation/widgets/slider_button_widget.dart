import 'package:carcentric/presentation/blocs/cubits/app_theme_cubit.dart';
import 'package:carcentric/presentation/blocs/states/app_theme_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SliderButtonWidget extends StatefulWidget {
  const SliderButtonWidget({
    super.key,
    required this.onConfirmed,
    this.label = 'Slide to book',
    this.confirmedLabel = 'Booking confirmed',
    this.height = 56,
    this.handleSize = 46,
    this.padding = 4,
    this.threshold = 0.9,
    this.activeColor,
    this.successColor,
    this.trackColor,
    this.labelColor,
  });

  final VoidCallback onConfirmed;
  final String label;
  final String confirmedLabel;
  final double height;
  final double handleSize;
  final double padding;
  final double threshold;
  final Color? activeColor;
  final Color? successColor;
  final Color? trackColor;
  final Color? labelColor;

  @override
  State<SliderButtonWidget> createState() => _SliderButtonWidgetState();
}

class _SliderButtonWidgetState extends State<SliderButtonWidget>
    with SingleTickerProviderStateMixin {
  double _dragX = 0;
  bool _dragging = false;
  bool _done = false;

  late final AnimationController _snapCtrl;
  double _snapFrom = 0;
  double _snapTo = 0;

  @override
  void initState() {
    super.initState();
    _snapCtrl =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 320),
        )..addListener(() {
          setState(() {
            _dragX = _snapFrom + (_snapTo - _snapFrom) * _snapCtrl.value;
          });
        });
  }

  @override
  void dispose() {
    _snapCtrl.dispose();
    super.dispose();
  }

  double _maxDrag(double trackWidth) =>
      trackWidth - widget.handleSize - widget.padding * 2;

  void _animateTo(double target) {
    _snapFrom = _dragX;
    _snapTo = target;
    _snapCtrl.forward(from: 0);
  }

  void _onDragStart(DragStartDetails d, double maxDrag) {
    if (_done) return;
    _snapCtrl.stop();
    setState(() => _dragging = true);
  }

  void _onDragUpdate(DragUpdateDetails d, double maxDrag) {
    if (_done || !_dragging) return;
    setState(() {
      _dragX = (_dragX + d.delta.dx).clamp(0.0, maxDrag);
    });
  }

  void _onDragEnd(DragEndDetails d, double maxDrag) {
    if (_done) return;
    setState(() => _dragging = false);
    final progress = maxDrag == 0 ? 0.0 : _dragX / maxDrag;

    if (progress >= widget.threshold) {
      _complete(maxDrag);
    } else {
      _animateTo(0);
    }
  }

  void _complete(double maxDrag) {
    setState(() => _done = true);
    _animateTo(maxDrag);
    widget.onConfirmed();
  }

  void _reset(double maxDrag) {
    setState(() {
      _done = false;
      _dragX = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppThemeCubit, AppThemeDataState>(
      builder: (context, state) {
        final theme = state.themeData;
        final colorScheme = Theme.of(context).colorScheme;
        final effectiveActiveColor =
            widget.activeColor ??
            (state.themeMode == .dark
                ? const Color(0xFF5B5F65) // containerBackroundColor dark
                : const Color(
                    0xFFB9BCBB,
                  )); // containerBackroundColorLight light
        final effectiveSuccessColor =
            widget.successColor ?? const Color(0xFF16A34A);
        final effectiveTrackColor =
            widget.trackColor ?? colorScheme.primaryContainer;
        final effectiveLabelColor =
            widget.labelColor ??
            (colorScheme.brightness == Brightness.dark
                ? Colors.white
                : const Color(0xFF1F6FEB)); // fallback primary
        return LayoutBuilder(
          builder: (context, constraints) {
            final trackWidth = constraints.maxWidth;
            final maxDrag = _maxDrag(trackWidth);
            maxDrag == 0 ? 0.0 : (_dragX / maxDrag).clamp(0.0, 1.0);

            final activeColor = _done
                ? effectiveSuccessColor
                : effectiveActiveColor;

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onHorizontalDragStart: (d) => _onDragStart(d, maxDrag),
              onHorizontalDragUpdate: (d) => _onDragUpdate(d, maxDrag),
              onHorizontalDragEnd: (d) => _onDragEnd(d, maxDrag),
              onHorizontalDragCancel: () =>
                  _onDragEnd(DragEndDetails(primaryVelocity: 0), maxDrag),
              child: Align(
                child: Container(
                  height: widget.height,
                  decoration: BoxDecoration(
                    color: effectiveTrackColor,
                    borderRadius: BorderRadius.circular(widget.height / 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Stack(
                    children: [
                      // Center label
                      Center(
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 250),
                          opacity: _done ? 0 : 1,
                          child: Text(
                            widget.label,
                            style: TextStyle(
                              color: effectiveLabelColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ),

                      // Done label
                      Center(
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: _done ? 1 : 0,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.check_circle,
                                color: _done
                                    ? Colors.green
                                    : theme.primaryColor,
                                size: 20,
                              ),
                              8.horizontalSpace,
                              Text(
                                widget.confirmedLabel,
                                style: TextStyle(
                                  color: theme.primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Draggable handle
                      Positioned(
                        left: widget.padding + _dragX,
                        top: widget.padding,
                        child: GestureDetector(
                          onTap: _done ? null : () => _complete(maxDrag),
                          child: Container(
                            width: widget.handleSize,
                            height: widget.handleSize,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: activeColor.withAlpha(35),
                                  blurRadius: 16.r,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Icon(
                              _done ? Icons.check : Icons.arrow_forward,
                              color: activeColor,
                              size: 16.h,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
