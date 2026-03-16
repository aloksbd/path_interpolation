import 'package:flutter/material.dart';
import '../viewmodel/canvas_view_model.dart';
import 'painters/canvas_painter.dart';

class CanvasPage extends StatefulWidget {
  const CanvasPage({super.key});

  @override
  State<CanvasPage> createState() => _CanvasPageState();
}

class _CanvasPageState extends State<CanvasPage> {
  final vm = CanvasViewModel();

  @override
  void initState() {
    super.initState();
    vm.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, constraints.maxHeight);

        WidgetsBinding.instance.addPostFrameCallback((_) {
          vm.setCanvasSize(size);
        });

        return GestureDetector(
          onPanStart: (d) => vm.onPanStart(d.localPosition),
          onPanUpdate: (d) => vm.onPanUpdate(d.localPosition),
          onPanEnd: (_) => vm.onPanEnd(),
          child: CustomPaint(size: Size.infinite, painter: CanvasPainter(vm)),
        );
      },
    );
  }
}
