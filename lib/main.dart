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
    // Create the exact path from the SVG data with proper scaling
    svgBorderPath = Path();
    
    // The SVG viewBox is 252x498, and our container is 350x550
    // Calculate scale to fit properly while maintaining aspect ratio
    double containerWidth = 350;
    double containerHeight = 550;
    double svgWidth = 252;
    double svgHeight = 498;
    
    double scaleX = containerWidth / svgWidth;
    double scaleY = containerHeight / svgHeight;
    scale = scaleX < scaleY ? scaleX : scaleY; // Use smaller scale to maintain aspect ratio
    
    // Center the path in the container
    double scaledSvgWidth = svgWidth * scale;
    double scaledSvgHeight = svgHeight * scale;
    offset = Offset(
      (containerWidth - scaledSvgWidth) / 2,
      (containerHeight - scaledSvgHeight) / 2
    );
    
    // Use the exact SVG path data with scaling and offset
    svgBorderPath.moveTo(93.8502 * scale + offset.dx, 9.37772 * scale + offset.dy);
    
    svgBorderPath.cubicTo(
      97.4234 * scale + offset.dx, 8.42726 * scale + offset.dy,
      104.179 * scale + offset.dx, 7.07661 * scale + offset.dy,
      108.864 * scale + offset.dx, 6.38627 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      113.548 * scale + offset.dx, 5.68593 * scale + offset.dy,
      120.184 * scale + offset.dx, 5.06562 * scale + offset.dy,
      123.627 * scale + offset.dx, 5.00559 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      127.07 * scale + offset.dx, 4.94556 * scale + offset.dy,
      134.276 * scale + offset.dx, 5.37578 * scale + offset.dy,
      139.641 * scale + offset.dx, 5.95606 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      145.006 * scale + offset.dx, 6.54635 * scale + offset.dy,
      152.783 * scale + offset.dx, 7.877 * scale + offset.dy,
      156.906 * scale + offset.dx, 8.9175 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      161.04 * scale + offset.dx, 9.95801 * scale + offset.dy,
      168.237 * scale + offset.dx, 12.3392 * scale + offset.dy,
      172.921 * scale + offset.dx, 14.2201 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      177.605 * scale + offset.dx, 16.091 * scale + offset.dy,
      183.23 * scale + offset.dx, 18.6122 * scale + offset.dy,
      185.432 * scale + offset.dx, 19.8228 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      187.634 * scale + offset.dx, 21.0234 * scale + offset.dy,
      191.017 * scale + offset.dx, 22.9944 * scale + offset.dy,
      192.959 * scale + offset.dx, 24.205 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      194.9 * scale + offset.dx, 25.4155 * scale + offset.dy,
      198.954 * scale + offset.dx, 28.2569 * scale + offset.dy,
      201.967 * scale + offset.dx, 30.518 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      204.979 * scale + offset.dx, 32.7791 * scale + offset.dy,
      211.075 * scale + offset.dx, 38.4119 * scale + offset.dy,
      215.499 * scale + offset.dx, 43.0241 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      219.923 * scale + offset.dx, 47.6464 * scale + offset.dy,
      225.378 * scale + offset.dx, 54.1195 * scale + offset.dy,
      227.62 * scale + offset.dx, 57.4212 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      229.872 * scale + offset.dx, 60.7228 * scale + offset.dy,
      233.515 * scale + offset.dx, 67.0258 * scale + offset.dy,
      235.727 * scale + offset.dx, 71.428 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      237.939 * scale + offset.dx, 75.8301 * scale + offset.dy,
      240.871 * scale + offset.dx, 83.0336 * scale + offset.dy,
      242.253 * scale + offset.dx, 87.4358 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      243.624 * scale + offset.dx, 91.8379 * scale + offset.dy,
      245.315 * scale + offset.dx, 98.5912 * scale + offset.dy,
      245.996 * scale + offset.dx, 102.443 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      246.797 * scale + offset.dx, 106.985 * scale + offset.dy,
      247.057 * scale + offset.dx, 114.549 * scale + offset.dy,
      246.717 * scale + offset.dx, 123.954 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      246.336 * scale + offset.dx, 134.629 * scale + offset.dy,
      245.626 * scale + offset.dx, 140.442 * scale + offset.dy,
      244.024 * scale + offset.dx, 145.964 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      242.833 * scale + offset.dx, 150.086 * scale + offset.dy,
      239.941 * scale + offset.dx, 157.52 * scale + offset.dy,
      237.608 * scale + offset.dx, 162.472 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      235.276 * scale + offset.dx, 167.425 * scale + offset.dy,
      231.403 * scale + offset.dx, 174.408 * scale + offset.dy,
      229.011 * scale + offset.dx, 177.98 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      226.619 * scale + offset.dx, 181.552 * scale + offset.dy,
      222.595 * scale + offset.dx, 186.964 * scale + offset.dy,
      220.083 * scale + offset.dx, 189.986 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      217.561 * scale + offset.dx, 193.007 * scale + offset.dy,
      215.269 * scale + offset.dx, 195.719 * scale + offset.dy,
      214.978 * scale + offset.dx, 195.989 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      214.698 * scale + offset.dx, 196.259 * scale + offset.dy,
      213.667 * scale + offset.dx, 197.499 * scale + offset.dy,
      212.706 * scale + offset.dx, 198.74 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      211.015 * scale + offset.dx, 200.921 * scale + offset.dy,
      211.045 * scale + offset.dx, 201.131 * scale + offset.dy,
      213.827 * scale + offset.dx, 205.243 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      215.409 * scale + offset.dx, 207.584 * scale + offset.dy,
      218.331 * scale + offset.dx, 212.757 * scale + offset.dy,
      220.333 * scale + offset.dx, 216.749 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      222.335 * scale + offset.dx, 220.741 * scale + offset.dy,
      225.167 * scale + offset.dx, 227.944 * scale + offset.dy,
      226.629 * scale + offset.dx, 232.757 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      229.011 * scale + offset.dx, 240.6 * scale + offset.dy,
      229.291 * scale + offset.dx, 243.122 * scale + offset.dy,
      229.311 * scale + offset.dx, 257.018 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      229.331 * scale + offset.dx, 270.025 * scale + offset.dy,
      228.971 * scale + offset.dx, 273.897 * scale + offset.dy,
      227.059 * scale + offset.dx, 281.03 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      225.808 * scale + offset.dx, 285.712 * scale + offset.dy,
      223.686 * scale + offset.dx, 292.236 * scale + offset.dy,
      222.335 * scale + offset.dx, 295.537 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      220.984 * scale + offset.dx, 298.839 * scale + offset.dy,
      217.901 * scale + offset.dx, 304.692 * scale + offset.dy,
      215.479 * scale + offset.dx, 308.544 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      213.057 * scale + offset.dx, 312.395 * scale + offset.dy,
      208.452 * scale + offset.dx, 318.248 * scale + offset.dy,
      205.24 * scale + offset.dx, 321.55 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      202.037 * scale + offset.dx, 324.852 * scale + offset.dy,
      196.722 * scale + offset.dx, 329.634 * scale + offset.dy,
      193.419 * scale + offset.dx, 332.175 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      190.126 * scale + offset.dx, 334.726 * scale + offset.dy,
      184.391 * scale + offset.dx, 338.438 * scale + offset.dy,
      173.922 * scale + offset.dx, 344.061 * scale + offset.dy,
    );
    svgBorderPath.lineTo(171.99 * scale + offset.dx, 350.814 * scale + offset.dy);
    svgBorderPath.cubicTo(
      170.929 * scale + offset.dx, 354.526 * scale + offset.dy,
      165.714 * scale + offset.dx, 372.645 * scale + offset.dy,
      160.4 * scale + offset.dx, 391.084 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      155.085 * scale + offset.dx, 409.513 * scale + offset.dy,
      148.309 * scale + offset.dx, 433.154 * scale + offset.dy,
      145.326 * scale + offset.dx, 443.609 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      142.353 * scale + offset.dx, 454.065 * scale + offset.dy,
      139.041 * scale + offset.dx, 465.54 * scale + offset.dy,
      137.97 * scale + offset.dx, 469.122 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      136.899 * scale + offset.dx, 472.704 * scale + offset.dy,
      135.277 * scale + offset.dx, 478.326 * scale + offset.dy,
      134.366 * scale + offset.dx, 481.628 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      133.456 * scale + offset.dx, 484.93 * scale + offset.dy,
      132.164 * scale + offset.dx, 488.751 * scale + offset.dy,
      131.504 * scale + offset.dx, 490.132 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      130.713 * scale + offset.dx, 491.783 * scale + offset.dy,
      129.482 * scale + offset.dx, 492.633 * scale + offset.dy,
      127.881 * scale + offset.dx, 492.633 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      125.749 * scale + offset.dx, 492.633 * scale + offset.dy,
      125.188 * scale + offset.dx, 491.743 * scale + offset.dy,
      123.096 * scale + offset.dx, 485.13 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      121.795 * scale + offset.dx, 480.998 * scale + offset.dy,
      118.672 * scale + offset.dx, 470.643 * scale + offset.dy,
      116.16 * scale + offset.dx, 462.118 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      113.648 * scale + offset.dx, 453.594 * scale + offset.dy,
      110.345 * scale + offset.dx, 442.339 * scale + offset.dy,
      108.824 * scale + offset.dx, 437.106 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      107.302 * scale + offset.dx, 431.874 * scale + offset.dy,
      104.47 * scale + offset.dx, 422.199 * scale + offset.dy,
      102.528 * scale + offset.dx, 415.596 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      100.576 * scale + offset.dx, 408.993 * scale + offset.dy,
      96.7628 * scale + offset.dx, 396.166 * scale + offset.dy,
      94.0304 * scale + offset.dx, 387.082 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      91.308 * scale + offset.dx, 378.007 * scale + offset.dy,
      87.3344 * scale + offset.dx, 364.571 * scale + offset.dy,
      81.3391 * scale + offset.dx, 343.881 * scale + offset.dy,
    );
    svgBorderPath.lineTo(73.8324 * scale + offset.dx, 340.399 * scale + offset.dy);
    svgBorderPath.cubicTo(
      69.7087 * scale + offset.dx, 338.488 * scale + offset.dy,
      63.6233 * scale + offset.dx, 334.986 * scale + offset.dy,
      60.3203 * scale + offset.dx, 332.625 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      57.0174 * scale + offset.dx, 330.254 * scale + offset.dy,
      51.4124 * scale + offset.dx, 325.222 * scale + offset.dy,
      47.8792 * scale + offset.dx, 321.43 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      44.3361 * scale + offset.dx, 317.648 * scale + offset.dy,
      40.0222 * scale + offset.dx, 312.295 * scale + offset.dy,
      38.2907 * scale + offset.dx, 309.544 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      36.5591 * scale + offset.dx, 306.793 * scale + offset.dy,
      34.227 * scale + offset.dx, 302.521 * scale + offset.dy,
      33.096 * scale + offset.dx, 300.039 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      31.975 * scale + offset.dx, 297.558 * scale + offset.dy,
      30.5738 * scale + offset.dx, 294.187 * scale + offset.dy,
      29.9933 * scale + offset.dx, 292.536 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      29.4027 * scale + offset.dx, 290.885 * scale + offset.dy,
      28.2517 * scale + offset.dx, 287.053 * scale + offset.dy,
      27.441 * scale + offset.dx, 284.032 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      26.6203 * scale + offset.dx, 281.01 * scale + offset.dy,
      25.4092 * scale + offset.dx, 274.257 * scale + offset.dy,
      24.7486 * scale + offset.dx, 269.024 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      24.068 * scale + offset.dx, 263.662 * scale + offset.dy,
      23.8178 * scale + offset.dx, 255.808 * scale + offset.dy,
      24.1681 * scale + offset.dx, 251.016 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      24.5084 * scale + offset.dx, 246.333 * scale + offset.dy,
      25.6894 * scale + offset.dx, 238.91 * scale + offset.dy,
      26.7904 * scale + offset.dx, 234.508 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      27.9014 * scale + offset.dx, 230.105 * scale + offset.dy,
      30.804 * scale + offset.dx, 222.452 * scale + offset.dy,
      33.2462 * scale + offset.dx, 217.499 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      35.6883 * scale + offset.dx, 212.547 * scale + offset.dy,
      38.5009 * scale + offset.dx, 207.294 * scale + offset.dy,
      41.3034 * scale + offset.dx, 203.172 * scale + offset.dy,
    );
    svgBorderPath.lineTo(36.6092 * scale + offset.dx, 198.33 * scale + offset.dy);
    svgBorderPath.cubicTo(
      34.0369 * scale + offset.dx, 195.669 * scale + offset.dy,
      30.4036 * scale + offset.dx, 191.467 * scale + offset.dy,
      28.552 * scale + offset.dx, 188.985 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      26.7003 * scale + offset.dx, 186.504 * scale + offset.dy,
      24.1881 * scale + offset.dx, 182.912 * scale + offset.dy,
      22.977 * scale + offset.dx, 180.981 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      21.7659 * scale + offset.dx, 179.05 * scale + offset.dy,
      19.0435 * scale + offset.dx, 173.878 * scale + offset.dy,
      16.9116 * scale + offset.dx, 169.476 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      14.7897 * scale + offset.dx, 165.074 * scale + offset.dy,
      11.8771 * scale + offset.dx, 158.09 * scale + offset.dy,
      10.4458 * scale + offset.dx, 153.968 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      9.01455 * scale + offset.dx, 149.836 * scale + offset.dy,
      7.10285 * scale + offset.dx, 141.732 * scale + offset.dy,
      6.21206 * scale + offset.dx, 135.959 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      5.08105 * scale + offset.dx, 128.676 * scale + offset.dy,
      4.76076 * scale + offset.dx, 122.463 * scale + offset.dy,
      5.17113 * scale + offset.dx, 115.7 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      5.50142 * scale + offset.dx, 110.337 * scale + offset.dy,
      6.47229 * scale + offset.dx, 102.453 * scale + offset.dy,
      7.32305 * scale + offset.dx, 98.191 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      8.18382 * scale + offset.dx, 93.9289 * scale + offset.dy,
      10.0555 * scale + offset.dx, 87.2857 * scale + offset.dy,
      11.4868 * scale + offset.dx, 83.4338 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      12.928 * scale + offset.dx, 79.582 * scale + offset.dy,
      15.8306 * scale + offset.dx, 73.1688 * scale + offset.dy,
      17.9425 * scale + offset.dx, 69.1769 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      20.0544 * scale + offset.dx, 65.1849 * scale + offset.dy,
      23.4674 * scale + offset.dx, 59.5622 * scale + offset.dy,
      25.5293 * scale + offset.dx, 56.6708 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      27.5811 * scale + offset.dx, 53.7794 * scale + offset.dy,
      30.6839 * scale + offset.dx, 49.8475 * scale + offset.dy,
      32.4054 * scale + offset.dx, 47.9165 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      34.137 * scale + offset.dx, 45.9856 * scale + offset.dy,
      37.0696 * scale + offset.dx, 42.804 * scale + offset.dy,
      38.9312 * scale + offset.dx, 40.8331 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      40.7829 * scale + offset.dx, 38.8621 * scale + offset.dy,
      44.7865 * scale + offset.dx, 35.2503 * scale + offset.dy,
      47.8092 * scale + offset.dx, 32.8191 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      50.8419 * scale + offset.dx, 30.378 * scale + offset.dy,
      54.6653 * scale + offset.dx, 27.4565 * scale + offset.dy,
      56.3167 * scale + offset.dx, 26.316 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      57.9682 * scale + offset.dx, 25.1854 * scale + offset.dy,
      62.252 * scale + offset.dx, 22.6342 * scale + offset.dy,
      65.8252 * scale + offset.dx, 20.6532 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      69.3984 * scale + offset.dx, 18.6723 * scale + offset.dy,
      75.7141 * scale + offset.dx, 15.7108 * scale + offset.dy,
      79.8377 * scale + offset.dx, 14.07 * scale + offset.dy,
    );
    svgBorderPath.cubicTo(
      83.9714 * scale + offset.dx, 12.4392 * scale + offset.dy,
      90.2771 * scale + offset.dx, 10.3282 * scale + offset.dy,
      93.8502 * scale + offset.dx, 9.37772 * scale + offset.dy,
    );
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

  double _findPositionOnPath(Offset point) {
    const double tolerance = 35.0; // Increased tolerance for easier drawing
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
          
          // Add all positions along the path between last and current position
          if (drawnSegments.isNotEmpty) {
            double lastPosition = drawnSegments.last;
            _fillPathBetween(lastPosition, currentPosition);
          }
          
          drawnSegments.add(currentPosition);
          
          // Calculate progress based on unique drawn segments
          Set<int> uniqueSegments = {};
          for (double pos in drawnSegments) {
            uniqueSegments.add((pos * 100).round());
          }
          progress = (uniqueSegments.length / 100.0).clamp(0.0, 1.0);
        });
      } else {
        setState(() {
          isDrawing = false;
        });
      }
    }
  }
  
  void _fillPathBetween(double startPos, double endPos) {
    const int steps = 20;
    
    // Handle wrapping around the path (0.0 to 1.0)
    double diff = endPos - startPos;
    
    if (diff.abs() > 0.5) {
      // Likely crossing the seam, fill in both directions
      if (startPos > endPos) {
        // Going from high to low (crossing seam)
        for (int i = 0; i <= steps; i++) {
          double pos = startPos + (1.0 - startPos) * (i / steps);
          drawnSegments.add(pos % 1.0);
        }
        for (int i = 0; i <= steps; i++) {
          double pos = endPos * (i / steps);
          drawnSegments.add(pos);
        }
      } else {
        // Going from low to high (crossing seam)
        for (int i = 0; i <= steps; i++) {
          double pos = startPos - startPos * (i / steps);
          drawnSegments.add(pos.abs());
        }
        for (int i = 0; i <= steps; i++) {
          double pos = (1.0 - endPos) + endPos * (i / steps);
          drawnSegments.add(pos % 1.0);
        }
      }
    } else {
      // Normal case - interpolate between start and end
      for (int i = 0; i <= steps; i++) {
        double pos = startPos + diff * (i / steps);
        drawnSegments.add(pos % 1.0);
      }
    }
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
                      // Background SVG
                      Positioned.fill(
                        child: SvgPicture.asset(
                          'assets/svg/Vector.svg',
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
    final pathMetrics = svgBorderPath.computeMetrics().toList();
    if (pathMetrics.isEmpty) return;
    
    final pathMetric = pathMetrics.first;
    final totalLength = pathMetric.length;
    
    // Create a set to track which parts of the path have been drawn
    Set<int> drawnPositions = {};
    
    // Convert drawn segments to position indices for efficient lookup
    for (double segmentPosition in drawnSegments) {
      int positionIndex = (segmentPosition * 100).round(); // Discretize to 100 segments
      drawnPositions.add(positionIndex);
    }
    
    // Only draw the traced portions with bright color over the SVG
    const int numSegments = 100;
    for (int i = 0; i < numSegments; i++) {
      // Check if this segment has been drawn by the user
      bool isDrawn = drawnPositions.contains(i);
      
      // Also check nearby segments to create smoother transitions
      if (!isDrawn) {
        for (int j = -2; j <= 2; j++) {
          if (drawnPositions.contains(i + j)) {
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