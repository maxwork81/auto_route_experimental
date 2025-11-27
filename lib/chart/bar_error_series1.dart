// import 'dart:math';

// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';

// class BarChartSample8 extends StatefulWidget {
//   BarChartSample8({super.key});

//   final Color barBackgroundColor =
//       Colors.green.withValues(alpha: 0.3);
//   final Color barColor = Colors.black.withValues(alpha: .3);

//   @override
//   State<StatefulWidget> createState() => BarChartSample1State();
// }

// class BarChartSample1State extends State<BarChartSample8> {
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: <Widget>[
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Icon(Icons.graphic_eq),
//                 const SizedBox(
//                   width: 32,
//                 ),
//                 Text(
//                   'Sales forecasting chart',
//                   style: TextStyle(
//                     color: Colors.red,
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(
//               height: 32,
//             ),
//             Expanded(
//               child: BarChart(
//                 randomData(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   BarChartGroupData makeGroupData(
//     int x,
//     double y,
//     FlErrorRange errorRange,
//   ) {
//     return BarChartGroupData(
//       x: x,
//       barRods: [
//         BarChartRodData(
//           toY: y,
//           toYErrorRange: errorRange,
//           // color: x >= 4 ? Colors.transparent : widget.barColor,
//           color: widget.barColor,
//           // borderRadius: BorderRadius.zero,
//           borderDashArray: x >= 4 ? [4, 4] : null,
//           width: 22,
//           borderSide: BorderSide(color: widget.barColor, width: 2.0),
//         ),
//       ],
//     );
//   }

//   Widget getTitles(double value, TitleMeta meta) {
//     const style = TextStyle(
//       color: Colors.white,
//       fontWeight: FontWeight.bold,
//       fontSize: 14,
//     );
//     List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

//     Widget text = Text(
//       days[value.toInt()],
//       style: style,
//     );

//     return SideTitleWidget(
//       meta: meta,
//       space: 16,
//       child: text,
//     );
//   }

//   BarChartData randomData() {
//     return BarChartData(
//       // groupsSpace: 40,
      
//       rangeAnnotations: RangeAnnotations(
//         horizontalRangeAnnotations: [
//           HorizontalRangeAnnotation(
//             y1: 0, y2: 10, color: Colors.pink,
//           ),
//           HorizontalRangeAnnotation(
//             y1: 10, y2: 20, color: Colors.brown,
//           ),
//         ],
//         verticalRangeAnnotations: [
//           // VerticalRangeAnnotation(x1: 0, x2: 1, color: Colors.teal),
//           // VerticalRangeAnnotation(x1: 1, x2: 2, color: Colors.purpleAccent)
//         ]
//       ),
//       maxY: 300.0,
//       // barTouchData: BarTouchData(
//       //   enabled: true,
//       // ),
//       // titlesData: FlTitlesData(
//       //   show: true,
//       //   bottomTitles: AxisTitles(
//       //     sideTitles: SideTitles(
//       //       showTitles: true,
//       //       getTitlesWidget: getTitles,
//       //       reservedSize: 38,
//       //     ),
//       //   ),
//       //   leftTitles: const AxisTitles(
//       //     sideTitles: SideTitles(
//       //       reservedSize: 30,
//       //       showTitles: true,
//       //     ),
//       //   ),
//       //   topTitles: const AxisTitles(
//       //     sideTitles: SideTitles(
//       //       showTitles: false,
//       //     ),
//       //   ),
//       //   rightTitles: const AxisTitles(
//       //     sideTitles: SideTitles(
//       //       showTitles: false,
//       //     ),
//       //   ),
//       // ),
//       // borderData: FlBorderData(
//       //   show: true,
//       //   border: Border(
//       //     bottom: BorderSide(width: 2, color: Colors.yellow)
//       //   )
//       // ),
      
      

//       extraLinesData: ExtraLinesData(
//         horizontalLines: [
//           HorizontalLine(y: 40, color: Colors.red),
//           HorizontalLine(y: 60, color: Colors.orange, label: HorizontalLineLabel(labelResolver: (data) => 'ABC'))
//         ],
//         extraLinesOnTop: true,
//         verticalLines: [
//           VerticalLine(x: 0, color: Colors.amber),
//           VerticalLine(x: 1, color: Colors.green),
//           VerticalLine(x: 2, color: Colors.blue),
//         ]
//       ),

//       barGroups: List.generate(3, (i) => BarChartGroupData(
//           x: i,
//           barsSpace: 80,
//           // groupVertically: true,
//           showingTooltipIndicators: [20, 40, 60],
//           barRods: [
//             BarChartRodData(
//               toY: i + 200,
//               /// [NOTE : BAR VALUES]
//               backDrawRodData: BackgroundBarChartRodData(
//                 fromY: 10, toY: 90, show: true, color: Colors.black
//               ),
//               rodStackItems: [
//                 /// [NOTE : BAR VALUES]
//                 BarChartRodStackItem(0, 10, Colors.red,),
//                 BarChartRodStackItem(10, 40, Colors.blue,),
//               ],
//               /// [NOTE : THE LINE OVERLAY BAR]
//               toYErrorRange: FlErrorRange(
//                 lowerBy: 50,
//                 upperBy: 10,
//               ),
//               // color: x >= 4 ? Colors.transparent : widget.barColor,
//               color: widget.barColor,
//               // borderRadius: BorderRadius.zero,
//               // borderDashArray: i >= 4 ? [4, 4] : null,
//               // borderDashArray: [4, 4, 4, 4, 4],
//               width: 24,
//               borderSide: BorderSide(color: widget.barColor, width: 1.0),
//             ),
//           ],
//         )).toList(),
//       // gridData: const FlGridData(
//       //   show: true,

//       // ),
//       errorIndicatorData: FlErrorIndicatorData(
//         painter: _errorPainter,
//       ),
//     );
//   }

//   FlSpotErrorRangePainter _errorPainter(
//     BarChartSpotErrorRangeCallbackInput input,
//   ) =>
//       FlSimpleErrorPainter(
//         lineWidth: 2.0,
//         capLength: 14,
//         lineColor: input.groupIndex < 4
//             ? Colors.orange
//             : Colors.purple.withValues(alpha: 0.5),
//       );
// }




// // import 'package:fl_chart/fl_chart.dart';
// // import 'package:flutter/material.dart';

// // class BarChartSample8 extends StatefulWidget {
// //   BarChartSample8({super.key});

// //   final Color background = const Color(0xFF1E1E1E);
// //   final Color axisColor = Colors.white70;

// //   @override
// //   State<StatefulWidget> createState() => _BarChartSample8State();
// // }

// // class _BarChartSample8State extends State<BarChartSample8> {
// //   // Years mapped to x positions (0..4)
// //   final List<String> years = const ['2021', '2022', '2023', '2024', '2025'];

// //   // Stacked segment values per year (thousands)
// //   // Values are illustrative to resemble the screenshot
// //   final List<double> bonds = [40, 55, 25, 50, 65];
// //   final List<double> cashRepo = [120, 90, 110, 60, 95];
// //   final List<double> funds = [80, 70, 180, 85, 75];
// //   final List<double> stocks = [60, 55, 140, 160, 50];
// //   final List<double> structured = [35, 20, 60, 45, 30];

// //   // Team average, high and low per year (used for dashed line and whiskers)
// //   final List<double> teamAvg = [380, 360, 680, 620, 460];
// //   final List<double> teamLow = [350, 330, 600, 540, 420];
// //   final List<double> teamHigh = [410, 430, 760, 700, 500];

// //   // Colors inspired by the screenshot
// //   final Color cBonds = const Color(0xFFFF6A32); // Bonds (orange)
// //   final Color cCash = const Color(0xFFC7A793); // Cash & repo (beige)
// //   final Color cFunds = const Color(0xFFE6E3DF); // Funds (light grey)
// //   final Color cStocks = const Color(0xFFFFD88B); // Stocks (pale yellow)
// //   final Color cStructured = const Color(0xFFBDB7C8); // Structured & others (lilac)
// //   final Color cLine = const Color(0xFF986B49); // dashed line color

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.all(16),
// //       child: Column(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: <Widget>[
// //           Text(
// //             'CONTRIBUTION BY PRODUCT TYPE',
// //             style: TextStyle(
// //               color: cLine,
// //               fontSize: 18,
// //               letterSpacing: 2.0,
// //               fontWeight: FontWeight.w700,
// //             ),
// //           ),
// //           const SizedBox(height: 12),
// //           _buildInlineLegend(),
// //           const SizedBox(height: 12),
// //           Expanded(
// //             child: Stack(
// //               fit: StackFit.expand,
// //               children: [
// //                 BarChart(_barChartData()),
// //                 // Overlaid dashed line with dots for Team avg.
// //                 IgnorePointer(child: LineChart(_lineChartData())),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(height: 8),
// //           _buildCategoryLegend(),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildInlineLegend() {
// //     return Row(
// //       mainAxisAlignment: MainAxisAlignment.start,
// //       children: [
// //         Row(children: [
// //           Container(
// //             width: 8,
// //             height: 8,
// //             decoration: BoxDecoration(color: cLine, shape: BoxShape.circle),
// //           ),
// //           const SizedBox(width: 8),
// //           const Text('Team avg.', style: TextStyle(color: Colors.white70)),
// //         ]),
// //         const SizedBox(width: 24),
// //         Row(children: [
// //           Container(width: 16, height: 2, color: Colors.white70),
// //           Container(width: 2, height: 12, color: Colors.white70),
// //           Container(width: 16, height: 2, color: Colors.white70),
// //           const SizedBox(width: 8),
// //           const Text('Team high/low', style: TextStyle(color: Colors.white70)),
// //         ]),
// //       ],
// //     );
// //   }

// //   Widget _buildCategoryLegend() {
// //     Widget item(Color c, String t) => Row(children: [
// //           Container(width: 10, height: 10, decoration: BoxDecoration(color: c, shape: BoxShape.circle)),
// //           const SizedBox(width: 8),
// //           Text(t, style: const TextStyle(color: Colors.white70)),
// //         ]);
// //     return Wrap(
// //       alignment: WrapAlignment.center,
// //       spacing: 24,
// //       runSpacing: 8,
// //       children: [
// //         item(cBonds, 'Bonds'),
// //         item(cCash, 'Cash & repo'),
// //         item(cFunds, 'Funds'),
// //         item(cStocks, 'Stocks'),
// //         item(cStructured, 'Structured pdts. & others'),
// //       ],
// //     );
// //   }

// //   BarChartData _barChartData() {
// //     final totals = List<double>.generate(years.length, (i) =>
// //         bonds[i] + cashRepo[i] + funds[i] + stocks[i] + structured[i]);

// //     return BarChartData(
// //       alignment: BarChartAlignment.spaceAround,
// //       maxY: (totals.reduce((a, b) => a > b ? a : b) * 1.2).ceilToDouble(),
// //       minY: 0,
// //       groupsSpace: 28,
// //       gridData: FlGridData(
// //         show: true,
// //         drawVerticalLine: false,
// //         getDrawingHorizontalLine: (value) => const FlLine(color: Colors.white10, strokeWidth: 1),
// //       ),
// //       titlesData: FlTitlesData(
// //         leftTitles: AxisTitles(
// //           sideTitles: SideTitles(
// //             showTitles: true,
// //             reservedSize: 44,
// //             getTitlesWidget: (value, meta) {
// //               if (value % 200 != 0) return const SizedBox.shrink();
// //               return Text('${value.toInt()}k', style: TextStyle(color: widget.axisColor, fontSize: 12));
// //             },
// //           ),
// //         ),
// //         rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
// //         topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
// //         bottomTitles: AxisTitles(
// //           sideTitles: SideTitles(
// //             showTitles: true,
// //             reservedSize: 36,
// //             getTitlesWidget: (value, meta) {
// //               final i = value.toInt();
// //               if (i < 0 || i >= years.length) return const SizedBox.shrink();
// //               return Padding(
// //                 padding: const EdgeInsets.only(top: 6),
// //                 child: Text(years[i], style: const TextStyle(color: Colors.white70)),
// //               );
// //             },
// //           ),
// //         ),
// //       ),
// //       borderData: FlBorderData(show: false),
// //       barGroups: List.generate(years.length, (i) {
// //         final total = totals[i];
// //         final isForecast = i == years.length - 1;
// //         final borderSide = isForecast ? const BorderSide(color: Colors.white, width: 2) : BorderSide.none;
// //         return BarChartGroupData(
// //           x: i,
// //           barsSpace: 0,
// //           barRods: [
// //             // Main stacked column
// //             BarChartRodData(
// //               toY: total,
// //               width: 18,
// //               borderRadius: BorderRadius.zero,
// //               color: Colors.transparent,
// //               borderSide: borderSide,
// //               rodStackItems: [
// //                 BarChartRodStackItem(0, bonds[i], cBonds),
// //                 BarChartRodStackItem(bonds[i], bonds[i] + cashRepo[i], cCash),
// //                 BarChartRodStackItem(bonds[i] + cashRepo[i], bonds[i] + cashRepo[i] + funds[i], cFunds),
// //                 BarChartRodStackItem(bonds[i] + cashRepo[i] + funds[i], bonds[i] + cashRepo[i] + funds[i] + stocks[i], cStocks),
// //                 BarChartRodStackItem(bonds[i] + cashRepo[i] + funds[i] + stocks[i], total, cStructured),
// //               ],
// //             ),
// //             // Ultra-thin invisible rod used only to draw error bars at the team average
// //             BarChartRodData(
// //               toY: teamAvg[i],
// //               toYErrorRange: FlErrorRange(
// //                 lowerBy: (teamAvg[i] - teamLow[i]).abs(),
// //                 upperBy: (teamHigh[i] - teamAvg[i]).abs(),
// //               ),
// //               width: 0.01,
// //               color: Colors.transparent,
// //             ),
// //           ],
// //         );
// //       }),
// //       errorIndicatorData: FlErrorIndicatorData(
// //         painter: (input) => FlSimpleErrorPainter(
// //           lineWidth: 2,
// //           capLength: 12,
// //           lineColor: Colors.white70,
// //         ),
// //       ),
// //     );
// //   }

// //   LineChartData _lineChartData() {
// //     final maxY = (([...teamHigh]..sort()).last * 1.2).ceilToDouble();
// //     return LineChartData(
// //       minY: 0,
// //       maxY: maxY,
// //       minX: -0.5,
// //       maxX: years.length - 0.5,
// //       gridData: const FlGridData(show: false),
// //       // IMPORTANT: Reserve the same spaces as BarChart so the plot areas align
// //       titlesData: FlTitlesData(
// //         leftTitles: AxisTitles(
// //           sideTitles: SideTitles(showTitles: false, reservedSize: 44),
// //         ),
// //         bottomTitles: AxisTitles(
// //           sideTitles: SideTitles(showTitles: false, reservedSize: 36),
// //         ),
// //         rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
// //         topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
// //       ),
// //       borderData: FlBorderData(show: false),
// //       lineTouchData: const LineTouchData(enabled: false),
// //       lineBarsData: [
// //         LineChartBarData(
// //           spots: [
// //             for (int i = 0; i < years.length; i++) FlSpot(i.toDouble(), teamAvg[i])
// //           ],
// //           isCurved: false,
// //           color: cLine,
// //           barWidth: 2,
// //           dashArray: [6, 6],
// //           dotData: FlDotData(
// //             show: true,
// //             getDotPainter: (s, d, i, b) => FlDotCirclePainter(
// //               radius: 3.5,
// //               color: Colors.black,
// //               strokeWidth: 0,
// //               strokeColor: Colors.black,
// //             ),
// //           ),
// //         ),
// //       ],
// //     );
// //   }
// // }




























import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class BarChartSample8 extends StatefulWidget {
  BarChartSample8({super.key});

  final Color barBackgroundColor = Colors.green.withOpacity(0.3);
  final Color barColor = Colors.black.withOpacity(.3);

  @override
  State<StatefulWidget> createState() => BarChartSample1State();
}

class BarChartSample1State extends State<BarChartSample8> {
  // --- keep your original visual tuning here ---
  final double leftReservedSize = 44;
  final double bottomReservedSize = 36;
  final double topReservedSize = 8;
  final double rightReservedSize = 12;

  @override
  Widget build(BuildContext context) {
    // Build BarChartData using your original method (data unchanged)
    final barData = randomData();

    // Build LineChartData from barData so we don't touch the original numbers
    final lineData = _buildLineOverlayFromBarData(barData);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.graphic_eq),
                const SizedBox(
                  width: 32,
                ),
                Text(
                  'Sales forecasting chart',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 32,
            ),
            // Stack: BarChart below, LineChart (dashed + dots) on top
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  BarChart(barData),
                  // IgnorePointer so touches still go to BarChart if needed
                  IgnorePointer(
                    child: Padding(
                      // Align plotting areas: match reserved sizes used by BarChart
                      // We don't use ad-hoc bottom padding — reserved sizes in titlesData align charts.
                      padding: EdgeInsets.zero,
                      child: LineChart(lineData),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build LineChartData from the BarChartData so the points use the exact bar toY values.
  LineChartData _buildLineOverlayFromBarData(BarChartData barData) {
    final groups = barData.barGroups;
    final int groupCount = groups.length;
    final minX = -0.5;
    final maxX = groupCount - 0.5;
    final spots = <FlSpot>[];

    for (var i = 0; i < groupCount; i++) {
      final group = groups[i];
      // We assume first rod contains the toY used in your original data
      final rod = group.barRods.first;
      final y = rod.toY;
      spots.add(FlSpot(i.toDouble(), y));
    }

    return LineChartData(
      minY: barData.minY ?? 0,
      maxY: barData.maxY ?? 300,
      minX: minX,
      maxX: maxX,
      gridData: FlGridData(show: false),
      // Important: Use the same reserved sizes so inner plot area matches BarChart
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false, reservedSize: leftReservedSize)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false, reservedSize: rightReservedSize)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false, reservedSize: topReservedSize)),
        bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false, reservedSize: bottomReservedSize)),
      ),
      borderData: FlBorderData(show: false),
      lineTouchData: const LineTouchData(enabled: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: false,
          color: const Color(0xFFDE7A3D), // orange
          barWidth: 2.6,
          dashArray: [8, 6], // dashed pattern
          dotData: FlDotData(
            show: true,
            getDotPainter: (spot, percent, index, barData) {
              return FlDotCirclePainter(
                radius: 6.0,
                color: const Color(0xFFDE7A3D),
                strokeWidth: 0,
                strokeColor: Colors.transparent,
              );
            },
          ),
        ),
      ],
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y,
    FlErrorRange errorRange,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          toYErrorRange: errorRange,
          color: widget.barColor,
          borderDashArray: x >= 4 ? [4, 4] : null,
          width: 22,
          borderSide: BorderSide(color: widget.barColor, width: 2.0),
        ),
      ],
    );
  }

  Widget getTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: 14,
    );
    List<String> days = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

    Widget text = Text(
      days[value.toInt()],
      style: style,
    );

    return SideTitleWidget(
      meta: meta,
      space: 16,
      child: text,
    );
  }

  BarChartData randomData() {
    // <<< YOUR ORIGINAL DATA AND BAR GROUP GENERATION KEPT EXACTLY AS BEFORE >>>
    return BarChartData(
      rangeAnnotations: RangeAnnotations(
        horizontalRangeAnnotations: [
          HorizontalRangeAnnotation(
            y1: 0, y2: 10, color: Colors.pink,
          ),
          HorizontalRangeAnnotation(
            y1: 10, y2: 20, color: Colors.brown,
          ),
        ],
        verticalRangeAnnotations: [],
      ),
      maxY: 300.0,
      extraLinesData: ExtraLinesData(
        horizontalLines: [
          HorizontalLine(y: 40, color: Colors.red),
          HorizontalLine(y: 60, color: Colors.orange, label: HorizontalLineLabel(labelResolver: (data) => 'ABC'))
        ],
        extraLinesOnTop: true,
        verticalLines: [
          VerticalLine(x: 0, color: Colors.amber),
          VerticalLine(x: 1, color: Colors.green),
          VerticalLine(x: 2, color: Colors.blue),
        ],
      ),
      barGroups: List.generate(3, (i) => BarChartGroupData(
        x: i,
        barsSpace: 80,
        showingTooltipIndicators: [20, 40, 60],
        barRods: [
          BarChartRodData(
            toY: i + 200,
            /// [NOTE : BAR VALUES] (kept unchanged)
            backDrawRodData: BackgroundBarChartRodData(
              fromY: 10, toY: 90, show: true, color: Colors.black
            ),
            rodStackItems: [
              /// [NOTE : BAR VALUES] (kept unchanged)
              BarChartRodStackItem(0, 10, Colors.red,),
              BarChartRodStackItem(10, 40, Colors.blue,),
            ],
            /// [NOTE : THE LINE OVERLAY BAR]
            toYErrorRange: FlErrorRange(
              lowerBy: 50,
              upperBy: 10,
            ),
            color: widget.barColor,
            width: 24,
            borderSide: BorderSide(color: widget.barColor, width: 1.0),
          ),
        ],
      )).toList(),
      errorIndicatorData: FlErrorIndicatorData(
        painter: _errorPainter,
      ),
      // titles/grid/border kept default (you can uncomment and reuse yours if needed)
      alignment: BarChartAlignment.spaceAround,
      gridData: const FlGridData(
        show: true,
        drawVerticalLine: false,
      ),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: leftReservedSize, interval: 50, getTitlesWidget: (value, meta) {
            final v = value.toInt();
            if (v % 50 != 0) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Text('$v', style: const TextStyle(color: Colors.black54, fontSize: 12)),
            );
          }),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: true, reservedSize: bottomReservedSize, getTitlesWidget: (value, meta) {
            final i = value.toInt();
            final labels = ['2021', '2022', '2023'];
            if (i < 0 || i >= labels.length) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(labels[i], style: const TextStyle(color: Colors.black54)),
            );
          })
        ),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      groupsSpace: 28,
      barTouchData: BarTouchData(enabled: true),
    );
  }

  FlSpotErrorRangePainter _errorPainter(
    BarChartSpotErrorRangeCallbackInput input,
  ) =>
      FlSimpleErrorPainter(
        lineWidth: 2.0,
        capLength: 14,
        lineColor: input.groupIndex < 4
            ? Colors.orange
            : Colors.purple.withOpacity(0.5),
      );
}
