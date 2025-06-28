import 'package:flutter/material.dart';

class ToggleWidget extends StatefulWidget {
  const ToggleWidget({super.key});

  @override
  State<ToggleWidget> createState() => _ToggleWidgetState();
}

class _ToggleWidgetState extends State<ToggleWidget> {
  bool isHot = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        color: Colors.grey[300],
      ),
      child: Row(
        children: [
          _buildToggleSelection("Iced", !isHot),
          _buildToggleSelection("Hot", isHot),
        ],
      ),
    );
  }

  Widget _buildToggleSelection(label, bool selected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          isHot = label == "Hot";
        });
      },
      child: AnimatedContainer(
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 20),
        alignment: Alignment.bottomCenter,

        duration: Duration(milliseconds: 600),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: selected ? Colors.white : Colors.grey[300],
        ),
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Text(
            label,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
