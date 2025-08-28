import 'package:flutter/material.dart';

class Anime extends StatefulWidget {
  const Anime({super.key});

  @override
  State<Anime> createState() => _AnimeState();
}

class _AnimeState extends State<Anime> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> widthTween;
  late Animation<double> heightTween;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    widthTween = Tween<double>(
      begin: 50.0,
      end: 200.0,
    ).animate(_controller);

    heightTween = Tween<double>(
      begin: 50.0,
      end: 200.0,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) => InkWell(
            onTap: () {
              _controller.repeat(reverse: true);
            },
            child: Container(
              height: heightTween.value,
              width: widthTween.value,
              color: Colors.green,
            ),
          ),
        ),
      ),
    );
  }
}
