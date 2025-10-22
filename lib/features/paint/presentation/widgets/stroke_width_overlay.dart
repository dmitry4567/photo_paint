import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:photo_paint/core/theme/palete.dart';

class StrokeWidthOverlayContent extends StatefulWidget {
  final double strokeWidth;
  final ValueChanged<double> onStrokeWidthChanged;
  final VoidCallback onClose;

  const StrokeWidthOverlayContent({
    super.key,
    required this.strokeWidth,
    required this.onStrokeWidthChanged,
    required this.onClose,
  });

  @override
  State<StrokeWidthOverlayContent> createState() =>
      _StrokeWidthOverlayContentState();
}

class _StrokeWidthOverlayContentState extends State<StrokeWidthOverlayContent> {
  late double _currentStrokeWidth;

  @override
  void initState() {
    super.initState();
    _currentStrokeWidth = widget.strokeWidth;
  }

  @override
  void didUpdateWidget(StrokeWidthOverlayContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.strokeWidth != widget.strokeWidth) {
      _currentStrokeWidth = widget.strokeWidth;
    }
  }

  void _handleStrokeWidthChange(double width) {
    setState(() {
      _currentStrokeWidth = width;
    });
    widget.onStrokeWidthChanged(width);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: widget.onClose,
            child: Container(color: Colors.black.withValues(alpha: 0.3)),
          ),
        ),
        Positioned(
          top: screenHeight / 2 - 100,
          left: screenWidth / 2 - 100,
          child: Material(
            elevation: 8,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.dialogBackgroundColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Толщина кисти',
                    style: GoogleFonts.roboto(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Slider(
                    value: _currentStrokeWidth,
                    min: 1,
                    max: 20,
                    onChanged: _handleStrokeWidthChange,
                    activeColor: Colors.white,
                    inactiveColor: Colors.grey[800],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_currentStrokeWidth.round()} px',
                    style: GoogleFonts.roboto(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: widget.onClose,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff604490),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Готово',
                        style: GoogleFonts.roboto(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
