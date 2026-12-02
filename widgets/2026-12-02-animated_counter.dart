import 'package:flutter/material.dart';

class AnimatedCounter extends StatefulWidget {
  const AnimatedCounter({super.key});
  @override State<AnimatedCounter> createState() => _AnimatedCounterState();
}

class _AnimatedCounterState extends State<AnimatedCounter> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  int _count = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 150));
    _scale = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.3), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  void _increment() { setState(() => _count++); _ctrl.forward(from: 0); }
  void _decrement() { setState(() => _count--); _ctrl.forward(from: 0); }
  void _reset()     { setState(() => _count = 0); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Contador Animado')),
    body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      ScaleTransition(scale: _scale,
        child: Text('$_count', style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold,
            color: _count > 0 ? Colors.green : _count < 0 ? Colors.red : Colors.grey))),
      const SizedBox(height: 32),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: [
        FloatingActionButton(onPressed: _decrement, heroTag: 'dec', child: const Icon(Icons.remove)),
        const SizedBox(width: 24),
        FloatingActionButton(onPressed: _reset, heroTag: 'rst', backgroundColor: Colors.grey, child: const Icon(Icons.refresh)),
        const SizedBox(width: 24),
        FloatingActionButton(onPressed: _increment, heroTag: 'inc', child: const Icon(Icons.add)),
      ]),
    ])),
  );

  @override void dispose() { _ctrl.dispose(); super.dispose(); }
}
