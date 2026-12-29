import 'dart:async';

import 'package:anmol/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors, TextField, InputDecoration, OutlineInputBorder, Icons;
import 'package:flutter/services.dart';

class NumberPickerWeight extends StatefulWidget {
  final double min;
  final double max;
  final double step;
  final double initialValue;
  final ValueChanged<double>? onChanged;
  final Axis orientation;
  final bool editable;

  const NumberPickerWeight({
    super.key,
    required this.min,
    required this.max,
    required this.step,
    this.initialValue = 0,
    this.onChanged,
    this.orientation = Axis.horizontal,
    required this.editable
  });

  @override
  State<NumberPickerWeight> createState() {
    return _NumberPickerWeightState();
  }
}

class _NumberPickerWeightState extends State<NumberPickerWeight> {
  late double _value;
  bool changed = false;

  final TextEditingController _controller = TextEditingController();
  Timer? _repeatTimer;

  static const Duration _repeatDelay = Duration(milliseconds: 100);

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue.clamp(widget.min, widget.max);
    _updateText();
  }

  @override
  void dispose() {
    _repeatTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _updateText() {
    _controller.text = _value.toStringAsFixed(1);
  }

  void _increment() {
    if (_value < widget.max) {
      setState(() {
        _value = (_value + widget.step).clamp(widget.min, widget.max);
        changed = true;
        _updateText();
      });
      widget.onChanged?.call(_value);
    }
  }

  void _decrement() {
    if (_value > widget.min) {
      setState(() {
        _value = (_value - widget.step).clamp(widget.min, widget.max);
        changed = true;
        _updateText();
      });
      widget.onChanged?.call(_value);
    }
  }

  void _startRepeating(VoidCallback action) {
    action();
    _repeatTimer = Timer.periodic(_repeatDelay, (_) => action());
  }

  void _stopRepeating() {
    _repeatTimer?.cancel();
    _repeatTimer = null;
  }

  double getValue() {
    return double.parse(_value.toStringAsFixed(2));
  }

  void setValue(double value) {
    setState(() {
      _value = value.clamp(widget.min, widget.max);
      changed = false;
      _updateText();
    });
  }

  Widget _buildButton({
    required IconData icon,
    required VoidCallback onTap,
    required VoidCallback onLongPressStart,
  }) {
    return GestureDetector(
      onTap: onTap,
      onLongPressStart: (_) => onLongPressStart(),
      onLongPressEnd: (_) => _stopRepeating(),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.clrNewGreen,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }

  Widget _buildTextField() {
    return SizedBox(
      width: 100,
      height: 40,
      child: TextField(
        controller: _controller,
        textAlign: TextAlign.center,
        readOnly: !widget.editable,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          LengthLimitingTextInputFormatter(5),
          FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,1}')),
        ],
        style: const TextStyle(
          fontSize: 20,
          color: Colors.blue,
        ),
        decoration: const InputDecoration(
          border: OutlineInputBorder(),
          isDense: true,
        ),
        onChanged: (text) {
          final parsed = double.tryParse(text);
          if (parsed != null &&
              parsed >= widget.min &&
              parsed <= widget.max) {
            _value = parsed;
            changed = true;
            widget.onChanged?.call(_value);
          }
        },
        onTap: () {
          _controller.selection = TextSelection(
            baseOffset: 0,
            extentOffset: _controller.text.length,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final children = [
      _buildButton(
        icon: Icons.remove,
        onTap: _decrement,
        onLongPressStart: () => _startRepeating(_decrement),
      ),
      SizedBox(width: 5,),
      _buildTextField(),
      SizedBox(width: 5,),
      _buildButton(
        icon: Icons.add,
        onTap: _increment,
        onLongPressStart: () => _startRepeating(_increment),
      ),
    ];

    return Flex(
      direction: widget.orientation,
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: widget.orientation == Axis.horizontal
        ? children
        : children.reversed.toList(),
    );
  }
}
