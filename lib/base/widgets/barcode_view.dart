import 'package:flutter/material.dart';

/// Draws a REAL, scannable barcode (the "Code 128" standard) without using
/// any extra package.
///
/// HOW CODE 128 WORKS:
///  * Every character has a number (for set B: its ASCII code minus 32).
///  * Every number has a pattern of 6 widths: bar, space, bar, space, ...
///  * The barcode is: START + characters + CHECKSUM + STOP.
///  * The checksum lets the scanner detect a wrong reading.
class BarcodeView extends StatelessWidget {
  final String data; // the text to encode (letters, numbers, symbols)
  final double height;

  const BarcodeView({super.key, required this.data, this.height = 80});

  @override
  Widget build(BuildContext context) {
    return Container(
      // Scanners need black bars on white, with empty space on both sides.
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: height,
            width: double.infinity,
            // CustomPaint lets us draw shapes ourselves.
            child: CustomPaint(painter: _Code128Painter(data)),
          ),
          const SizedBox(height: 6),
          // The readable text, in case the barcode cannot be scanned.
          Text(
            data,
            style: const TextStyle(color: Colors.black, letterSpacing: 3),
          ),
        ],
      ),
    );
  }
}

class _Code128Painter extends CustomPainter {
  final String data;

  _Code128Painter(this.data);

  // The official Code 128 table. The position in the list is the number.
  // Each digit is the width of a bar or space, starting with a bar.
  static const List<String> _patterns = [
    '212222', '222122', '222221', '121223', '121322', '131222', '122213',
    '122312', '132212', '221213', '221312', '231212', '112232', '122132',
    '122231', '113222', '123122', '123221', '223211', '221132', '221231',
    '213212', '223112', '312131', '311222', '321122', '321221', '312212',
    '322112', '322211', '212123', '212321', '232121', '111323', '131123',
    '131321', '112313', '132113', '132311', '211313', '231113', '231311',
    '112133', '112331', '132131', '113123', '113321', '133121', '313121',
    '211331', '231131', '213113', '213311', '213131', '311123', '311321',
    '331121', '312113', '312311', '332111', '314111', '221411', '431111',
    '111224', '111422', '121124', '121421', '141122', '141221', '112214',
    '112412', '122114', '122411', '142112', '142211', '241211', '221114',
    '413111', '241112', '134111', '111242', '121142', '121241', '114212',
    '124112', '124211', '411212', '421112', '421211', '212141', '214121',
    '412121', '111143', '111341', '131141', '114113', '114311', '411113',
    '411311', '113141', '114131', '311141', '411131', '211412', '211214',
    '211232', '2331112',
  ];

  static const int _startB = 104;
  static const int _stop = 106;

  /// Converts the text into the list of numbers to be drawn.
  List<int> _encode() {
    // Characters outside ASCII 32-126 are not supported, so we skip them.
    final values = data.codeUnits
        .where((c) => c >= 32 && c <= 126)
        .map((c) => c - 32)
        .toList();

    // Checksum = (start + 1st value x 1 + 2nd value x 2 + ...) mod 103
    var checksum = _startB;
    for (var i = 0; i < values.length; i++) {
      checksum += values[i] * (i + 1);
    }

    return [_startB, ...values, checksum % 103, _stop];
  }

  @override
  void paint(Canvas canvas, Size size) {
    // Join all patterns into one long string of widths.
    final widths = _encode().map((v) => _patterns[v]).join();

    // Total "units", so the barcode can stretch to fill the available width.
    var total = 0;
    for (var i = 0; i < widths.length; i++) {
      total += int.parse(widths[i]);
    }
    final unit = size.width / total;

    final paint = Paint()
      ..color = Colors.black
      ..isAntiAlias = false; // sharp edges scan better

    var x = 0.0;
    for (var i = 0; i < widths.length; i++) {
      final w = int.parse(widths[i]) * unit;
      // Even positions are black bars, odd positions are white spaces.
      if (i.isEven) {
        canvas.drawRect(Rect.fromLTWH(x, 0, w, size.height), paint);
      }
      x += w;
    }
  }

  // Redraw only when the text changes.
  @override
  bool shouldRepaint(_Code128Painter oldDelegate) => oldDelegate.data != data;
}
