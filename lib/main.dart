import 'package:flutter/material.dart';
import 'dart:ui';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Glass Calculator',
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _displayText = '0';
  String _historyText = '';

  void _onButtonPressed(String text) {
    setState(() {
      if (text == 'AC') {
        _displayText = '0';
        _historyText = '';
      } else if (text == 'MC' || text == 'MR' || text == 'M+' || text == 'M-') {
        // Just for visual, no logic yet
      } else if (text == '=') {
        // Logic for equal can be added later
        _historyText = _displayText;
      } else {
        if (_displayText == '0') {
          _displayText = text;
        } else {
          _displayText += text;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.5),
            radius: 1.5,
            colors: [Color(0xFF0A1931), Color(0xFF000000)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Display Area
                Expanded(
                  flex: 2,
                  child: DisplayArea(
                    displayText: _displayText,
                    historyText: _historyText,
                  ),
                ),
                const SizedBox(height: 20),
                // Buttons Area
                Expanded(
                  flex: 5,
                  child: ButtonGrid(onPressed: _onButtonPressed),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DisplayArea extends StatelessWidget {
  final String displayText;
  final String historyText;

  const DisplayArea({
    super.key,
    required this.displayText,
    required this.historyText,
  });

  @override
  Widget build(BuildContext context) {
    return GlassmorphicContainer(
      borderRadius: 30,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            historyText,
            style: TextStyle(
              color: Colors.blueAccent.withValues(alpha: 0.7),
              fontSize: 18,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              displayText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 72,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          const SizedBox(height: 10),
          // Glow line at the bottom of display
          Container(
            height: 2,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.blueAccent.withValues(alpha: 0.5),
                  blurRadius: 10,
                  spreadRadius: 2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ButtonGrid extends StatelessWidget {
  final Function(String) onPressed;

  const ButtonGrid({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildRow(['AC', '+/-', '%', '÷']),
        const SizedBox(height: 12),
        _buildRow(['7', '8', '9', '×']),
        const SizedBox(height: 12),
        _buildRow(['4', '5', '6', '−']),
        const SizedBox(height: 12),
        Expanded(
          flex: 2,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    _buildRow(['1', '2', '3']),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              child: CalculatorButton(
                                text: '0',
                                onTap: () => onPressed('0'),
                              ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              child: CalculatorButton(
                                text: '.',
                                onTap: () => onPressed('.'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: CalculatorButton(
                          text: '+',
                          isBlueBg: true,
                          onTap: () => onPressed('+'),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: CalculatorButton(
                          text: '=',
                          isBlueBg: true,
                          onTap: () => onPressed('='),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRow(List<String> texts) {
    return Expanded(
      child: Row(
        children: texts.map((t) {
          bool isOp = t == '÷' || t == '×' || t == '−' || t == '+' || t == '=';
          bool isSpecial = t == 'AC' || t == '+/-' || t == '%';

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: CalculatorButton(
                text: t,
                isBlueBg: isOp,
                isBlueText: isSpecial,
                onTap: () => onPressed(t),
                fontSize: isOp ? 28 : 24,
                fontWeight: isOp ? FontWeight.bold : FontWeight.w400,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class CalculatorButton extends StatefulWidget {
  final String text;
  final bool isBlueBg;
  final bool isBlueText;
  final double fontSize;
  final FontWeight fontWeight;
  final VoidCallback onTap;

  const CalculatorButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isBlueBg = false,
    this.isBlueText = false,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w400,
  });

  @override
  State<CalculatorButton> createState() => _CalculatorButtonState();
}

class _CalculatorButtonState extends State<CalculatorButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedOpacity(
          opacity: _isPressed ? 0.8 : 1.0,
          duration: const Duration(milliseconds: 100),
          child: GlassmorphicContainer(
            borderRadius: 50,
            isSolid: widget.isBlueBg,
            child: Center(
              child: Text(
                widget.text,
                style: TextStyle(
                  color: widget.isBlueText ? Colors.blueAccent : Colors.white,
                  fontSize: widget.fontSize,
                  fontWeight: widget.fontWeight,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class GlassmorphicContainer extends StatelessWidget {
  final double borderRadius;
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final bool isSolid;

  const GlassmorphicContainer({
    super.key,
    required this.borderRadius,
    required this.child,
    this.padding,
    this.isSolid = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isSolid) {
      return Container(
        padding: padding,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blueAccent, Colors.blue.shade900],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withValues(alpha: 0.3),
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
        ),
        child: child,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1.5,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withValues(alpha: 0.1),
                Colors.white.withValues(alpha: 0.05),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    // Draw some simple "circuit" lines
    for (var i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(i * 40.0, 0),
        Offset(i * 40.0 + 20, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
