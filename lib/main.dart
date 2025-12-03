import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/services.dart';
import 'dart:ui' as ui;
import 'package:xml/xml.dart';
import 'package:path_drawing/path_drawing.dart';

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
  double startingPathPosition = 0.0;
  
  // Store drawn segments with their path segment index
  List<Map<String, double>> drawnSegments = [];
  double scale = 1.0;
  Offset offset = Offset.zero;
  
  // Level selection
  int currentLevel = 1;
  List<String> svgAssets = [
    'assets/svg/Vector.svg',
    'assets/svg/Rectangle 34624357.svg',
  ];
  List<String> levelNames = [
    'Level 1: Lightbulb',
    'Level 2: Geometric',
  ];
  
  bool isLoading = true;
  double svgViewBoxWidth = 252;
  double svgViewBoxHeight = 498;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(milliseconds: 50),
      vsync: this,
    );
    animationController.addListener(() {
      setState(() {
        progress = animationController.value;
      });
    });
    _loadSvgPath();
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  Future<void> _loadSvgPath() async {
    try {
      setState(() {
        isLoading = true;
      });
      
      // Load the SVG file as string
      final svgString = await rootBundle.loadString(svgAssets[currentLevel - 1]);
      
      // Parse the XML
      final document = XmlDocument.parse(svgString);
      
      // Get viewBox dimensions
      final svgElement = document.findAllElements('svg').first;
      final viewBox = svgElement.getAttribute('viewBox');
      if (viewBox != null) {
        final parts = viewBox.split(' ');
        svgViewBoxWidth = double.parse(parts[2]);
        svgViewBoxHeight = double.parse(parts[3]);
      }
      
      // Find path element and get the path data
      final pathElement = document.findAllElements('path').first;
      final pathData = pathElement.getAttribute('d');
      
      if (pathData != null) {
        // Parse the SVG path data into a Flutter Path
        svgBorderPath = parseSvgPathData(pathData);
        
        // Calculate scale and offset for proper positioning
        _calculateScaleAndOffset();
        
        // Apply transformation to the path
        _transformPath();
      }
      
      setState(() {
        isLoading = false;
        userPath.clear();
        drawnSegments.clear();
        progress = 0.0;
      });
    } catch (e) {
      print('Error loading SVG: \$e');
      setState(() {
        isLoading = false;
      });
    }
  }
  
  void _calculateScaleAndOffset() {
    // Container dimensions
    double containerWidth = 350;
    double containerHeight = 550;
    
    // Calculate scale to fit properly while maintaining aspect ratio
    double scaleX = containerWidth / svgViewBoxWidth;
    double scaleY = containerHeight / svgViewBoxHeight;
    scale = scaleX < scaleY ? scaleX : scaleY;
    
    // Center the path in the container
    double scaledSvgWidth = svgViewBoxWidth * scale;
    double scaledSvgHeight = svgViewBoxHeight * scale;
    offset = Offset(
      (containerWidth - scaledSvgWidth) / 2,
      (containerHeight - scaledSvgHeight) / 2
    );
  }
  
  void _transformPath() {
    // Create a matrix for scaling and translation
    final matrix = Matrix4.identity()
      ..translate(offset.dx, offset.dy)
      ..scale(scale, scale);
    
    // Apply transformation to the path
    svgBorderPath = svgBorderPath.transform(matrix.storage);
  }
  
  void _switchLevel(int level) {
    if (level != currentLevel && level >= 1 && level <= svgAssets.length) {
      setState(() {
        currentLevel = level;
      });
      _loadSvgPath();
    }
  }

  bool _isPointOnPath(Offset point) {
    const double tolerance = 35.0; // Increased tolerance for easier drawing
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

  Map<String, double> _findPositionOnPath(Offset point) {
    const double tolerance = 35.0; // Increased tolerance for easier drawing
    final pathMetrics = svgBorderPath.computeMetrics().toList();
    double closestDistance = double.infinity;
    double closestPosition = 0.0;
    int closestSegment = 0;
    
    for (int segmentIndex = 0; segmentIndex < pathMetrics.length; segmentIndex++) {
      final pathMetric = pathMetrics[segmentIndex];
      final length = pathMetric.length;
      for (double distance = 0; distance < length; distance += 2) {
        final ui.Tangent? tangent = pathMetric.getTangentForOffset(distance);
        if (tangent != null) {
          final double currentDistance = (point - tangent.position).distance;
          if (currentDistance < closestDistance && currentDistance <= tolerance) {
            closestDistance = currentDistance;
            closestPosition = distance / length; // Normalize to 0-1 within this segment
            closestSegment = segmentIndex;
          }
        }
      }
    }
    return {
      'position': closestPosition,
      'segment': closestSegment.toDouble(),
    };
  }

  void _onPanStart(DragStartDetails details) {
    final localPosition = details.localPosition;
    if (_isPointOnPath(localPosition)) {
      setState(() {
        isDrawing = true;
        userPath.clear();
        userPath.add(localPosition);
        progress = 0.0;
        final pathInfo = _findPositionOnPath(localPosition);
        startingPathPosition = pathInfo['position']!;
        drawnSegments.clear();
        drawnSegments.add(pathInfo);
      });
    }
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (isDrawing) {
      final localPosition = details.localPosition;
      if (_isPointOnPath(localPosition)) {
        setState(() {
          userPath.add(localPosition);
          final pathInfo = _findPositionOnPath(localPosition);
          
          // Add all positions along the path between last and current position
          if (drawnSegments.isNotEmpty) {
            final lastInfo = drawnSegments.last;
            _fillPathBetween(lastInfo, pathInfo);
          }
          
          drawnSegments.add(pathInfo);
          
          // Calculate progress based on unique drawn segments across all path segments
          _calculateProgress();
        });
      } else {
        setState(() {
          isDrawing = false;
        });
      }
    }
  }

  void _fillPathBetween(Map<String, double> startInfo, Map<String, double> endInfo) {
    // Only fill between points on the same path segment
    if (startInfo['segment'] != endInfo['segment']) {
      return;
    }
    
    const int steps = 20;
    double startPos = startInfo['position']!;
    double endPos = endInfo['position']!;
    int segment = startInfo['segment']!.toInt();
    
    // Handle wrapping around the path (0.0 to 1.0)
    double diff = endPos - startPos;
    
    if (diff.abs() > 0.5) {
      // Likely crossing the seam, fill in both directions
      if (startPos > endPos) {
        // Going from high to low (crossing seam)
        for (int i = 0; i <= steps; i++) {
          double pos = startPos + (1.0 - startPos) * (i / steps);
          drawnSegments.add({'position': pos % 1.0, 'segment': segment.toDouble()});
        }
        for (int i = 0; i <= steps; i++) {
          double pos = endPos * (i / steps);
          drawnSegments.add({'position': pos, 'segment': segment.toDouble()});
        }
      } else {
        // Going from low to high (crossing seam)
        for (int i = 0; i <= steps; i++) {
          double pos = startPos - startPos * (i / steps);
          drawnSegments.add({'position': pos.abs(), 'segment': segment.toDouble()});
        }
        for (int i = 0; i <= steps; i++) {
          double pos = (1.0 - endPos) + endPos * (i / steps);
          drawnSegments.add({'position': pos % 1.0, 'segment': segment.toDouble()});
        }
      }
    } else {
      // Normal case - interpolate between start and end
      for (int i = 0; i <= steps; i++) {
        double pos = startPos + diff * (i / steps);
        drawnSegments.add({'position': pos % 1.0, 'segment': segment.toDouble()});
      }
    }
  }

  void _calculateProgress() {
    final pathMetrics = svgBorderPath.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;
    
    // Calculate total path length across all segments
    double totalLength = 0;
    for (var metric in pathMetrics) {
      totalLength += metric.length;
    }
    
    // Calculate drawn length
    double drawnLength = 0;
    Set<String> uniquePoints = {};
    
    for (var segmentInfo in drawnSegments) {
      int segment = segmentInfo['segment']!.toInt();
      if (segment < pathMetrics.length) {
        double position = segmentInfo['position']!;
        int discretePosition = (position * 100).round();
        String key = '\${segment}_\$discretePosition';
        
        if (!uniquePoints.contains(key)) {
          uniquePoints.add(key);
          double segmentLength = pathMetrics[segment].length;
          drawnLength += segmentLength / 100; // Each discrete step represents 1/100 of segment
        }
      }
    }
    
    progress = (drawnLength / totalLength).clamp(0.0, 1.0);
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
        title: Text(levelNames[currentLevel - 1]),
        actions: [
          // Level selection dropdown
          PopupMenuButton<int>(
            icon: const Icon(Icons.layers),
            onSelected: _switchLevel,
            itemBuilder: (context) => List.generate(
              svgAssets.length,
              (index) => PopupMenuItem(
                value: index + 1,
                child: Text('Level \${index + 1}'),
              ),
            ),
          ),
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
                '\${(progress * 100).round()}% Complete',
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
                  child: isLoading
                      ? const Center(
                          child: CircularProgressIndicator(),
                        )
                      : Stack(
                          children: [
                            // Background SVG
                            Positioned.fill(
                              child: SvgPicture.asset(
                                svgAssets[currentLevel - 1],
                                fit: BoxFit.contain,
                                colorFilter: ColorFilter.mode(
                                  Colors.grey.shade300,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            // Drawing overlay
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
  final List<Map<String, double>> drawnSegments;

  OneLineGamePainter({
    required this.svgBorderPath,
    required this.userPath,
    required this.progress,
    required this.startingPosition,
    required this.drawnSegments,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final pathMetrics = svgBorderPath.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;
    
    // Create a set to track which parts of each path segment have been drawn
    Map<int, Set<int>> drawnPositions = {};
    
    // Convert drawn segments to position indices for efficient lookup
    for (var segmentInfo in drawnSegments) {
      int segment = segmentInfo['segment']!.toInt();
      int positionIndex = (segmentInfo['position']! * 100).round();
      
      if (!drawnPositions.containsKey(segment)) {
        drawnPositions[segment] = <int>{};
      }
      drawnPositions[segment]!.add(positionIndex);
    }
    
    // Draw each path segment
    for (int segmentIndex = 0; segmentIndex < pathMetrics.length; segmentIndex++) {
      final pathMetric = pathMetrics[segmentIndex];
      final totalLength = pathMetric.length;
      
      // Only draw the traced portions with bright color over the SVG
      const int numSegments = 100;
      for (int i = 0; i < numSegments; i++) {
        // Check if this segment has been drawn by the user
        bool isDrawn = drawnPositions[segmentIndex]?.contains(i) ?? false;
        
        // Also check nearby segments to create smoother transitions
        if (!isDrawn) {
          for (int j = -2; j <= 2; j++) {
            if (drawnPositions[segmentIndex]?.contains(i + j) ?? false) {
              isDrawn = true;
              break;
            }
          }
        }
        
        // Only draw segments that have been traced
        if (isDrawn) {
          final startDistance = (i / numSegments) * totalLength;
          final endDistance = ((i + 1) / numSegments) * totalLength;
          
          final segmentPath = pathMetric.extractPath(startDistance, endDistance);
          
          final paint = Paint()
            ..color = Colors.blue.shade600
            ..style = PaintingStyle.stroke
            ..strokeWidth = 8.0
            ..strokeCap = StrokeCap.round
            ..strokeJoin = StrokeJoin.round;
          
          canvas.drawPath(segmentPath, paint);
        }
      }
    }
    
    // Draw current touch point if actively drawing
    if (userPath.isNotEmpty) {
      final touchPaint = Paint()
        ..color = Colors.orange
        ..style = PaintingStyle.fill;
      
      canvas.drawCircle(userPath.last, 8.0, touchPaint);
    }
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}