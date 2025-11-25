import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class SpeedDialFAB extends StatefulWidget {
  final List<SpeedDialChild> children;
  
  const SpeedDialFAB({
    super.key,
    required this.children,
  });

  @override
  State<SpeedDialFAB> createState() => _SpeedDialFABState();
}

class _SpeedDialFABState extends State<SpeedDialFAB> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        // Overlay
        if (_isOpen)
          GestureDetector(
            onTap: _toggle,
            child: Container(
              color: Colors.black.withValues(alpha: 0.5),
            ),
          ),
        
        // Speed Dial Children
        ...List.generate(widget.children.length, (index) {
          return AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              final offset = (widget.children.length - index) * 70.0;
              return Positioned(
                bottom: 16 + (offset * _animation.value),
                left: 16,
                child: Transform.scale(
                  scale: _animation.value,
                  child: Opacity(
                    opacity: _animation.value,
                    child: child,
                  ),
                ),
              );
            },
            child: _buildSpeedDialChild(widget.children[index]),
          );
        }),
        
        // Main FAB
        Positioned(
          bottom: 16,
          left: 16,
          child: FloatingActionButton(
            onPressed: _toggle,
            backgroundColor: AppColors.jabaliRed,
            child: AnimatedRotation(
              turns: _isOpen ? 0.125 : 0,
              duration: const Duration(milliseconds: 300),
              child: Icon(_isOpen ? Icons.close : Icons.add),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSpeedDialChild(SpeedDialChild child) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.white,
          elevation: 4,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            onTap: () {
              _toggle();
              child.onTap();
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(child.icon, color: child.backgroundColor, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    child.label,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          mini: true,
          onPressed: () {
            _toggle();
            child.onTap();
          },
          backgroundColor: child.backgroundColor,
          child: Icon(child.icon),
        ),
      ],
    );
  }
}

class SpeedDialChild {
  final String label;
  final IconData icon;
  final Color backgroundColor;
  final VoidCallback onTap;

  const SpeedDialChild({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.onTap,
  });
}
