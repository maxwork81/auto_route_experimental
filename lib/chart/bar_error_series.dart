// main.dart
import 'package:flutter/material.dart';
import 'dart:math';

import 'package:nimble_charts/flutter.dart' as charts;


class YearData {
  final String year;
  final int columnValue; // bar / column height (the grey column)
  final int low; // error bar low
  final int avg; // avg (circle & line)
  final int high; // error bar high

  YearData({required this.year, required this.columnValue, required this.low, required this.avg, required this.high});
}

class ComboChartDemo extends StatelessWidget {
  final List<YearData> data = [
    YearData(year: '2021', columnValue: 280000, low: 120000, avg: 250000, high: 320000),
    YearData(year: '2022', columnValue: 200000, low: 80000,  avg: 230000, high: 300000),
    YearData(year: '2023', columnValue: 300000, low: 220000, avg: 270000, high: 380000),
    YearData(year: '2024', columnValue: 360000, low: 240000, avg: 410000, high: 500000),
    YearData(year: '2025', columnValue: 260000, low: 150000, avg: 230000, high: 290000),
  ];

  @override
  Widget build(BuildContext context) {
    // Column series (light grey bars)
    final columnSeries = charts.Series<YearData, String>(
      id: 'Column',
      domainFn: (d, _) => d.year,
      measureFn: (d, _) => d.columnValue,
      colorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFFECEBE9)), // light grey fill
      data: data,
    );

    // "Range" series approximating error bars (thin vertical bars from low -> high)
    // We'll assign a custom renderer id and configure a narrow bar renderer for it.
    final rangeSeries = charts.Series<YearData, String>(
      id: 'Team high/low',
      domainFn: (d, _) => d.year,
      // measureFn is not used when we set lower/upper; supply null to avoid extra bar
      measureFn: (d, _) => null,
      // The charts package will use these for range bars when renderer supports them:
      measureLowerBoundFn: (d, _) => d.low,
      measureUpperBoundFn: (d, _) => d.high,
      colorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFFDE7A3D)), // orange
      data: data,
    )
      // set attribute so this series uses the 'rangeBar' renderer we configure below:
      ..setAttribute(charts.rendererIdKey, 'rangeBar');

    // Line series for the avg values (dashed line + circle markers)
    final avgSeries = charts.Series<YearData, String>(
      id: 'Team avg.',
      domainFn: (d, _) => d.year,
      measureFn: (d, _) => d.avg,
      data: data,
      colorFn: (_, __) => charts.ColorUtil.fromDartColor(Color(0xFFDE7A3D)), // orange
    )
      // set attribute so we can identify and style via renderer config if needed
      ..setAttribute(charts.rendererIdKey, 'avgLine');

    final seriesList = <charts.Series<YearData, String>>[
      columnSeries,
      rangeSeries,
      avgSeries,
    ];

    // Chart widget
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
      child: Column(
        children: [
          Expanded(
            child: charts.OrdinalComboChart(
              seriesList,
              animate: true,
              // configure domain & primary measure axes
              domainAxis: charts.OrdinalAxisSpec(
                showAxisLine: false,
                renderSpec: charts.SmallTickRendererSpec(
                  labelStyle: charts.TextStyleSpec(fontSize: 12, color: charts.MaterialPalette.gray.shade400),
                  lineStyle: charts.LineStyleSpec(thickness: 0, color: charts.MaterialPalette.transparent),
                ),
              ),
              primaryMeasureAxis: charts.NumericAxisSpec(
                tickProviderSpec:
                    charts.BasicNumericTickProviderSpec(desiredTickCount: 6),
                renderSpec: charts.GridlineRendererSpec(
                  labelStyle: charts.TextStyleSpec(fontSize: 12, color: charts.MaterialPalette.gray.shade600),
                  lineStyle: charts.LineStyleSpec(color: charts.MaterialPalette.gray.shade200, thickness: 1),
                ),
                // Format ticks as "0K / 100K / 200K / ..."
                tickFormatterSpec: charts.BasicNumericTickFormatterSpec((num? value) {
                  if (value == null) return '';
                  // Divide by 1000 and append K
                  final k = (value / 1000).round();
                  return '${k}K';
                }),
              ),
              // Configure renderers:
              defaultRenderer: charts.BarRendererConfig<String>(
                // default columns
                groupingType: charts.BarGroupingType.grouped,
                strokeWidthPx: 0,
                maxBarWidthPx: 28, // make columns wide like the sample
              ),
              // custom renderer for the range thin bars (error bars)
              customSeriesRenderers: [
                charts.BarRendererConfig<String>(
                  // this renderer has id 'rangeBar' and will be used by rangeSeries
                  customRendererId: 'rangeBar',
                  groupingType: charts.BarGroupingType.grouped,
                  strokeWidthPx: 2,
                  // make the range bar very thin
                  maxBarWidthPx: 6,
                  // make it draw behind the main column (z-order)
                  // (charts_flutter doesn't have explicit z-order control,
                  //  but by placing the series before/after you can influence stacking.)
                ),
                charts.LineRendererConfig<String>(
                  customRendererId: 'avgLine',
                  includePoints: true,
                  includeArea: false,
                  // dashed line:
                  dashPattern: [6, 4],
                  radiusPx: 4.0,
                  strokeWidthPx: 2,
                ),
              ],
              // Legend and behaviours
              behaviors: [
                charts.SeriesLegend(
                  position: charts.BehaviorPosition.bottom,
                  desiredMaxRows: 2,
                  entryTextStyle: charts.TextStyleSpec(fontSize: 12),
                ),
                charts.ChartTitle('',
                    behaviorPosition: charts.BehaviorPosition.top,
                    titleOutsideJustification:
                        charts.OutsideJustification.start),
              ],
              // Optional selection / tooltip
              selectionModels: [
                charts.SelectionModelConfig(
                  type: charts.SelectionModelType.info,
                  updatedListener: (charts.SelectionModel model) {
                    // stub: you can show details on selection if needed
                  },
                )
              ],
            ),
          ),
          SizedBox(height: 8),
          // Small manual legend that better matches circle + error-line icons
          _customLegend(),
        ],
      ),
    );
  }

  Widget _customLegend() {
    // Chart's legend may not exactly match the style from the image – this gives a
    // closer visual: orange small error-line icon + "Team high/low", orange circle + "Team avg."
    return Padding(
      padding: const EdgeInsets.only(top: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _legendItemLine('Team high/low'),
          SizedBox(width: 24),
          _legendItemDot('Team avg.'),
        ],
      ),
    );
  }

  Widget _legendItemLine(String text) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 14,
          child: CustomPaint(
            painter: _LegendLinePainter(),
          ),
        ),
        SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 14)),
      ],
    );
  }

  Widget _legendItemDot(String text) {
    return Row(
      children: [
        Container(
          width: 28,
          height: 14,
          child: CustomPaint(
            painter: _LegendDotPainter(),
          ),
        ),
        SizedBox(width: 6),
        Text(text, style: TextStyle(fontSize: 14)),
      ],
    );
  }
}

class _LegendLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFFDE7A3D)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;
    // dashed line
    double dashWidth = 6, dashSpace = 4, startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, size.height / 2), Offset(min(startX + dashWidth, size.width), size.height / 2), paint);
      startX += dashWidth + dashSpace;
    }
    // vertical small cap to denote error style
    final capPaint = Paint()
      ..color = Color(0xFFDE7A3D)
      ..strokeWidth = 3;
    canvas.drawLine(Offset(size.width * 0.2, 3), Offset(size.width * 0.2, size.height - 3), capPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _LegendDotPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Color(0xFFDE7A3D);
    canvas.drawCircle(Offset(12, size.height / 2), 5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
