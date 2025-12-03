import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:ui' as ui;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'One Line Game',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const OneLineGameScreen(),
    );
  }
}

class OneLineGameScreen extends StatefulWidget {
  const OneLineGameScreen({super.key});

  @override
  State<OneLineGameScreen> createState() => _OneLineGameScreenState();
}

class _OneLineGameScreenState extends State<OneLineGameScreen>
    with TickerProviderStateMixin {
  List<Offset> userPath = [];
  bool isDrawing = false;
  late Path svgBorderPath;
  late AnimationController animationController;
  double progress = 0.0;
  double startingPathPosition = 0.0; // Position on the SVG path where user started
  List<double> drawnSegments = []; // Track which parts of the path are drawn
  double scale = 1.0;
  Offset offset = const Offset(75, 50);

  @override
  void initState() {
    super.initState();
    _createSvgBorderPath();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 50),
      vsync: this,
    );
    animationController.addListener(() {
      setState(() {
        progress = animationController.value;
      });
    });
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  void _createSvgBorderPath() {
    // Create the exact path from your SVG coordinates, scaled appropriately
    svgBorderPath = Path();
    scale = 0.8; // Scale to fit better in the canvas
    offset = const Offset(75, 50); // Center the path
    
    // Move to starting point
    svgBorderPath.moveTo(93.85 * scale + offset.dx, 9.38 * scale + offset.dy);
    
    // Add the exact path from your SVG
    svgBorderPath.cubicTo(
      104.18 * scale + offset.dx, 7.08 * scale + offset.dy,
      113.55 * scale + offset.dx, 5.69 * scale + offset.dy,
      123.63 * scale + offset.dx, 5.01 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      139.64 * scale + offset.dx, 5.96 * scale + offset.dy,
      152.78 * scale + offset.dx, 7.88 * scale + offset.dy,
      156.91 * scale + offset.dx, 8.92 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      172.92 * scale + offset.dx, 14.22 * scale + offset.dy,
      183.23 * scale + offset.dx, 18.61 * scale + offset.dy,
      185.43 * scale + offset.dx, 19.82 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      192.96 * scale + offset.dx, 24.21 * scale + offset.dy,
      201.97 * scale + offset.dx, 30.52 * scale + offset.dy,
      215.50 * scale + offset.dx, 43.02 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      227.62 * scale + offset.dx, 57.42 * scale + offset.dy,
      242.25 * scale + offset.dx, 87.44 * scale + offset.dy,
      246.72 * scale + offset.dx, 123.95 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      246.34 * scale + offset.dx, 134.63 * scale + offset.dy,
      244.02 * scale + offset.dx, 145.96 * scale + offset.dy,
      237.61 * scale + offset.dx, 162.47 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      229.01 * scale + offset.dx, 177.98 * scale + offset.dy,
      220.08 * scale + offset.dx, 189.99 * scale + offset.dy,
      214.98 * scale + offset.dx, 195.99 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      213.83 * scale + offset.dx, 197.13 * scale + offset.dy,
      213.83 * scale + offset.dx, 201.13 * scale + offset.dy,
      213.83 * scale + offset.dx, 205.24 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      220.33 * scale + offset.dx, 216.75 * scale + offset.dy,
      225.17 * scale + offset.dx, 227.94 * scale + offset.dy,
      226.63 * scale + offset.dx, 232.76 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      229.31 * scale + offset.dx, 240.60 * scale + offset.dy,
      229.31 * scale + offset.dx, 257.02 * scale + offset.dy,
      227.06 * scale + offset.dx, 281.03 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      222.34 * scale + offset.dx, 295.54 * scale + offset.dy,
      215.48 * scale + offset.dx, 308.54 * scale + offset.dy,
      205.24 * scale + offset.dx, 321.55 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      190.13 * scale + offset.dx, 334.73 * scale + offset.dy,
      173.92 * scale + offset.dx, 344.06 * scale + offset.dy,
      171.99 * scale + offset.dx, 350.81 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      160.40 * scale + offset.dx, 391.08 * scale + offset.dy,
      148.31 * scale + offset.dx, 433.15 * scale + offset.dy,
      145.33 * scale + offset.dx, 443.61 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      137.97 * scale + offset.dx, 469.12 * scale + offset.dy,
      131.50 * scale + offset.dx, 490.13 * scale + offset.dy,
      127.88 * scale + offset.dx, 492.63 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      125.75 * scale + offset.dx, 491.74 * scale + offset.dy,
      123.10 * scale + offset.dx, 485.13 * scale + offset.dy,
      116.16 * scale + offset.dx, 462.12 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      102.53 * scale + offset.dx, 415.60 * scale + offset.dy,
      94.03 * scale + offset.dx, 387.08 * scale + offset.dy,
      81.34 * scale + offset.dx, 343.88 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      69.71 * scale + offset.dx, 338.49 * scale + offset.dy,
      60.32 * scale + offset.dx, 332.63 * scale + offset.dy,
      47.88 * scale + offset.dx, 321.43 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      38.29 * scale + offset.dx, 309.54 * scale + offset.dy,
      33.10 * scale + offset.dx, 300.04 * scale + offset.dy,
      29.99 * scale + offset.dx, 292.54 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      24.75 * scale + offset.dx, 269.02 * scale + offset.dy,
      24.17 * scale + offset.dx, 251.02 * scale + offset.dy,
      26.79 * scale + offset.dx, 234.51 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      33.25 * scale + offset.dx, 217.50 * scale + offset.dy,
      41.30 * scale + offset.dx, 203.17 * scale + offset.dy,
      36.61 * scale + offset.dx, 198.33 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      34.04 * scale + offset.dx, 195.67 * scale + offset.dy,
      28.55 * scale + offset.dx, 188.99 * scale + offset.dy,
      22.98 * scale + offset.dx, 180.98 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      16.91 * scale + offset.dx, 169.48 * scale + offset.dy,
      10.45 * scale + offset.dx, 153.97 * scale + offset.dy,
      6.21 * scale + offset.dx, 135.96 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      5.17 * scale + offset.dx, 115.70 * scale + offset.dy,
      7.32 * scale + offset.dx, 98.19 * scale + offset.dy,
      11.49 * scale + offset.dx, 83.43 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      17.94 * scale + offset.dx, 69.18 * scale + offset.dy,
      25.53 * scale + offset.dx, 56.67 * scale + offset.dy,
      32.41 * scale + offset.dx, 47.92 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      47.81 * scale + offset.dx, 32.82 * scale + offset.dy,
      65.83 * scale + offset.dx, 20.65 * scale + offset.dy,
      79.84 * scale + offset.dx, 14.07 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      83.97 * scale + offset.dx, 12.44 * scale + offset.dy,
      90.28 * scale + offset.dx, 10.33 * scale + offset.dy,
      93.85 * scale + offset.dx, 9.38 * scale + offset.dy,
    );
  }

  bool _isPointOnPath(Offset point) {
    const double tolerance = 25.0;
    final pathMetrics = svgBorderPath.computeMetrics();
    
    for (ui.PathMetric pathMetric in pathMetrics) {
      final length = pathMetric.length;
      for (double distance = 0; distance < length; distance += 2) {
        final ui.Tangent? tangent = pathMetric.getTangentForOffset(distance);
        if (tangent != null) {
          final double currentDistance = (point - tangent.position).distance;
          if (currentDistance <= tolerance) {
            return true;
          }
        }
      }
    }
    return false;
  }

  double _findPositionOnPath(Offset point) {
    const double tolerance = 25.0;
    final pathMetrics = svgBorderPath.computeMetrics();
    double closestDistance = double.infinity;
    double closestPosition = 0.0;
    
    for (ui.PathMetric pathMetric in pathMetrics) {
      final length = pathMetric.length;
      for (double distance = 0; distance < length; distance += 2) {
        final ui.Tangent? tangent = pathMetric.getTangentForOffset(distance);
        if (tangent != null) {
          final double currentDistance = (point - tangent.position).distance;
          if (currentDistance < closestDistance && currentDistance <= tolerance) {
            closestDistance = currentDistance;
            closestPosition = distance / length; // Normalize to 0-1
          }
        }
      }
    }
    return closestPosition;
  }

  void _onPanStart(DragStartDetails details) {
    final localPosition = details.localPosition;
    if (_isPointOnPath(localPosition)) {
      setState(() {
        isDrawing = true;
        userPath.clear();
        userPath.add(localPosition);
        progress = 0.0;
        startingPathPosition = _findPositionOnPath(localPosition);
        drawnSegments.clear();
        drawnSegments.add(startingPathPosition);
      });
    }
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (isDrawing) {
      final localPosition = details.localPosition;
      if (_isPointOnPath(localPosition)) {
        setState(() {
          userPath.add(localPosition);
          double currentPosition = _findPositionOnPath(localPosition);
          
          // Only add if it's reasonably close to the last position to avoid jumps
          if (drawnSegments.isEmpty || _isReasonableProgress(drawnSegments.last, currentPosition)) {
            drawnSegments.add(currentPosition);
            
            // Calculate progress based on continuous drawing, not total range
            if (drawnSegments.length > 1) {
              double totalDrawn = 0;
              for (int i = 1; i < drawnSegments.length; i++) {
                double diff = (drawnSegments[i] - drawnSegments[i-1]).abs();
                // Avoid counting large jumps as drawn length
                if (diff < 0.5) { // Less than half the path
                  totalDrawn += diff;
                }
              }
              progress = totalDrawn.clamp(0.0, 1.0);
            }
          }
        });
      } else {
        setState(() {
          isDrawing = false;
        });
      }
    }
  }
  
  bool _isReasonableProgress(double lastPosition, double currentPosition) {
    double diff = (lastPosition - currentPosition).abs();
    // Allow seam crossings (near 0.0 to near 1.0)
    bool isSeamCrossing = (lastPosition > 0.8 && currentPosition < 0.2) || 
                         (lastPosition < 0.2 && currentPosition > 0.8);
    // Consider it reasonable if it's a seam crossing or small jump
    return isSeamCrossing || diff < 0.15;
  }

  void _onPanEnd(DragEndDetails details) {
    setState(() {
      isDrawing = false;
    });
  }

  void _reset() {
    setState(() {
      userPath.clear();
      progress = 0.0;
      isDrawing = false;
      startingPathPosition = 0.0;
      drawnSegments.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('One Line Drawing Game'),
        actions: [
          IconButton(
            onPressed: _reset,
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset',
          ),
        ],
      ),
      body: Container(
        color: Colors.grey[100],
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Text(
                '${(progress * 100).round()}% Complete',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Container(
                  width: 350,
                  height: 550,
                  child: Stack(
                    children: [
                      // Background SVG (very light)
                      Positioned.fill(
                        child: SvgPicture.asset(
                          'assets/svg/Vector.svg',
                          fit: BoxFit.contain,
                          colorFilter: ColorFilter.mode(
                            Colors.transparent,
                            BlendMode.srcIn,
                          ),
                        ),
                      ),
                      // Drawing area
                      Positioned.fill(
                        child: GestureDetector(
                          onPanStart: _onPanStart,
                          onPanUpdate: _onPanUpdate,
                          onPanEnd: _onPanEnd,
                          child: CustomPaint(
                          painter: OneLineGamePainter(
                            svgBorderPath: svgBorderPath,
                            userPath: userPath,
                            progress: progress,
                            startingPosition: startingPathPosition,
                            drawnSegments: drawnSegments,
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
        ),
      ),
    );
  }
}

class OneLineGamePainter extends CustomPainter {
  final Path svgBorderPath;
  final List<Offset> userPath;
  final double progress;
  final double startingPosition;
  final List<double> drawnSegments;

  OneLineGamePainter({
    required this.svgBorderPath,
    required this.userPath,
    required this.progress,
    required this.startingPosition,
    required this.drawnSegments,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw the target path outline (very faint)
    final outlinePaint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6.0;
    canvas.drawPath(svgBorderPath, outlinePaint);

    // Draw the completed portion of the path starting from user's touch point
    if (drawnSegments.length > 1) {
      final pathMetrics = svgBorderPath.computeMetrics().toList();
      if (pathMetrics.isNotEmpty) {
        final pathMetric = pathMetrics.first;
        final totalLength = pathMetric.length;
        
        // Draw continuous segments only, but handle seam crossings
        final completedPaint = Paint()
          ..color = Colors.blue
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10.0
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round;
        
        // Group consecutive segments
        List<List<double>> continuousSegments = _groupContinuousSegments(drawnSegments);
        
        for (List<double> segment in continuousSegments) {
          if (segment.isNotEmpty) {
            if (segment.length == 1) {
              // Single point - draw a small circle
              final position = segment.first * totalLength;
              final tangent = pathMetric.getTangentForOffset(position);
              if (tangent != null) {
                canvas.drawCircle(tangent.position, 5.0, completedPaint);
              }
            } else {
              // Check if this segment crosses the seam (0.0 to 1.0)
              bool crossesSeam = false;
              double minPos = segment.reduce((a, b) => a < b ? a : b);
              double maxPos = segment.reduce((a, b) => a > b ? a : b);
              
              // If the range is large but we have points near both ends, it's a seam crossing
              bool hasNearZero = segment.any((pos) => pos < 0.2);
              bool hasNearOne = segment.any((pos) => pos > 0.8);
              crossesSeam = hasNearZero && hasNearOne && (maxPos - minPos) > 0.6;
              
              if (crossesSeam) {
                // Draw two separate segments to handle the seam
                List<double> lowSegment = segment.where((pos) => pos < 0.5).toList();
                List<double> highSegment = segment.where((pos) => pos >= 0.5).toList();
                
                if (lowSegment.isNotEmpty) {
                  lowSegment.sort();
                  final startDist = lowSegment.first * totalLength;
                  final endDist = lowSegment.last * totalLength;
                  final extractedPath = pathMetric.extractPath(startDist, endDist);
                  canvas.drawPath(extractedPath, completedPaint);
                }
                
                if (highSegment.isNotEmpty) {
                  highSegment.sort();
                  final startDist = highSegment.first * totalLength;
                  final endDist = highSegment.last * totalLength;
                  final extractedPath = pathMetric.extractPath(startDist, endDist);
                  canvas.drawPath(extractedPath, completedPaint);
                }
              } else {
                // Normal segment - draw as usual
                segment.sort();
                final startDistance = segment.first * totalLength;
                final endDistance = segment.last * totalLength;
                final extractedPath = pathMetric.extractPath(startDistance, endDistance);
                canvas.drawPath(extractedPath, completedPaint);
              }
            }
          }
        }
      }
    }
  }
  
  List<List<double>> _groupContinuousSegments(List<double> segments) {
    if (segments.isEmpty) return [];
    
    List<List<double>> groups = [];
    List<double> currentGroup = [segments.first];
    
    for (int i = 1; i < segments.length; i++) {
      double diff = (segments[i] - segments[i-1]).abs();
      
      // Allow crossing the seam point (0.0 to 1.0 wrap-around)
      // But prevent large jumps that aren't seam crossings
      bool isSeamCrossing = (segments[i-1] > 0.8 && segments[i] < 0.2) || 
                           (segments[i-1] < 0.2 && segments[i] > 0.8);
      
      // If it's a seam crossing or reasonable progress, continue the group
      if (isSeamCrossing || diff < 0.15) {
        currentGroup.add(segments[i]);
      } else {
        // Large jump that's not a seam crossing - start new group
        groups.add(List.from(currentGroup));
        currentGroup = [segments[i]];
      }
    }
    
    groups.add(currentGroup);
    return groups;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}