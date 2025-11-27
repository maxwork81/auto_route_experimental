import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

class KeyboardIssueView extends StatelessWidget {
  const KeyboardIssueView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Row(
        children: [
          Container(
            width: 120,
            height: double.infinity,
            color: Colors.green,
            child: Text('Left Nav'),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  Container(
                    height: 40, color: Colors.red,
                  ),
                  SizedBox(height: 20,),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('ABC'),
                        SizedBox(height: 24,),
                        Expanded(child: _FieldView()),
                      ],
                    ),
                  ),
                  Container(
                    height: 120, color: Colors.green,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class _FieldView extends StatefulWidget {
  const _FieldView({super.key});

  @override
  State<_FieldView> createState() => _FieldViewState();
}

class _FieldViewState extends State<_FieldView> {

  @override
  Widget build(BuildContext context) {
    
    final screenH = MediaQuery.sizeOf(context).height;

    return LayoutBuilder(
      builder: (context, constraints) {

        final keyboardH = MediaQuery.viewInsetsOf(context).bottom;
        final rb = context.findRenderObject() as RenderBox?;

        double pad = 0;

        if (rb != null && rb.hasSize) {
          final topLeft = rb.localToGlobal(Offset.zero);
          final bottomDy = topLeft.dy + rb.size.height; // <-- widget bottom in global coordinates
          pad = keyboardH - (screenH - bottomDy) > 0 
            ? keyboardH - (screenH - bottomDy)
            : keyboardH;
          print('widget bottom dy = $bottomDy');
        } else {
          // render object not ready yet; measure later on an event (focus/keyboard) or once post-frame
          print('render object not sized yet');
        }

        return Container(
          padding: EdgeInsets.only(bottom: pad),
          child: SingleChildScrollView(
            padding: EdgeInsets.zero,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
              child: IntrinsicHeight(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Container(height: 200, child: Text('ABC'), color:  Colors.yellow.withValues(alpha: 0.2),),
                    TypeAheadField<String>(
                      hideOnUnfocus: false,
                      suggestionsCallback: (search) async {
                        await Future.delayed(const Duration(seconds: 1));
                        return ['abc', '123'].where((item) => item.contains(search)).toList();
                      },
                      builder: (context, controller, focusNode) {
                        return TextFormField(
                          controller: controller,
                          focusNode: focusNode,
                          autofocus: true,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'City',
                          ),
                        );
                      },
                      listBuilder: (context, children) => ListView.separated(
                        shrinkWrap: true,
                        itemBuilder: (_, idx) => Text(children[idx].toString()), 
                        separatorBuilder: (_, __) => SizedBox(height: 12,), 
                        itemCount: children.length,
                      ),
                      itemBuilder: (context, city) {
                        return ListTile(
                          title: Text(city),
                        );
                      },
                      onSelected: (city) {
                        debugPrint('Selected: $city');
                      },
                      loadingBuilder: (context) => const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
                      ),
                      emptyBuilder: (context) => const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('No results found'),
                      ),
                    ),
                    SizedBox(height: 32,),
                    ElevatedButton(onPressed: () {}, child: Text('Button'))
                  ],
                ),
              ),
            ),
          ),
        );
      }
    );
  }
}