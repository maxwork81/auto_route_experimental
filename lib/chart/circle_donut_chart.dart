import 'dart:math';

import 'package:awesome_circular_chart/awesome_circular_chart.dart';
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:graphic/graphic.dart';

class CircleDonutChart extends StatefulWidget {
  const CircleDonutChart({super.key});

  @override
  State<CircleDonutChart> createState() => _CircleDonutChartState();
}

class _CircleDonutChartState extends State<CircleDonutChart> {
  final GlobalKey<AnimatedCircularChartState> _chartKey = new GlobalKey<AnimatedCircularChartState>();

  List<CircularStackEntry> data = <CircularStackEntry>[
    CircularStackEntry(
      <CircularSegmentEntry>[
        CircularSegmentEntry(500.0, Colors.red[200], rankKey: 'Q1'),
        CircularSegmentEntry(1000.0, Colors.green[200], rankKey: 'Q2'),
        CircularSegmentEntry(2000.0, Colors.blue[200], rankKey: 'Q3'),
        CircularSegmentEntry(1000.0, Colors.yellow[200], rankKey: 'Q4'),
      ],
      rankKey: 'Quarterly Profits',
    ),
    CircularStackEntry(
      <CircularSegmentEntry>[
        CircularSegmentEntry(500.0, Colors.red, rankKey: 'Q11'),
        CircularSegmentEntry(1000.0, Colors.green, rankKey: 'Q21'),
        CircularSegmentEntry(2000.0, Colors.blue, rankKey: 'Q31'),
        CircularSegmentEntry(1000.0, Colors.yellow, rankKey: 'Q41'),
      ],
      rankKey: 'Quarterly Profits 1',
    ),
    CircularStackEntry(
      <CircularSegmentEntry>[
        CircularSegmentEntry(400.0, Colors.red, rankKey: 'Q12'),
        CircularSegmentEntry(150.0, Colors.green, rankKey: 'Q22'),
        CircularSegmentEntry(300.0, Colors.blue, rankKey: 'Q32'),
        CircularSegmentEntry(800.0, Colors.yellow, rankKey: 'Q42'),
      ],
      rankKey: 'Quarterly Profits 2',
    ),
];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return AnimatedCircularChart(
          key: _chartKey,
          size: Size(MediaQuery.sizeOf(context).width, MediaQuery.sizeOf(context).width),
          // percentageValues: true,
          initialChartData: data,
          startAngle: -90,
          holeRadius: 10,
          holeLabel: 'ABC123123123123',
          chartType: CircularChartType.Radial,
          edgeStyle: SegmentEdgeStyle.round,
        );
      }
    );
  }
}



class RadialBarChartExample extends StatelessWidget {
  const RadialBarChartExample({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      {'category': 'A', 'value': 275},
      {'category': 'B', 'value': 115},
      {'category': 'C', 'value': 120},
      {'category': 'D', 'value': 150},
      {'category': 'E', 'value': 350},
    ];

    return SizedBox(
          width: 350,
          height: 350,
          child: Chart(
            // data still supplied via `data` param
            selections: {},
            data: data,
            variables: {
              'category': Variable(accessor: (Map m) => m['category'] as String),
              'value': Variable(accessor: (Map m) => m['value'] as num),
            },
            coord: PolarCoord(
              transposed: true,
              // angleRange: [0, 60],
              startRadius: 0.10,
              endRadius: 1,
              // startAngle: -pi / 2,
              startAngle: 40,
              endAngle: 180,

            ),
            marks: [
              IntervalMark(
                // Use RectShape — in polar coord it will be rendered as sectors/arcs
                shape: ShapeEncode(value: RectShape(borderRadius: BorderRadius.circular(6))),
                position: Varset('category') * Varset('value'),
                color: ColorEncode(
                  variable: 'category',
                  values: [
                    Colors.orange,
                    Colors.amber,
                    Colors.grey.shade700,
                    Colors.teal,
                    Colors.deepPurple,
                  ],
                ),
                // thickness of the arc bands; tune to your taste
                size: SizeEncode(value: 24),
                modifiers: [StackModifier()],
              ),
            ],
            axes: [Defaults.circularAxis, Defaults.radialAxis],
            tooltip: TooltipGuide(),
          ),
        );
  }
}
